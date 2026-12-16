#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 14: Padframe Integration (OS0274, 3x3mm SCL C1D)"
cd "$DES/padframe"
klayout -b -r "$DES/padframe/build_padframe.py" > "$L/14_padframe.log" 2>&1 || die "build_padframe" "$L/14_padframe.log"
md5sum OS0274_alu_03122026_v0.gds > OS0274_alu_03122026_v0.md5
ok "padframe GDS: $DES/padframe/OS0274_alu_03122026_v0.gds"

