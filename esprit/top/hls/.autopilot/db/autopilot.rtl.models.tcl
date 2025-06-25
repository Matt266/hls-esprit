set SynModuleInfo {
  {SRCNAME welford_covariance<4>_Pipeline_1 MODELNAME welford_covariance_4_Pipeline_1 RTLNAME top_welford_covariance_4_Pipeline_1
    SUBMODULES {
      {MODELNAME top_flow_control_loop_pipe_sequential_init RTLNAME top_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME top_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME welford_covariance<4>_Pipeline_2 MODELNAME welford_covariance_4_Pipeline_2 RTLNAME top_welford_covariance_4_Pipeline_2}
  {SRCNAME welford_covariance<4>_Pipeline_3 MODELNAME welford_covariance_4_Pipeline_3 RTLNAME top_welford_covariance_4_Pipeline_3}
  {SRCNAME welford_covariance<4>_Pipeline_4 MODELNAME welford_covariance_4_Pipeline_4 RTLNAME top_welford_covariance_4_Pipeline_4}
  {SRCNAME welford_covariance<4>_Pipeline_5 MODELNAME welford_covariance_4_Pipeline_5 RTLNAME top_welford_covariance_4_Pipeline_5}
  {SRCNAME welford_covariance<4>_Pipeline_read_data_vector MODELNAME welford_covariance_4_Pipeline_read_data_vector RTLNAME top_welford_covariance_4_Pipeline_read_data_vector}
  {SRCNAME welford_covariance<4>_Pipeline_calc_mean_next MODELNAME welford_covariance_4_Pipeline_calc_mean_next RTLNAME top_welford_covariance_4_Pipeline_calc_mean_next}
  {SRCNAME welford_covariance<4>_Pipeline_update_variance_row_update_variance_col MODELNAME welford_covariance_4_Pipeline_update_variance_row_update_variance_col RTLNAME top_welford_covariance_4_Pipeline_update_variance_row_update_variance_col
    SUBMODULES {
      {MODELNAME top_fadd_32ns_32ns_32_2_full_dsp_1 RTLNAME top_fadd_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fmul_32ns_32ns_32_2_max_dsp_1 RTLNAME top_fmul_32ns_32ns_32_2_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 1 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME welford_covariance<4>_Pipeline_update_mean MODELNAME welford_covariance_4_Pipeline_update_mean RTLNAME top_welford_covariance_4_Pipeline_update_mean}
  {SRCNAME welford_covariance<4>_Pipeline_output_row_output_col MODELNAME welford_covariance_4_Pipeline_output_row_output_col RTLNAME top_welford_covariance_4_Pipeline_output_row_output_col}
  {SRCNAME welford_covariance<4> MODELNAME welford_covariance_4_s RTLNAME top_welford_covariance_4_s
    SUBMODULES {
      {MODELNAME top_sitofp_32ns_32_2_no_dsp_1 RTLNAME top_sitofp_32ns_32_2_no_dsp_1 BINDTYPE op TYPE sitofp IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fsub_32ns_32ns_32_2_full_dsp_1 RTLNAME top_fsub_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fsub IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_faddfsub_32ns_32ns_32_2_full_dsp_1 RTLNAME top_faddfsub_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fdiv_32ns_32ns_32_6_no_dsp_1 RTLNAME top_fdiv_32ns_32ns_32_6_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 5 ALLOW_PRAGMA 1}
      {MODELNAME top_welford_covariance_4_s_X_re_RAM_AUTO_1R1W RTLNAME top_welford_covariance_4_s_X_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_welford_covariance_4_s_R_re_RAM_AUTO_1R1W RTLNAME top_welford_covariance_4_s_R_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_welford_covariance_4_s_mean_re_RAM_AUTO_1R1W RTLNAME top_welford_covariance_4_s_mean_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME top MODELNAME top RTLNAME top IS_TOP 1
    SUBMODULES {
      {MODELNAME top_control_s_axi RTLNAME top_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
