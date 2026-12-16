# ----------------------------------------------------------------------------
# OpenROAD Routing Script for SCL 1200nm for FLOORPLAN
# ----------------------------------------------------------------------------

# Read design files
# Update these paths to your actual SCL120 .lib and .lef locations

read_liberty /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lib/c1d_core_typ.lib

read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/tech_c1d.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/core_c1d.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/io_c1d.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/corner_c1d.lef

read_verilog /home/kesav/Downloads/VLSI_files/simd_tapeout_final/syn/alu_syn.v

link_design alu

# Read SDC if it exists  -does not exist in shift register case.
if { [file exists /home/kesav/Downloads/VLSI_files/simd_tapeout_final/src/alu.sdc] } {
    read_sdc /home/kesav/Downloads/VLSI_files/simd_tapeout_final/src/alu.sdc
}

# The manual command that worked in your terminal
# Using 'eval' ensures the list from DIE_AREA is parsed correctly
initialize_floorplan -site $::env(PLACE_SITE) -die_area "$::env(DIE_AREA)" -core_area "$::env(CORE_AREA)"


# ---------------------------------------------------------
set block [[ord::get_db_block] getRows]
set count 0
foreach row $block {
    if { [expr $count % 2] != 0 } {
        # Delete every odd-numbered row to create a 1-row gap
        odb::dbRow_destroy $row
    }
    incr count
}
puts "Custom Row Modification: Removed alternating rows to prevent overlaps."
# ---------------------------------------------------------

# 4. Save the result
set output_def "/home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/floorplan/simd_fp.def"


write_def $output_def

puts "Success: Floorplan saved to runs folder."

