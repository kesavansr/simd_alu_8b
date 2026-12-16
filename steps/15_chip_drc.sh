#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 15: Full-Chip DRC (OS0274, SCL 1.2um C1D)"
cd "$DES/padframe"
klayout -b -r "$SCL/sclc1d/libs.tech/klayout/tech/drc/drc.lydrc" \
  -rd input="$DES/padframe/OS0274_alu_03122026_v0.gds" \
  -rd top_cell=OS0274 \
  -rd report1="$DES/padframe/OS0274_alu_03122026_v0_drc.txt" > "$L/15_chip_drc.log" 2>&1 || die "full-chip drc" "$L/15_chip_drc.log"
N=$(grep -c "<item>" "$DES/padframe/OS0274_alu_03122026_v0_drc.txt" || true)
echo "      Full-chip DRC items: $N"
ok "report: $DES/padframe/OS0274_alu_03122026_v0_drc.txt"
[ "$N" = "0" ] || die "Full-chip DRC has $N items" "$L/15_chip_drc.log"

