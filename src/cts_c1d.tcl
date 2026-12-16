# ----------------------------------------------------------------------------
# OpenROAD Routing Script for SCL 1200nm for CTS
# ----------------------------------------------------------------------------

# Read design files
# Update these paths to your actual SCL120 .lib and .lef locations

read_liberty /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lib/c1d_core_typ.lib

read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/tech_c1d.lef
# read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/core_c1d.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/src/core_c1d_obs.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/io_c1d.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/corner_c1d.lef

read_db /home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/placement/simd_plcts.odb

# Define the clock constraints manually since characterization failed
set_cmd_units -time ns -capacitance pF -resistance kOhm -voltage V -current mA

# Create the clock tree
create_clock -name clk -period 10 [get_ports clk]
set_propagated_clock [all_clocks]

# We use the buffers you identified in your SCL180 library
clock_tree_synthesis -root_buf INVR01 -buf_list "INVR01" -sink_clustering_enable

# Legalize the newly inserted buffers
#hold_slack_margin 0.1
#setup_slack_margin 0.0

repair_clock_nets

# detailed_placement
set_placement_padding -global -left 2 -right 2
detailed_placement -disallow_one_site_gaps

set ::env(FP_FILL_CELL) "FILLER1 FILLER2 FILLER3 FILLER4 FILLER5"
filler_placement -prefix FILLER [list "FILLER1" "FILLER2" "FILLER3" "FILLER4" "FILLER5"]

# Save the result
write_db /home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/cts/simd_plcts.odb



write_def "/home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/cts/simd_plcts.def"

