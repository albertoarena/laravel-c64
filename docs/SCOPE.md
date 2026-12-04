# Scope

## Goal

Show the shape of Laravel in C64 BASIC V2, for fun and for a few posts. Keep it small and easy to read. It must run on a stock C64 in VICE.

## In scope

The work has six phases. Each phase ends with a screen that works in VICE.

1. **Toolchain.** Add `src/app.bas`, `build.sh` and `test.sh`.
   - `build.sh` converts the source with `petcat`, runs it headless with `x64sc` and saves `build/screen.png`.
   - `test.sh` runs each test in `tests/` headless and reports pass or fail.
   - The phase is done when the first prototype runs and its route lookup test passes.
2. **Router.** Keep a route table in `DATA` lines. A prompt reads a path, and a lookup finds the route. A `GOSUB` calls the controller. An unknown path prints `404 NOT FOUND`. The prompt repeats until the user types `exit`.
3. **Views.** Use text templates with placeholders, for example `hello, {name}!`. A small subroutine replaces the placeholders before `PRINT`. The joke name is "Blade 64".
4. **Middleware.** Run a check before each controller. Example: a route returns `403 FORBIDDEN` until the user types a token.
5. **Artisan.** Accept commands at the same prompt:
   - `route:list` prints the route table.
   - `about` prints the version and the free memory (`FRE(0)`).
   - `inspire` prints one original line. Never use a real quote.
6. **Cover.** Make a clean VICE screenshot of `route:list` for a post. The post is not part of this repository.

## Out of scope

- HTTP and networking.
- A database.
- Real Laravel compatibility.
- Assembly language.
- A package manager that uses the disk.

## Stop rule

Stop if a phase is not possible in BASIC V2, or if the code becomes difficult to read. Write the reason in `docs/DECISIONS.md` and ask the maintainer. The target is a short project that works.
