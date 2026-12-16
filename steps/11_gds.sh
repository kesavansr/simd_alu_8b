#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 11: GDSII Assembly & Cleanup (KLayout)"
cd "$DES/drc_lvs"
cp "$R/results/routing/simd_rt.def" .
cp "$R/results/routing/simd_rt_pwr.v" .
klayout -b -r def2gds.py > "$L/11_gds.log" 2>&1 || die "def2gds" "$L/11_gds.log"
klayout -b -r fix_drc_gds.py >> "$L/11_gds.log" 2>&1 || die "fix_drc_gds" "$L/11_gds.log"
ok "GDS: $DES/drc_lvs/alu.gds"

