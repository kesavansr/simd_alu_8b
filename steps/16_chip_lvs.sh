#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 16: Full-Chip LVS (OS0274, KLayout flat mode)"
cd "$DES/padframe"
klayout -b -r "$DES/drc_lvs/lvs_flat.lylvs" \
  -rd input="$DES/padframe/OS0274_alu_03122026_v0.gds" \
  -rd top_cell=OS0274 \
  -rd schematic1="$DES/padframe/OS0274_alu_03122026_v0.cdl" > "$L/16_chip_lvs.log" 2>&1 || die "full-chip lvs" "$L/16_chip_lvs.log"
grep -q "Congratulations! Netlists match" "$L/16_chip_lvs.log" || die "Full-chip LVS mismatch" "$L/16_chip_lvs.log"
ok "Full-chip LVS passed: $DES/padframe/OS0274.lvsdb"

