# Changes from upstream

This is the Asciiverse packaging of vaniacer's piu-piu
(github.com/vaniacer/piu-piu-SH, the `upstream` remote), the
side-scrolling shooter in pure bash. Its history is kept whole, up to
upstream's `c7da41c` ("version 1.2", 2025-05-28, tag `v1.2`);
everything after it is ours, on branch `asciiverse`, one commit per
change. MIT, like the original (`LICENSE.md`).

The game is built from `src/` by `src/gluer` into the one script
`piu-piu`. Every change below edits `src/` and rebuilds `piu-piu` with
`src/gluer`, so the two always match (`asciiverse/package.sh` checks).

## Ours

- **The hidden adult mode is cut.** The script carried a joke mode, off
  by default and switched on only by setting a variable by hand, that
  swapped the helicopter and its shots for crude drawings. It is gone
  whole: its sprite file, every branch that tested it in `src/main`,
  `src/functions` and `src/sprites`, and its marker in `src/gluer` (the
  tail of `main` now starts at the `_TREES_` marker). Nothing in the
  game as it is normally played changes: in that mode the gun upgrade
  box and the shots were drawn differently, the church was left out of
  the background, and the gun went up to 50 instead of 5.
- **Settings in the state folder.** The optional settings file, a bash
  snippet that overrides the defaults at the top of `src/main`
  (`tillboss=50`, `showfps=`, `virus=covid-19` and the rest), moves from
  `~/.piuconf` to `$XDG_STATE_HOME/piu-piu/piuconf`
  (`~/.local/state/piu-piu/piuconf` when `XDG_STATE_HOME` is unset). The
  game writes no files of its own.
- **How to play it, at the top of README.md**; upstream's text follows
  unchanged.

- **A newer bash when the first one is too old** (`src/main`): where
  the bash on `PATH` is older than 4.2 (macOS's own is 3.2), the game
  starts itself again on a newer one instead of stopping: first the bash
  packed beside it (`lib/bash`, in the macOS builds), then Homebrew's
  (`/opt/homebrew/bin/bash` or `/usr/local/bin/bash`). Without one,
  upstream's message saying what is needed stays.

Kept as upstream has it: the check that bash is 4.2 or newer (it only
reads `BASH_VERSINFO` and says what is needed; nothing is fetched or
sent), the dated messages on the banner plane, and the network play
over netcat on ports 54321 and 54322.

## Packaging

- The macOS archives carry GNU bash 5.2.37 as `lib/bash` (with its
  licence, `COPYING.bash`, GPL-3.0-or-later), built on the release's own
  macOS runners from GNU's release tarball (checked by its sha256),
  linking only the system's libraries: GitHub's macOS machines, like
  many Macs, have no Homebrew bash, and the game stopped there.

- Windows (`piu-piu-x86_64-pc-windows-gnu.zip`, from v1.2-av.4): the
  game is unchanged and runs on MSYS2's bash. `piu-piu.exe`
  (`asciiverse/win-launcher.c`, ours) starts `lib/usr/bin/bash.exe` on
  the script, with settings in `%LOCALAPPDATA%\piu-piu` (it sets
  `XDG_STATE_HOME`), `TERM` and `LANG` when unset, and lib/usr/bin first
  on `PATH`. `asciiverse/win-bundle.sh` packs bash and the tools the game
  calls (stty, sleep, date, cut, clear, dirname, readlink, cat) with the
  MSYS2 DLLs they need, the xterm-256color terminfo and their licences
  (`licenses/`). x64 only, as MSYS2's own tools are; Windows on ARM runs
  it. No netcat, so no network play there.

- `asciiverse/package.sh` checks that `piu-piu` is what `src/gluer`
  makes, checks its syntax with `bash -n`, and packs
  `dist/piu-piu-<target>.tar.gz` (the script, `LICENSE.md`,
  `README.md`, this file) for each target given, plus `SHA256SUMS`.
  `.github/workflows/release.yml` runs it on every `*-av.*` tag for
  `x86_64-unknown-linux-gnu`, `aarch64-unknown-linux-gnu`,
  `x86_64-apple-darwin` and `aarch64-apple-darwin`: the same archive
  under each name, since bash runs the script as it is.
- `asciiverse/record-preview.sh` records the catalog preview,
  `asciiverse/piu-piu.cast` (100x30), with `asciiverse/pilot.py` flying
  the helicopter: it reads the tmux pane, lines the gun up with the
  nearest alien and keeps firing. The best stretch of the raw recording
  is cut with hub's `tools/casttrim.py` and re-encoded at 15 frames a
  second with `asciiverse/recast.py` (from Aftershock).
- Checked here, on Linux with bash 5.3: single play at 100x30 and at
  80x24 (the title, menu and game all fit; the title needs 80 columns
  and the menu 24 rows), Ctrl+C quits, and a team game between two
  instances over netcat-openbsd, server and client on one machine.
  macOS's own bash is 3.2; the game moves to Homebrew's bash when one
  is installed, else its check turns it away with a message (not run
  here). Network play there needs a netcat that takes
  `-l -p` and `-q`, which macOS's own `nc` does not.
