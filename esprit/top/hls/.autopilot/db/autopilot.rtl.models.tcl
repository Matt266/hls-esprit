set SynModuleInfo {
  {SRCNAME Block_entry.split_proc MODELNAME Block_entry_split_proc RTLNAME top_Block_entry_split_proc}
  {SRCNAME retrieve_doas<4>_Pipeline_VITIS_LOOP_17_1 MODELNAME retrieve_doas_4_Pipeline_VITIS_LOOP_17_1 RTLNAME top_retrieve_doas_4_Pipeline_VITIS_LOOP_17_1
    SUBMODULES {
      {MODELNAME top_flow_control_loop_pipe_sequential_init RTLNAME top_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME top_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME atan2_generic<float>_Pipeline_1 MODELNAME atan2_generic_float_Pipeline_1 RTLNAME top_atan2_generic_float_Pipeline_1
    SUBMODULES {
      {MODELNAME top_atan2_generic_float_Pipeline_1_cordic_ctab_table_128_ROM_AUTO_1R RTLNAME top_atan2_generic_float_Pipeline_1_cordic_ctab_table_128_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME atan2_generic<float> MODELNAME atan2_generic_float_s RTLNAME top_atan2_generic_float_s
    SUBMODULES {
      {MODELNAME top_fdiv_32ns_32ns_32_5_no_dsp_1 RTLNAME top_fdiv_32ns_32ns_32_5_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 4 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME atan2_cordic<float> MODELNAME atan2_cordic_float_s RTLNAME top_atan2_cordic_float_s
    SUBMODULES {
      {MODELNAME top_fsub_32ns_32ns_32_2_full_dsp_1 RTLNAME top_fsub_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fsub IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 RTLNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME generic_asin<float>_Pipeline_1 MODELNAME generic_asin_float_Pipeline_1 RTLNAME top_generic_asin_float_Pipeline_1}
  {SRCNAME generic_asin<float> MODELNAME generic_asin_float_s RTLNAME top_generic_asin_float_s
    SUBMODULES {
      {MODELNAME top_fpext_32ns_64_1_no_dsp_1 RTLNAME top_fpext_32ns_64_1_no_dsp_1 BINDTYPE op TYPE fpext IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_sparsemux_11_4_55_1_1 RTLNAME top_sparsemux_11_4_55_1_1 BINDTYPE op TYPE sparsemux IMPL auto}
    }
  }
  {SRCNAME retrieve_doas<4>_Pipeline_VITIS_LOOP_30_3 MODELNAME retrieve_doas_4_Pipeline_VITIS_LOOP_30_3 RTLNAME top_retrieve_doas_4_Pipeline_VITIS_LOOP_30_3}
  {SRCNAME retrieve_doas<4> MODELNAME retrieve_doas_4_s RTLNAME top_retrieve_doas_4_s
    SUBMODULES {
      {MODELNAME top_fmul_32ns_32ns_32_2_max_dsp_1 RTLNAME top_fmul_32ns_32ns_32_2_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_retrieve_doas_4_s_Phasors_re_RAM_AUTO_1R1W RTLNAME top_retrieve_doas_4_s_Phasors_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_retrieve_doas_4_s_DoAs_RAM_AUTO_1R1W RTLNAME top_retrieve_doas_4_s_DoAs_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME top MODELNAME top RTLNAME top IS_TOP 1
    SUBMODULES {
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME bitcast_ln31_loc_channel_U}
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME bitcast_ln31_1_loc_channel_U}
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME bitcast_ln31_2_loc_channel_U}
      {MODELNAME top_control_s_axi RTLNAME top_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
