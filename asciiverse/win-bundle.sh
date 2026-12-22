#!/bin/sh
# Windows only, in the runner's MSYS2 (msys2/setup-msys2, UCRT64 gcc for
# the start program): piu-piu.exe (asciiverse/win-launcher.c) and the MSYS2
# bash it runs the game on, with the tools the game calls and the DLLs they
# need, under lib/usr/bin (MSYS2 takes lib/ as its root), plus the
# xterm-256color terminfo that clear reads and the licences, into $1.
# MSYS2 has no ARM64 build of its own tools; Windows on ARM runs this x64
# build. (The bundled bash is tried from outside MSYS2: a second MSYS2
# runtime does not start under the first.)
set -eu
out=$1
rm -rf "$out" && mkdir -p "$out/lib/usr/bin" "$out/lib/usr/share/terminfo/78" "$out/lib/tmp" "$out/licenses"
gcc -municode -O2 -Wall -static -s -o "$out/piu-piu.exe" asciiverse/win-launcher.c
tools="bash stty sleep date cut clear dirname readlink cat"
for t in $tools; do cp "/usr/bin/$t.exe" "$out/lib/usr/bin/"; done
# every MSYS2 DLL those need, msys-2.0.dll among them
for t in $tools; do
  ldd "/usr/bin/$t.exe" | awk '$3 ~ /^\/usr\/bin\// {print $3}'
done | sort -u | while read -r d; do cp "$d" "$out/lib/usr/bin/"; done
cp /usr/share/terminfo/78/xterm-256color "$out/lib/usr/share/terminfo/78/"
for p in bash coreutils ncurses msys2-runtime libreadline libintl libiconv gcc-libs; do
  d=/usr/share/licenses/$p
  [ -d "$d" ] || continue
  find "$d" -type f | while read -r f; do cp "$f" "$out/licenses/$p-$(basename "$f").txt"; done
done
ls -l "$out" "$out/lib/usr/bin" "$out/licenses"
