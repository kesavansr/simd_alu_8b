# ----------------------------------------------------------------------------
# OpenROAD Routing Script for SCL 1200nm for PLACEMENT
# ----------------------------------------------------------------------------

# Read design files
# Update these paths to your actual SCL120 .lib and .lef locations
read_liberty /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lib/c1d_core_typ.lib

read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/tech_c1d.lef
# read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/core_c1d.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/src/core_c1d_obs.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/io_c1d.lef
read_lef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d/digital_c1d/lef/corner_c1d.lef


read_def "/home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/floorplan/simd_pdn.def"

#make_placement_blockage -boundary {2237.5 993.7 2240.1 4022.4} -type soft 
# Direct placement without any variable dependencies
set_placement_padding -global -left 15 -right 15
#set_placement_padding -global -top 2 -bottom 2
make_tracks metal1 -x_offset 0.0 -x_pitch 4.0 -y_offset 0.0 -y_pitch 4.0
make_tracks metal2 -x_offset 0.0 -x_pitch 4.2 -y_offset 0.0 -y_pitch 4.2
# place_pins -hor_layers {metal1} -ver_layers {metal2}
place_pins -hor_layers {metal1} -ver_layers {metal2} -min_distance 40 

global_placement -density 0.55 -overflow 0.2 -init_density_penalty 0.02
# detailed_placement
detailed_placement -disallow_one_site_gaps
check_placement -verbose
#set ::env(FP_FILL_CELL) "FILLER1 FILLER2 FILLER3 FILLER4 FILLER5"
#filler_placement -prefix FILLER [list "FILLER1" "FILLER2" "FILLER3" "FILLER4" "FILLER5"]

write_def "/home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/placement/simd_pl.def"

puts "Success: Manual placement reached."

write_db /home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/placement/simd_plcts.odb


