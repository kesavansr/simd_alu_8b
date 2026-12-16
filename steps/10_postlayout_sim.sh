#!/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
echo "== Step 10: Post-Layout SDF Simulation (iverilog)"
cd "$R/results/postlay_sim"
iverilog -gspecify -Tmax -o alu_post.vvp "$C1D/verilog/c1d.v" "$R/results/routing/simd_rt_sim.v" tb_alu_post.v > "$L/10_postlay_sim.log" 2>&1 || die "iverilog post" "$L/10_postlay_sim.log"
vvp alu_post.vvp >> "$L/10_postlay_sim.log" 2>&1 || die "vvp post" "$L/10_postlay_sim.log"
ok "post-layout sim log: $L/10_postlay_sim.log"

