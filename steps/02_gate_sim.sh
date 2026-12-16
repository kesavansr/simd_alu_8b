#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 02: Gate-Level Simulation (iverilog)"
[ -s "$NETLIST" ] || die "netlist missing: $NETLIST (run 01_synthesis.sh)"
cd "$DES"
iverilog -o "$R/results/prelay_sim/alu_gate.vvp" "$C1D/verilog/c1d.v" "$NETLIST" "$R/results/postlay_sim/tb_alu_post.v" > "$L/02_gate_sim.log" 2>&1 || die "iverilog gate" "$L/02_gate_sim.log"
vvp "$R/results/prelay_sim/alu_gate.vvp" >> "$L/02_gate_sim.log" 2>&1 || die "vvp gate" "$L/02_gate_sim.log"
ok "gate sim log: $L/02_gate_sim.log"

