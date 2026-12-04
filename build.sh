#!/bin/sh
# Convert the BASIC source and run it headless in VICE.
# The screen is saved to build/screen.png.
set -e

mkdir -p build
petcat -w2 -o build/app.prg -- src/app.bas

# VICE exits with code 1 when it reaches the cycle limit. That is normal.
x64sc -default -silent -warp -autostart build/app.prg \
  -limitcycles 8000000 -exitscreenshot build/screen.png || [ $? -eq 1 ]

echo "Screen saved to build/screen.png"
