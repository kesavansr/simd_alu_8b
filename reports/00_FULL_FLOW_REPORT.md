# `OS0274 — SIMD_ALU_8B` Full Flow Report (`simd_tapeout_final`)

- **Design:** `alu` (8-bit Reconfigurable SIMD ALU)
- **Top Cell (Full Chip):** `OS0274`
- **PDK:** SCL 1.2 µm CMOS (`sclc1d`, 2-metal `metal1`/`metal2`, `0.005 µm` grid)
- **Target Clock:** `40 MHz` (`25 ns` period)

## Stage-by-Stage Reports Index

| Step | Stage | Report File | Status / Key Result |
| :--- | :--- | :--- | :--- |
| `00` | RTL Simulation | [00_rtl_sim.rpt](00_rtl_sim.rpt) | **PASS** (`out_data = 11100001`) |
| `01` | Logic Synthesis (Yosys) | [01_synthesis_stats.rpt](01_synthesis_stats.rpt) | **PASS** (`335` cells, `344` wires) |
| `02` | Gate-Level Simulation | [02_gate_sim.rpt](02_gate_sim.rpt) | **PASS** (`out_data = 11100001`) |
| `03` | Floorplan (OpenROAD) | [03_floorplan.rpt](03_floorplan.rpt) | **PASS** (`2000 × 2000 µm` core die) |
| `04` | Power Grid / PDN | [04_pdn.rpt](04_pdn.rpt) | **PASS** (`VDD`/`VSS` rings & rails) |
| `05` | Placement (OpenROAD) | [05_placement_latest.rpt](05_placement_latest.rpt) | Logged (`_latest` reflects Dec 4 `DELBUF` test) |
| `06` | Clock Tree Synthesis | [06_cts_latest.rpt](06_cts_latest.rpt) | Logged |
| `07` | Detailed Routing | [07_routing_latest.rpt](07_routing_latest.rpt) | Logged (`252,714 µm` wire, `3,547` vias) |
| `08` | Parasitic Extraction (OpenRCX) | [08_rcx_latest.rpt](08_rcx_latest.rpt) | Logged (`alu_rt.spef`) |
| `09` | Static Timing Analysis (OpenSTA) | [09_sta_wns_latest.rpt](09_sta_wns_latest.rpt), [09_sta_drv_latest.rpt](09_sta_drv_latest.rpt) | Preserved tapeout GDS: `WNS = 0.00 ns`, `+7.06 ns` setup, `+4.15 ns` hold; `max_slew` note documented |
| `10` | Post-Layout SDF Simulation | [10_postlay_sim.rpt](10_postlay_sim.rpt) | **PASS** (`out_data = 11100001`) |
| `11` | Core GDS & CDL Generation | [11_gds_cdl.rpt](11_gds_cdl.rpt) | **PASS** (`alu.gds`, `alu.cdl`) |
| `12` | Core DRC (`drc.lydrc`) | [12_core_drc_summary.rpt](12_core_drc_summary.rpt), [12_core_drc.lyrdb](12_core_drc.lyrdb) | **PASS** (`0` items) |
| `13` | Core LVS (`lvs_flat.lylvs`) | [13_core_lvs.rpt](13_core_lvs.rpt) | **PASS** (`Congratulations! Netlists match.`) |
| `14`–`16` | Full-Chip Padframe, DRC & LVS | [14_16_chip_signoff.rpt](14_16_chip_signoff.rpt), [15_chip_drc.lyrdb](15_chip_drc.lyrdb), [14_chip_gds.md5](14_chip_gds.md5) | **PASS** (`3 × 3 mm`, `0` DRC, LVS match, MD5 `e92cc3dcf1dd2f56b7a00a07809b7f6d`) |

