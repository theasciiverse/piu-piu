#!/bin/sh
# Packs the game for the Asciiverse catalog: the one bash script, built
# from src/ by src/gluer, with LICENSE.md, README.md and PATCHES.md, as
# dist/piu-piu-<target>.tar.gz for every target given (the same archive
# under each name: bash runs it as it is everywhere), then dist/SHA256SUMS.
#
#   sh asciiverse/package.sh x86_64-unknown-linux-gnu aarch64-apple-darwin ...
set -eu
cd "$(dirname "$0")/.."
# the shipped script must be exactly what src/gluer makes from src/
cp piu-piu dist-check.tmp
(cd src && bash gluer)
cmp piu-piu dist-check.tmp || { echo "piu-piu differs from src/: run src/gluer" >&2; mv dist-check.tmp piu-piu; exit 1; }
rm dist-check.tmp
bash -n piu-piu
rm -rf dist stage && mkdir -p dist stage
cp piu-piu LICENSE.md README.md PATCHES.md stage/
chmod 755 stage/piu-piu
for target in "$@"; do
  tar -czf "dist/piu-piu-$target.tar.gz" -C stage .
done
rm -rf stage
(cd dist && sha256sum -- *.tar.gz > SHA256SUMS && cat SHA256SUMS)
