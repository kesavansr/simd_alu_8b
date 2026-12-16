#!/bin/bash
# Runs steps 00 to 16 in order and stops at the first failure.
D=$(dirname "${BASH_SOURCE[0]}")
for s in 00_rtl_sim 01_synthesis 02_gate_sim 03_floorplan 04_pdn 05_placement 06_cts 07_routing \
         08_rcx 09_sta 10_postlayout_sim 11_gds 12_drc 13_lvs \
         14_padframe 15_chip_drc 16_chip_lvs; do
  bash "$D/$s.sh" || exit 1
done
echo "All steps passed."

