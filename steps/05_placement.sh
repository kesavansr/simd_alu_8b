#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 05: Placement (OpenROAD)"
ol_run "bash $STEPS/or_stage.sh 05_placement $DES/src/placement_c1d.tcl" || die "Placement" "$L/05_placement.log"
OUT="$R/results/placement/simd_pl.def"
[ -s "$OUT" ] || die "no placement DEF written" "$L/05_placement.log"
ok "output: $OUT"

