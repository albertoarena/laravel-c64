# Decisions

## 2026-12-04: Tests write their results to a host folder
Context: The project follows TDD. A test runs headless in VICE, so the script needs the results as text, not as a screenshot.
Decision: `test.sh` makes a host folder into drive 9 (`-busdevice9 -fs9`). The test library writes `result` there with `PRINT#`. The text is uppercase with CR line ends, so `test.sh` converts it. A missing `done` line means that the test stopped early.
Source: VICE 3.10 run of `tests/route_test.bas`: 3 passed. A changed expected value gave 1 failed and exit code 1.
