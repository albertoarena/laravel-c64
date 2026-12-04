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
