# 8-Bit Reconfigurable SIMD ALU (`OS0274 — SIMD_ALU_8B`)

Full-chip **RTL-to-GDSII ASIC tapeout** of an 8-bit reconfigurable SIMD Arithmetic Logic Unit (`alu`) targeting the **SCL 1.2 µm CMOS (`sclc1d`, 5V)** process under the **eChipHub–SCL MPW Shuttle Program**.

![Full-Chip GDSII Layout](assets/OS0274_gds_screenshot.png)

---

## Key Specifications & Signoff Summary

| Parameter | Value |
| :--- | :--- |
| **Silicon Number / Top Cell** | `OS0274` |
| **Technology / PDK** | SCL `1.2 µm` CMOS (`sclc1d`, `5.0 V`, 2-metal `metal1`/`metal2`) |
| **Die Size (Full Chip)** | `3000 × 3000 µm` (`3 mm × 3 mm`, `frame3mmx3mm` padframe) |
| **Core Size (`alu`)** | `2000 × 2000 µm` (`335` standard cells) |
| **Clock Frequency / Period** | `40 MHz` (`25 ns` period) |
| **Static Timing (OpenSTA)** | Setup slack `+7.06 ns` (`WNS = 0.00 ns`, `TNS = 0.00 ns`), Hold slack `+4.15 ns` |
| **Core Power (40 MHz)** | `25.8 mW` (`~5.16 mA` @ `5.0 V`) |
| **Post-Layout Simulation** | **PASS** (`iverilog` + `alu_rt.sdf`) |
| **Full-Chip DRC (`drc.lydrc`)** | **0 violations** |
| **Full-Chip LVS (`lvs_flat.lylvs`)** | **Match** (`Congratulations! Netlists match.`) |

---

## Architecture & RTL-to-GDSII Flow

<p align="center">
  <img src="assets/simd_arch_diagram.png" width="48%" alt="SIMD Architecture"/>
  <img src="assets/simd_flow_diagram.png" width="48%" alt="RTL-to-GDSII Flow"/>
</p>

- **Architecture:** Time-multiplexed 8-bit input interface (`input_data[7:0]`, `load_sel[1:0]`) loads `input_a`, `input_b`, 3-bit `opcode`, and 2-bit `bit_sel` lane-width configuration into `adder` for parallel sub-word execution, producing registered `out_data[7:0]`.
- **Open-Source EDA Flow:**
  1. **Simulation & Synthesis:** Icarus Verilog (`00_rtl_sim.sh`, `02_gate_sim.sh`) + Yosys (`01_synthesis.sh`)
  2. **Physical Design:** OpenROAD (`03_floorplan.sh`–`07_routing.sh`: Floorplan, PDN, Placement, CTS, Detailed Routing)
  3. **Extraction & Timing:** OpenRCX (`08_rcx.sh`) + OpenSTA (`09_sta.sh`) + SDF Simulation (`10_postlayout_sim.sh`)
  4. **GDSII & Signoff:** Magic + KLayout (`11_gds.sh`–`16_chip_lvs.sh`: `frame3mmx3mm` padframe, `OS0274` mark, full-chip DRC & flat LVS)

---

## Repository Structure

```text
simd_alu_8b/
├── rtl/        # Verilog RTL (alu.v, adder.v)
├── sim/        # RTL testbench (tb_alu.v)
├── syn/        # Yosys synthesis script & gate-level netlist
├── src/        # OpenROAD Tcl scripts & SDC constraints (alu.sdc)
├── steps/      # Automated flow scripts (00_rtl_sim.sh .. 16_chip_lvs.sh)
├── padframe/   # KLayout padframe builder (build_padframe.py), CDL, pinout, DRC report
├── reports/    # Synthesis, simulation, DRC, and LVS signoff reports
└── assets/     # GDSII render, architecture, and workflow diagrams
```

*(Note: Proprietary/licensed PDK and foundry padframe binaries are excluded via `.gitignore`.)*
