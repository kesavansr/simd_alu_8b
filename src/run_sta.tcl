# ----------------------------------------------------------------------------
# OpenSTA Post-Layout Timing Script for SCL 1200nm
# ----------------------------------------------------------------------------
set pdk "/home/kesav/Downloads/VLSI_files/simd_tapeout_final/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks/sclc1d"
set sta_dir "/home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/sta"

read_liberty $pdk/digital_c1d/lib/c1d_core_typ.lib
read_verilog /home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/routing/simd_rt_sim.v
link_design alu

read_spef /home/kesav/Downloads/VLSI_files/simd_tapeout_final/runs/RUN/results/spef/alu_rt.spef
read_sdc /home/kesav/Downloads/VLSI_files/simd_tapeout_final/src/alu.sdc

report_checks -path_delay min_max -format full_clock_expanded > $sta_dir/timing_report.txt
report_check_types -max_slew -max_capacitance -max_fanout > $sta_dir/drv_report.txt
report_check_types -max_slew -max_capacitance -max_fanout -violators >> $sta_dir/drv_report.txt
report_tns > $sta_dir/tns_report.txt
report_wns > $sta_dir/wns_report.txt

write_sdf $sta_dir/alu_rt.sdf
exit
