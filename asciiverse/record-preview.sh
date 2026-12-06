#!/bin/sh
# Records the catalog preview, asciiverse/piu-piu.cast: 100x30, a single
# player game as av starts it, flown by asciiverse/pilot.py, which lines
# the gun up with the nearest alien; the raw recording runs until the game
# is lost or 80 seconds pass. Runs asciinema in a detached tmux pane on its own
# socket; a throwaway HOME and state folder keep real settings untouched.
# Afterwards cut the best stretch and cap the frame rate:
#
#   sh asciiverse/record-preview.sh
#   python3 ../hub/tools/casttrim.py build/raw.cast build/clip.cast START END
#   python3 asciiverse/recast.py build/clip.cast asciiverse/piu-piu.cast 15 8
set -eu
cd "$(dirname "$0")/.."
mkdir -p build
out=build/raw.cast
tmp=$PWD/build/rec-state
rm -rf "$tmp"; mkdir -p "$tmp"
sock=piu-rec
trap 'tmux -L $sock kill-server 2>/dev/null || true; rm -rf "$tmp"' EXIT
rm -f "$out"
tmux -L $sock new-session -d -s rec -x 100 -y 30 \
  "env -i PATH=/usr/bin:/bin:/snap/bin HOME=$tmp XDG_STATE_HOME=$tmp USER=player LOGNAME=player \
     TERM=xterm-256color COLORTERM=truecolor LANG=C.UTF-8 \
   asciinema rec --window-size 100x30 --idle-time-limit 2 \
     --capture-env TERM,COLORTERM,LANG --title 'piu-piu' \
     --command './piu-piu' $out"
k() { tmux -L $sock send-keys -t rec "$@" 2>/dev/null; }
sleep 7          # the help card, then the title flying in
k p              # start single
python3 asciiverse/pilot.py $sock rec 80
k C-c
sleep 2
ls -la "$out"
