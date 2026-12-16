#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 09: Static Timing Analysis (OpenSTA)"
ol_run "sta $DES/src/run_sta.tcl" > "$L/09_sta.log" 2>&1 || die "opensta" "$L/09_sta.log"
ok "SDF: $R/results/sta/alu_rt.sdf"

