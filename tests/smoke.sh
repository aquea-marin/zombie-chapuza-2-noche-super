#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"
make all >/dev/null
OUT=$(./build/zombie-chapuza-2-noche-super --demo --demo-seconds 3 2>&1)
echo "$OUT" | grep -q '^demo: oleada='
echo "smoke OK · $(echo "$OUT" | grep '^demo:')"
