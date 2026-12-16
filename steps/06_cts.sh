#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 06: Clock Tree Synthesis (OpenROAD)"
ol_run "bash $STEPS/or_stage.sh 06_cts $DES/src/cts_c1d.tcl" || die "CTS" "$L/06_cts.log"
OUT="$R/results/cts/simd_plcts.def"
[ -s "$OUT" ] || die "no CTS DEF written" "$L/06_cts.log"
ok "output: $OUT"

