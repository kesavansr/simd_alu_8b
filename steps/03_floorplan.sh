#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 03: Floorplan (OpenROAD)"
[ -s "$NETLIST" ] || die "netlist missing: $NETLIST (run 01_synthesis.sh)"
ol_run "bash $STEPS/or_stage.sh 03_floorplan $DES/src/floorplan_c1d.tcl" || die "Floorplan" "$L/03_floorplan.log"
OUT="$R/results/floorplan/simd_fp.def"
[ -s "$OUT" ] || die "no floorplan DEF written" "$L/03_floorplan.log"
ok "output: $OUT"

