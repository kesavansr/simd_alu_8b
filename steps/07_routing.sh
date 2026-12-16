#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 07: Routing (OpenROAD)"
ol_run "bash $STEPS/or_stage.sh 07_routing $DES/src/routing_c1d.tcl" || die "Routing" "$L/07_routing.log"
OUT="$R/results/routing/simd_rt.def"
[ -s "$OUT" ] || die "no routed DEF written" "$L/07_routing.log"
ok "output: $OUT"

