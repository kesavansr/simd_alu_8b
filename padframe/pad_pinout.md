# OS0274 Padframe Pinout & Signoff Summary

- **Top Cell:** `OS0274`
- **Die Size:** `3000.000 × 3000.000 µm` (`(0.000, 0.000)` to `(3000.000, 3000.000)`)
- **Padframe:** SCL C1D `frame3mmx3mm.gds` (`28` total pads: `20` routed signal pads, `4` unused placeholder pads, `2 PVDD01`, `2 PVSS01`)
- **Core (`alu`):** `2000 × 2000 µm` placed at `(500.0, 500.0)`
- **Silicon Number (`OS0274`):** Placed unmodified at `(2200.0, 340.0)`

## Signal Pad Mapping (`PAD1..PAD24`)

| Pad | Edge | Cell | Signal |
| :--- | :--- | :--- | :--- |
| `PAD1` | Bottom | `IPAD20` | `input_data[1]` |
| `PAD2` | Bottom | `OPAD04` | `out_data[0]` |
| `PAD3` | Bottom | `IPAD20` | `input_data[3]` |
| `PAD4` | Bottom | `OPAD04` | `out_data[4]` |
| `PAD5` | Bottom | `OPAD04` | `out_data[3]` |
| `PAD6` | Bottom | `IPAD20` | `input_data[6]` |
| `PAD7` | Bottom | `IPAD20` | `input_data[5]` |
| `PAD8` | Right | `IPAD20` | `input_data[2]` |
| `PAD9` | Right | `AIPAD00` | Unused (tied/placeholder) |
| `PAD10` | Right | `IPAD00` | Unused (`PAD10_OUT`) |
| `PAD11` | Right | `AIPAD00` | Unused (tied/placeholder) |
| `PAD12` | Right | `IPAD00` | Unused (`PAD12_OUT`) |
| `PAD13` | Top | `OPAD04` | `out_data[1]` |
| `PAD14` | Top | `IPAD20` | `load_sel[0]` |
| `PAD15` | Top | `IPAD20` | `input_data[7]` |
| `PAD16` | Top | `OPAD04` | `out_data[6]` |
| `PAD17` | Top | `IPAD20` | `input_data[4]` |
| `PAD18` | Top | `OPAD04` | `out_data[2]` |
| `PAD19` | Top | `IPAD20` | `load_sel[1]` |
| `PAD20` | Left | `OPAD04` | `out_data[7]` |
| `PAD21` | Left | `OPAD04` | `out_data[5]` |
| `PAD22` | Left | `IPAD20` | `input_data[0]` |
| `PAD23` | Left | `IPAD20` | `rst` |
| `PAD24` | Left | `IPAD20` | `clk` |

## Power Pads

- `PVDD01` (×2): `VDD` core/IO power ring (`M1` strap from left `PVDD01` at `y = 1055..1070` to `alu` `VDD` `M2` ring at `x = 568.5`).
- `PVSS01` (×2): `VSS` core/IO ground ring (`M2` + `M1` strap from left `PVSS01` at `y = 1891..1900` to `alu` `VSS` `M2` ring at `x = 562.5`).

## Signoff Verification

- **Full-Chip DRC (`drc.lydrc`):** `0` items ([OS0274_alu_03122026_v0_drc.txt](file:///home/kesav/Downloads/VLSI_files/simd_tapeout/padframe/OS0274_alu_03122026_v0_drc.txt))
- **Full-Chip LVS (`lvs_flat.lylvs`):** `INFO : Congratulations! Netlists match.` ([lvs.log](file:///home/kesav/Downloads/VLSI_files/simd_tapeout/padframe/lvs.log))
- **MD5 (`OS0274_alu_03122026_v0.gds`):** `55677863fded1b59a3e9c74872e98bc0` ([OS0274_alu_03122026_v0.md5](file:///home/kesav/Downloads/VLSI_files/simd_tapeout/padframe/OS0274_alu_03122026_v0.md5))

