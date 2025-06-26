set SynModuleInfo {
  {SRCNAME welford_covariance_Pipeline_1 MODELNAME welford_covariance_Pipeline_1 RTLNAME top_welford_covariance_Pipeline_1
    SUBMODULES {
      {MODELNAME top_flow_control_loop_pipe_sequential_init RTLNAME top_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME top_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME welford_covariance_Pipeline_2 MODELNAME welford_covariance_Pipeline_2 RTLNAME top_welford_covariance_Pipeline_2}
  {SRCNAME welford_covariance_Pipeline_3 MODELNAME welford_covariance_Pipeline_3 RTLNAME top_welford_covariance_Pipeline_3}
  {SRCNAME welford_covariance_Pipeline_4 MODELNAME welford_covariance_Pipeline_4 RTLNAME top_welford_covariance_Pipeline_4}
  {SRCNAME welford_covariance_Pipeline_5 MODELNAME welford_covariance_Pipeline_5 RTLNAME top_welford_covariance_Pipeline_5}
  {SRCNAME welford_covariance_Pipeline_read_data_vector MODELNAME welford_covariance_Pipeline_read_data_vector RTLNAME top_welford_covariance_Pipeline_read_data_vector}
  {SRCNAME welford_covariance_Pipeline_calc_mean_next MODELNAME welford_covariance_Pipeline_calc_mean_next RTLNAME top_welford_covariance_Pipeline_calc_mean_next}
  {SRCNAME welford_covariance_Pipeline_update_variance_row_update_variance_col MODELNAME welford_covariance_Pipeline_update_variance_row_update_variance_col RTLNAME top_welford_covariance_Pipeline_update_variance_row_update_variance_col
    SUBMODULES {
      {MODELNAME top_fadd_32ns_32ns_32_2_full_dsp_1 RTLNAME top_fadd_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fmul_32ns_32ns_32_2_max_dsp_1 RTLNAME top_fmul_32ns_32ns_32_2_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 1 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME welford_covariance_Pipeline_update_mean MODELNAME welford_covariance_Pipeline_update_mean RTLNAME top_welford_covariance_Pipeline_update_mean}
  {SRCNAME welford_covariance_Pipeline_output_row_output_col MODELNAME welford_covariance_Pipeline_output_row_output_col RTLNAME top_welford_covariance_Pipeline_output_row_output_col}
  {SRCNAME welford_covariance MODELNAME welford_covariance RTLNAME top_welford_covariance
    SUBMODULES {
      {MODELNAME top_sitofp_32ns_32_2_no_dsp_1 RTLNAME top_sitofp_32ns_32_2_no_dsp_1 BINDTYPE op TYPE sitofp IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fsub_32ns_32ns_32_2_full_dsp_1 RTLNAME top_fsub_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fsub IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_faddfsub_32ns_32ns_32_2_full_dsp_1 RTLNAME top_faddfsub_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fdiv_32ns_32ns_32_5_no_dsp_1 RTLNAME top_fdiv_32ns_32ns_32_5_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME top_welford_covariance_X_re_RAM_AUTO_1R1W RTLNAME top_welford_covariance_X_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_welford_covariance_R_re_RAM_AUTO_1R1W RTLNAME top_welford_covariance_R_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_welford_covariance_mean_re_RAM_AUTO_1R1W RTLNAME top_welford_covariance_mean_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {GetMatrixElement<NoTranspose, 4, 4, x_complex<float> >} MODELNAME GetMatrixElement_NoTranspose_4_4_x_complex_float_s RTLNAME top_GetMatrixElement_NoTranspose_4_4_x_complex_float_s}
  {SRCNAME operator* MODELNAME operator_mul RTLNAME top_operator_mul}
  {SRCNAME operator+ MODELNAME operator_add RTLNAME top_operator_add}
  {SRCNAME qr_iteration MODELNAME qr_iteration RTLNAME top_qr_iteration
    SUBMODULES {
      {MODELNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 RTLNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_fsqrt_32ns_32ns_32_4_no_dsp_1 RTLNAME top_fsqrt_32ns_32ns_32_4_no_dsp_1 BINDTYPE op TYPE fsqrt IMPL fabric LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME top_sparsemux_7_2_32_1_1 RTLNAME top_sparsemux_7_2_32_1_1 BINDTYPE op TYPE sparsemux IMPL auto}
      {MODELNAME top_qr_iteration_A_re_RAM_AUTO_1R1W RTLNAME top_qr_iteration_A_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qr_iteration_q_i_re_RAM_AUTO_1R1W RTLNAME top_qr_iteration_q_i_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_U}
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_1_U}
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_2_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_0_i_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_1_i_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_2_i_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_3_i_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_4_i_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixTStrm_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixQStrm_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixRStrm1_U}
      {MODELNAME top_flow_control_loop_pipe RTLNAME top_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME top_flow_control_loop_pipe_U}
    }
  }
  {SRCNAME top MODELNAME top RTLNAME top IS_TOP 1
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S_x RTLNAME top_fifo_w64_d16_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixRStrm_U}
      {MODELNAME top_start_for_qr_iteration_U0 RTLNAME top_start_for_qr_iteration_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_qr_iteration_U0_U}
      {MODELNAME top_control_s_axi RTLNAME top_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
