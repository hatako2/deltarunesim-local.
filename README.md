# deltarunesim-local

A small Windows script that serves the **already downloaded** DELTARUNE Fight
Simulator files from the official desktop launcher and opens them in a clean,
borderless Chrome window.

Unofficial helper. Not affiliated with or endorsed by the DELTARUNE Fight
Simulator project or Toby Fox.

## Why

The official desktop launcher draws its window with WebView2. On some machines
that window stays grey or black even though the game itself is fine — the
renderer works, but the picture never reaches the screen.

This script skips WebView2 entirely: it serves the same files with Python's
built-in HTTP server and opens them in a normal Chrome window (`--app` mode).

## Requirements

- Windows 10 / 11
- Python 3.9+ with the **py launcher**
- Google Chrome
- The official launcher's downloaded game files, usually:
  `%LOCALAPPDATA%\com.deltarunesim.launcher\game\files`

## Usage

1. Download `Simulator.bat`.
2. Double-click it.
3. The console prints `Game: http://127.0.0.1:PORT` and a borderless Chrome window opens.
4. Close the console window to stop the server.

## What it does

1. Checks that `index.html` exists in the game folder.
2. Picks a free port automatically (starts at 8099).
3. Starts `python -m http.server` in the background on `127.0.0.1`.
4. Launches Chrome in `--app` mode with `--js-flags=--max-old-space-size=8192`.
5. Prints clear errors if Python, Chrome or the game folder is missing.

## Notes

- **Saves are stored by the browser per origin.** If the port changes between
  launches, progress appears to reset. Keep the port stable.
- Closing the console window stops the server.
- Chat and online statistics do not work here: they talk to the project's own
  backend.
- No game files, no personal paths and no telemetry are included.

## Disclaimer

DELTARUNE and UNDERTALE are (c) Toby Fox. DELTARUNE Fight Simulator is a fan
project by puskevi. This repository contains only a launcher script and is not
affiliated with either.

## License

MIT
