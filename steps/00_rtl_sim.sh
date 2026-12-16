#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 00: RTL Simulation (iverilog)"
cd "$DES"
iverilog -o "$R/results/prelay_sim/alu_rtl.vvp" "$DES/rtl/alu.v" "$DES/rtl/adder.v" "$DES/sim/tb_alu.v" > "$L/00_rtl_sim.log" 2>&1 || die "iverilog compile" "$L/00_rtl_sim.log"
vvp "$R/results/prelay_sim/alu_rtl.vvp" >> "$L/00_rtl_sim.log" 2>&1 || die "vvp sim" "$L/00_rtl_sim.log"
ok "RTL sim log: $L/00_rtl_sim.log"

