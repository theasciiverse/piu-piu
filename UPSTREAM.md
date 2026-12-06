# Changes for upstream

Hi! The Asciiverse build of piu-piu carries two small changes. PATCHES.md
lists them with the packaging files; neither changes how the game plays.

## The joke mode is left out (`src/sprites_penis`)

The catalog is browsed by families, so the hidden mode switched on by the
`penis` variable is cut whole: its sprite file, the branches that test it
in `main`, `functions` and `sprites`, and its marker in `gluer` (the tail
of `main` starts at `_TREES_` instead). This one is for our catalog and
not meant as a suggestion.

## Settings in the XDG state folder (`src/main`)

`~/.piuconf` moves to `$XDG_STATE_HOME/piu-piu/piuconf`, defaulting to
`~/.local/state/piu-piu/piuconf`, where the catalog keeps every title's
settings and saves:

    piudir="${XDG_STATE_HOME:-$HOME/.local/state}/piu-piu"
    [[ -e $piudir/piuconf ]] && . "$piudir/piuconf"

Reading `~/.piuconf` as well, when the new file is missing, would keep
old setups working if you took it.

Thank you for piu-piu!
