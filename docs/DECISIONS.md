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
