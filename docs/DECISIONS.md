# Decisions

## 2026-12-04: Tests write their results to a host folder
Context: The project follows TDD. A test runs headless in VICE, so the script needs the results as text, not as a screenshot.
Decision: `test.sh` makes a host folder into drive 9 (`-busdevice9 -fs9`). The test library writes `result` there with `PRINT#`. The text is uppercase with CR line ends, so `test.sh` converts it. A missing `done` line means that the test stopped early.
Source: VICE 3.10 run of `tests/route_test.bas`: 3 passed. A changed expected value gave 1 failed and exit code 1.

## 2026-12-04: Put the program in memory at autostart
Context: By default, VICE loads a program through an emulated 1541 drive at real speed. A 1.3 KB test program did not finish loading within 8,000,000 cycles.
Decision: `build.sh` and `test.sh` use `-autostartprgmode 1`. VICE puts the program in memory and runs it.
Source: VICE 3.10 screenshot stopped at `LOADING`. With the option, `tests/route_test.bas` ran.

## 2026-12-04: Type at the prompt with the VICE keyboard buffer
Context: The prompt uses `INPUT`. The tests call subroutines, so they do not check the prompt or the screen output.
Decision: `build.sh` takes an optional text and gives it to `-keybuf`. `\n` is RETURN. Check the result on `build/screen.png`.
Source: VICE 3.10 run with `/`, `/users`, `/nope` and `exit`: the screen showed each response, then `BYE`.

## 2026-12-04: Templates use square brackets
Context: The scope used `{name}` as the example placeholder. `petcat` reads `{...}` in a string as a control code and stops with an error. The C64 character set also has no curly braces: character 123 shows as a graphic.
Decision: A placeholder is `[name]`. An unknown name and a missing `]` stay in the output as they are.
Source: `petcat` error "unknown control code: name}!". VICE 3.10 screenshot of `CHR$(123)` and of `[NAME]`.

## 2026-12-04: Render a template one character at a time
Context: BASIC V2 has no string search function. A `FOR` loop also runs at least once, also when the end value is smaller than the start value.
Decision: The render subroutine reads the template with `MID$` one character at a time. It does not start the value loop when there are no values. The arrays use the automatic size of 10, so a template has at most 10 values.
Source: `tests/view_test.bas`: without the check, "clear values" failed. VICE 3.10 timing with `TI`: 10 renders of `hello, [name]!` took 201 jiffies (about 0.33 seconds each).

## 2026-12-04: Middleware with a guard field and a fixed token
Context: Phase 4 needs a check before a controller. BASIC V2 has no sessions and no hashing, and the token must not look like a real secret.
Decision: Each route in the table has a guard field. The middleware gives `403` for a guarded route when the token is not `c64`. `login <token>` saves any token, and the middleware checks it on each request. `logout` clears it. Commands are checked before routes, so phase 5 can add the Artisan commands in the same subroutine.
Source: `tests/middleware_test.bas`: 12 passed. VICE 3.10 run: `/admin` gave `403 FORBIDDEN`, then `200 OK` after `login c64`, and `403 FORBIDDEN` after `logout` or with a wrong token.

## 2026-12-04: Read the prompt with GET, not INPUT
Context: `INPUT` stops at `:` and `,`. The command `route:list` arrived as `route`, with `?EXTRA IGNORED`. The unit tests did not find this, because they set `r$` directly. A quote in the keyboard buffer before `INPUT` is a known fix, but it gave empty input with `-keybuf`.
Decision: A subroutine reads one key at a time with `GET` until RETURN. It shows each key, and DEL removes the last one. A line has at most 33 characters, so that it fits after `PATH? `.
Source: VICE 3.10 screenshots: `route:list` and `login a,b:c` arrived whole. `abx`, DEL, `c` gave `abc`.

## 2026-12-04: Free memory above 32 KB
Context: `FRE(0)` returns a signed 16-bit number. With about 36 KB free, it gave `-28776`.
Decision: `about` adds 65536 when the number is negative.
Source: VICE 3.10: `PRINT FRE(0)` gave `-28776`. `about` showed `FREE MEMORY: 36807 BYTES`.

## 2026-12-04: Inspire lines
Context: `inspire` must print original lines only. A line of 40 characters makes the C64 add an empty line, because the cursor moves to the next line.
Decision: Five lines written for this project are in `DATA` after the route table. Each line has 39 characters at most. `RND` picks one, and line 10 starts `RND` from the clock.
Source: `tests/artisan_test.bas`: 20 calls gave only known lines, and not always the same line. VICE 3.10 run: three calls gave three different lines.

## 2026-12-05: Build the release files in GitHub Actions
Context: The v1.0.0 files were built by hand, and the repository did not record the commands.
Decision: A `v*` tag starts `.github/workflows/release.yml`. It runs the tests, builds `laravel64.prg` with `petcat` and `laravel64.d64` with `c1541`, and attaches both files to the release. The disk name is `LARAVEL 64` and the disk ID is `64`. A new tag gets a draft release, so the maintainer writes the notes before publishing.
Source: Local run of the workflow commands: both files were the same, byte for byte, as the v1.0.0 files. VICE 3.10 loaded the disk image through the emulated 1541 drive.
