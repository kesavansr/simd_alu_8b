#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 08: Parasitic Extraction (OpenRCX)"
ol_run "bash $STEPS/or_stage.sh 08_rcx $DES/src/rcx_c1d.tcl" || die "RCX" "$L/08_rcx.log"
OUT="$R/results/spef/alu_rt.spef"
[ -s "$OUT" ] || die "no SPEF written" "$L/08_rcx.log"
ok "output: $OUT"

