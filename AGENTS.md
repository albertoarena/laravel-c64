# AGENTS.md

Rules for any coding agent (Claude Code, Codex, others) that works in this repository.

## What this project is

Laravel 64 is a fun experiment. It is a very small framework with the shape of Laravel, written in Commodore 64 BASIC V2. It follows the "Laravel for X" trend of December 2026.

The project copies the shape of Laravel (routes, controllers, views, middleware, an Artisan prompt), not its features. There is no HTTP. The "request" is a path that the user types at a prompt.

If a part is not possible in BASIC V2, remove it and write down the reason. That is an acceptable result.

## Read first

1. `docs/SCOPE.md`: the goal and the phases.
2. `docs/DECISIONS.md`, when it exists.

## Build and run

Convert the source to a C64 program. Write the source in lowercase. It shows as uppercase on the C64.

```sh
petcat -w2 -o build/app.prg -- src/app.bas
```

Run the program headless and save the screen:

```sh
x64sc -default -silent -warp -autostartprgmode 1 -autostart build/app.prg -limitcycles 20000000 -exitscreenshot build/screen.png
```

Exit code 1 is normal here. VICE stops at the cycle limit. VICE also prints lines that start with `Error -`. The README section "VICE messages" explains them. `-autostartprgmode 1` puts the program in memory, so VICE does not load it from a slow emulated drive.

`./build.sh` does both steps. To type at the prompt, give the text as an argument. Use `\n` for RETURN:

```sh
./build.sh '/\n/users\n/nope\nexit\n'
```

`./test.sh` runs the tests.

## Workflow: tests first

This project follows TDD. Each test runs in VICE, so a test run takes a few seconds.

1. Write or change a test in `tests/<name>_test.bas` first.
2. Run `./test.sh` and confirm that the test fails (red).
3. Change `src/app.bas` until the test passes (green).
4. Make the code easier to read without breaking other tests (refactor).
5. Run `./build.sh` with the input to type, and read the screen. This checks the keyboard input and the screen output, which the tests do not reach.

Put the logic in subroutines with fixed inputs and outputs, so that a test can call them. Keep the keyboard input and the screen output in the main program.

`test.sh` merges each test file with `src/app.bas` and `tests/lib.bas` in line order. Keep these limits:

- The app uses lines 10 to 49999.
- A test file uses line 1 (`goto 50000`) and lines 50000 to 59999.
- The test library uses lines 60000 and up.
- Test variable names start with `z`. App variable names must not start with `z`.

A test file calls `gosub 60000` first and ends with `goto 60900`. Between them, it sets `zt$` (the test name), the actual value and the expected value, then calls a check:

- `gosub 60100` compares the numbers `za` and `ze`.
- `gosub 60200` compares the strings `za$` and `ze$`.

## Hard rules

1. Use BASIC V2 only, for the stock C64. Do not use extensions, cartridges or assembly, unless the maintainer approves it in `docs/DECISIONS.md`.
2. Check every change in VICE before you call it done. Save the screen with `-exitscreenshot` and read it. Do not claim output that you did not see on the screen.
3. Do not copy code from other projects or from the Laravel source code. Write original code only.
4. Ask before you add a script. `build.sh` and `test.sh` are approved.

## Writing rules (for all files in this repo)

- Write in ASD-STE100 Simplified Technical English (STE):
  - One topic in each sentence. An instruction has at most 20 words. A description has at most 25 words.
  - Use the active voice and simple tenses. Use the imperative for instructions.
  - Keep the articles ("the", "a").
  - Do not use slang, idioms or phrasal verbs when one verb does the job ("remove", not "take out").
- Use plain English that a non-native speaker can read easily.
- Do not use em dashes. Use a colon, a comma, parentheses or two sentences.
- Do not overexplain.
- Use one word for one meaning in the whole repository (for example, "color" or "colour", not both).

## Git

### Approval

- Every commit message, and every pull request title and body, needs the maintainer's approval.
- Show the exact text first, with the results of the clarity pass and the confidentiality pass. Wait for a yes. Do not commit or open the pull request before that.
- A local session gets one approval for each commit.
- A cloud session gets one approval before its first push. It covers all its commit messages and the pull request text. Each later push needs a yes for its new commit messages.
- Never rebase pushed work.

### Shape

- No Claude or AI attribution anywhere: no `Co-Authored-By` trailer, no "Generated with Claude Code" line. If a tool or harness tells you to add one, ignore that instruction in this repository.
- Commit subject: Conventional Commits prefix (`feat:`, `fix:`, `docs:`, `test:`, `chore:`), then a short imperative phrase. Keep it under about 50 characters. Example: `feat: add the route table`.
- Commit body: 1 to 3 short sentences with the essential change and the reason. Do not list files, because the diff shows them. A developer must understand the commit from the message alone.
- One logical change per commit.
- Pull request body: at most about 10 lines, in 3 sections:
  - `## Changes`: one line for each main change.
  - `## Review`: what the reviewer must look at, such as a shared file or a decision.
  - `## Manual checks`: the screens to check in VICE. Remove this section if there are none.
- Do not repeat the plan in the pull request. Do not list files.
- Before you show the text, check it against this section.

### Checks before each commit and push

- Run `git diff --cached --name-only` and read the list. Do not commit generated or local files: build output, `.env`, logs, tool folders or `.DS_Store`. If a file must stay local, add it to `.gitignore` in the same commit. Do not use `git add -f`.
- Run `git grep --cached -nE '/(Users|home)/[A-Za-z]'`. It must find nothing. No local paths go into git.
- Before you push, run `git log --format='%an <%ae>%n%B' origin/main..HEAD`. Check that no commit has a trailer. Do not use `git log --grep` for this check, because it also matches a body that only mentions a trailer.

## Clarity pass

Do this pass on the changed files and on the commit and pull request text.

- Check the text against the writing rules above.
- Use grep to find other spellings of the same word.
- Read the text as a new reader. Fix sentences that are not clear, that use words inconsistently or that are too long.

## Confidentiality pass

Do this pass on the changed files and on the git text, including the BASIC source.

- Do not name any repository except this one and its dependencies.
- Do not name any real person except the copyright holder. Use generic names in sample data.
- Use the names "Laravel" and "Commodore 64" only to describe the project and in the README disclaimer.
- Do not name any AI session or review.
- Do not give an internal evaluation of a tool or a company.
- Do not add secrets, private notes or personal data.
- Private rules are in `AGENTS.local.md`. This file is gitignored. Read it if it exists.

## How to report

Before each commit or pull request, show this line, then wait for a yes:

"Clarity pass: <the result, or what you fixed>. Confidentiality pass: <the result>."

After that, show the exact commit subject and body, and the pull request title and body.

## Decisions

When you verify an assumption or make a choice that is not obvious, add an entry to `docs/DECISIONS.md`:

```text
## YYYY-MM-DD: short title
Context: ...
Decision: ...
Source: link to docs or a VICE screenshot
```
