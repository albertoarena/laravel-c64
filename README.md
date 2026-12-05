# Laravel 64

[![tests](https://github.com/albertoarena/laravel-c64/actions/workflows/tests.yml/badge.svg)](https://github.com/albertoarena/laravel-c64/actions/workflows/tests.yml)

A very small Laravel-shaped framework in Commodore 64 BASIC V2. A fun experiment.

![The Laravel 64 prompt in VICE: route:list, a blocked /admin, login, /admin again and inspire](docs/images/session.png)

## What it does

The program shows a `PATH?` prompt. Type a path and press RETURN:

- `/` prints `200 OK` and `HELLO, WORLD!`.
- `/users` prints `200 OK` and `USERS: ADA, LINUS`.
- `/admin` prints `403 FORBIDDEN`, until you type `login c64`. Then it prints `200 OK` and `ADMIN: ALL GOOD`.
- `logout` clears the token.
- Any other path prints `404 NOT FOUND`.
- `exit` stops the program.

The same prompt accepts these Artisan commands:

- `route:list` prints each route with its controller number. A route with a guard shows `GUARD`.
- `about` prints the version and the free memory.
- `inspire` prints one line, at random. The lines are written for this project.

The routes are in a route table in `DATA` lines. A route with a guard goes through the middleware first. Each controller makes its body from a view template, for example `hello, [name]!`. The view part is called "Blade 64".

This section lists only the parts that work.

## Run it

To run it without a build, download `laravel64.prg` or `laravel64.d64` from the [latest release](https://github.com/albertoarena/laravel-c64/releases/latest).

1. Install the VICE emulator. On macOS, run `brew install vice`.
2. Build and run the program. The argument is the text to type at the prompt:

   ```sh
   ./build.sh '/\n/users\nexit\n'
   ```

   The screen is saved to `build/screen.png`. Open it to see the result:

   ```sh
   open build/screen.png
   ```

3. Run the tests:

   ```sh
   ./test.sh
   ```

   GitHub Actions runs the same tests on each pull request and on `main`.

### VICE messages

`build.sh` shows the VICE messages. Many lines start with `Error -`, but they are normal. Some numbers can be different on your computer:

```text
Error - failed to retrieve executable path, falling back to getcwd() + argv[0]
DriveROM: Error - 2000 ROM image not found. Hardware-level 2000 emulation is not available.
DriveROM: Error - 4000 ROM image not found. Hardware-level 4000 emulation is not available.
DriveROM: Error - CMDHD ROM image not found. Hardware-level CMDHD emulation is not available.
Filesystem Image Probe: Error - Import GCR: Unknown GCR image version 199.
Tape: Error - Cannot open file `build/app.prg'
Error - no CRT header found.
Main CPU: Error - cycle limit reached.
Screen saved to build/screen.png
```

- `failed to retrieve executable path`: VICE does not find its own folder on macOS. It uses a different method and continues.
- `ROM image not found`: Some rare disk drives have no ROM in the Homebrew package. This project does not use these drives.
- `Filesystem Image Probe`, `Tape`, `no CRT header found`: VICE tries to open the program as a disk, a tape and a cartridge first. Then it runs it as a program.
- `cycle limit reached`: The script stops VICE after a fixed number of cycles. This is how a headless run ends.

The run is correct when the last line is `Screen saved to build/screen.png`. If a step fails, the script stops before that line and exits with an error code.

`test.sh` keeps the VICE messages in `build/test/<name>/vice.log`.

## Limits

- There is no HTTP. You type the path at a prompt.
- The code uses BASIC V2 only.
- Only the first 2 characters of a variable name count.
- A template uses square brackets, `[name]`, because the C64 has no curly braces.
- A template has at most 10 values. One render takes about 0.3 seconds.
- The token `c64` is written in the source. It is an example, not a secret.

## License

MIT. See `LICENSE`.

## Disclaimer

This is an unofficial fun project. It is not affiliated with or endorsed by Laravel. Laravel is a trademark of its owner. Commodore 64 is a trademark of its owner.
