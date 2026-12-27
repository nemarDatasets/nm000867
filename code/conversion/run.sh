#!/usr/bin/env bash
# Re-run the BIDS conversion of doi_10_13026_x3vc_p627 from sourcedata/doi_10.13026_x3vc-p627/ (not in this repository: download the release there first) (converter commit bfd3ff0319).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/doi_10.13026_x3vc-p627/ instead of the campaign path
# (<workspace>/fnirs500-20261103/data/doi/10.13026_x3vc-p627). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id doi_10_13026_x3vc_p627 --source "$ROOT/sourcedata/doi_10.13026_x3vc-p627" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "${FNIRS_TABLE_CONFIG:?Supply the original table configuration as an absolute path}" --commit bfd3ff0319
