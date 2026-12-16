#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 12: DRC (KLayout, SCL 1.2um C1D)"
cd "$DES/drc_lvs"
klayout -b -r "$SCL/sclc1d/libs.tech/klayout/tech/drc/drc.lydrc" \
  -rd input=alu.gds -rd top_cell="$NAME" -rd report1="$DES/drc_lvs/scl_drc.txt" > "$L/12_drc.log" 2>&1 || die "klayout drc" "$L/12_drc.log"
N=$(grep -c "<item>" "$DES/drc_lvs/scl_drc.txt" || true)
echo "      DRC items: $N"
ok "report: $DES/drc_lvs/scl_drc.txt"
[ "$N" = "0" ] || die "DRC has $N items" "$L/12_drc.log"

