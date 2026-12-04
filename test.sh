#!/bin/sh
# Run each tests/*_test.bas file headless in VICE and report the results.
# A test file is merged with src/app.bas and tests/lib.bas in line order.
set -e

status=0
for test in tests/*_test.bas; do
  name=$(basename "$test" .bas)
  dir=build/test/$name
  rm -rf "$dir"
  mkdir -p "$dir/drive"

  sort -n src/app.bas tests/lib.bas "$test" > "$dir/$name.bas"
  same=$(cut -d' ' -f1 "$dir/$name.bas" | uniq -d)
  if [ -n "$same" ]; then
    echo "$name: line numbers used twice: $same"
    status=1
    continue
  fi
  petcat -w2 -o "$dir/$name.prg" -- "$dir/$name.bas"

  # Drive 9 is a host folder. The test library writes its results there.
  # VICE exits with code 1 when it reaches the cycle limit. That is normal.
  x64sc -default -silent -warp -busdevice9 -fs9 "$dir/drive" +fs9savep00 \
    -autostartprgmode 1 -autostart "$dir/$name.prg" -limitcycles 8000000 \
    -exitscreenshot "$dir/screen.png" > "$dir/vice.log" 2>&1 || [ $? -eq 1 ]

  if [ ! -f "$dir/drive/result" ]; then
    echo "$name: no result file. See $dir/screen.png"
    status=1
    continue
  fi
  # The C64 writes uppercase text with CR line ends.
  tr '\r' '\n' < "$dir/drive/result" | tr 'A-Z' 'a-z' > "$dir/result.txt"
  sed "s|^|$name: |" "$dir/result.txt"
  if ! grep -q '^done' "$dir/result.txt"; then
    echo "$name: the test stopped early. See $dir/screen.png"
    status=1
  elif grep -q '^fail' "$dir/result.txt"; then
    status=1
  fi
done

exit $status
