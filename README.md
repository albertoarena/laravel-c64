# Laravel 64

A very small Laravel-shaped framework in Commodore 64 BASIC V2. A fun experiment.

## What it does

The program has a fixed route table with two routes: `/` and `/users`. It requests `/` and prints `200 OK` and `HELLO, WORLD!`. An unknown path prints `404 NOT FOUND`.

This section lists only the parts that work.

## Run it

1. Install the VICE emulator. On macOS, run `brew install vice`.
2. Build and run the program:

   ```sh
   ./build.sh
   ```

3. Run the tests:

   ```sh
   ./test.sh
   ```

## Limits

- There is no HTTP. You type the path at a prompt.
- The code uses BASIC V2 only.
- Only the first 2 characters of a variable name count.

## License

MIT. See `LICENSE`.

## Disclaimer

This is an unofficial fun project. It is not affiliated with or endorsed by Laravel. Laravel is a trademark of its owner. Commodore 64 is a trademark of its owner.
