#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 13: LVS (KLayout flat mode)"
cd "$DES/drc_lvs"
klayout -b -r lvs_flat.lylvs -rd input=alu.gds -rd top_cell="$NAME" > "$L/13_lvs.log" 2>&1 || die "klayout lvs" "$L/13_lvs.log"
grep -q "Congratulations! Netlists match" "$L/13_lvs.log" || die "LVS mismatch" "$L/13_lvs.log"
ok "LVS passed: $DES/drc_lvs/alu.lvsdb"

