#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 01: Synthesis (Yosys)"
cd "$DES/syn"
yosys -s synth_simd.ys > "$L/01_synthesis.log" 2>&1 || die "yosys" "$L/01_synthesis.log"
ok "netlist: $DES/syn/alu_syn.v"

