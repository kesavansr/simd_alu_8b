# ----------------------------------------------------------------------------
# OpenROAD OpenRCX Script for SCL 1200nm
# ----------------------------------------------------------------------------
set pdk "/home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d"

read_lef $pdk/digital_c1d/lef/tech_c1d.lef
read_lef $pdk/digital_c1d/lef/core_c1d.lef
read_lef $pdk/digital_c1d/lef/io_c1d.lef
read_lef $pdk/digital_c1d/lef/corner_c1d.lef

read_def /home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/routing/simd_rt.def

define_process_corner -ext_model_index 0 $pdk/libs.tech/openrcx/scl_c1d.rcx.lib
extract_parasitics -ext_model_file $pdk/libs.tech/openrcx/scl_c1d.rcx.lib
write_spef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/spef/alu_rt.spef

