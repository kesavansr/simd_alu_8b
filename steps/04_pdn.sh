#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 04: Power Distribution Network (OpenROAD)"
ol_run "bash $STEPS/or_stage.sh 04_pdn $DES/src/pdn_c1d.tcl" || die "PDN" "$L/04_pdn.log"
OUT="$R/results/floorplan/simd_pdn.def"
[ -s "$OUT" ] || die "no PDN DEF written" "$L/04_pdn.log"
ok "output: $OUT"

