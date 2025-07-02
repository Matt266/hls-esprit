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
  {SRCNAME qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2 MODELNAME qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2 RTLNAME top_qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2}
  {SRCNAME {qrf_alt<false,4,4,my_qrf_traits,x_complex,x_complex >_Pipeline_col_copy_r_i} MODELNAME qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i RTLNAME top_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i}
  {SRCNAME qrf_alt_Pipeline_calc_rotations MODELNAME qrf_alt_Pipeline_calc_rotations RTLNAME top_qrf_alt_Pipeline_calc_rotations
    SUBMODULES {
      {MODELNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 RTLNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_fsqrt_32ns_32ns_32_4_no_dsp_1 RTLNAME top_fsqrt_32ns_32ns_32_4_no_dsp_1 BINDTYPE op TYPE fsqrt IMPL fabric LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME top_sparsemux_7_2_32_1_1 RTLNAME top_sparsemux_7_2_32_1_1 BINDTYPE op TYPE sparsemux IMPL auto}
      {MODELNAME top_qrf_alt_Pipeline_calc_rotations_void_qrf_alt_stream_stream_stream_x_complex_fbkb RTLNAME top_qrf_alt_Pipeline_calc_rotations_void_qrf_alt_stream_stream_stream_x_complex_fbkb BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_Pipeline_calc_rotations_void_qrf_alt_stream_stream_stream_x_complex_fcud RTLNAME top_qrf_alt_Pipeline_calc_rotations_void_qrf_alt_stream_stream_stream_x_complex_fcud BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_Pipeline_calc_rotations_void_qrf_alt_stream_stream_stream_x_complex_fdEe RTLNAME top_qrf_alt_Pipeline_calc_rotations_void_qrf_alt_stream_stream_stream_x_complex_fdEe BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_frp_fifoout RTLNAME top_frp_fifoout BINDTYPE interface TYPE internal_frp_fifoout}
      {MODELNAME top_frp_pipeline_valid RTLNAME top_frp_pipeline_valid BINDTYPE interface TYPE internal_frp_validbits INSTNAME top_frp_pipeline_valid_U}
    }
  }
  {SRCNAME {qrf_alt<false,4,4,my_qrf_traits,x_complex,x_complex >_Pipeline_update_q} MODELNAME qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q RTLNAME top_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q}
  {SRCNAME qrf_alt_Pipeline_col_assign_loop MODELNAME qrf_alt_Pipeline_col_assign_loop RTLNAME top_qrf_alt_Pipeline_col_assign_loop}
  {SRCNAME {qrf_alt<false, 4, 4, my_qrf_traits, x_complex<float>, x_complex<float> >} MODELNAME qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s RTLNAME top_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s
    SUBMODULES {
      {MODELNAME top_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_CONFIG_BATCeOg RTLNAME top_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_CONFIG_BATCeOg BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_q_i_re_RAM_fYi RTLNAME top_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_q_i_re_RAM_fYi BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_U}
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_1_U}
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_2_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_0_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_1_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_2_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_3_U}
      {MODELNAME top_fifo_w64_d2_S RTLNAME top_fifo_w64_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_4_U}
    }
  }
  {SRCNAME {qrf<false, 4, 4, x_complex<float>, x_complex<float>, my_qrf_traits>} MODELNAME qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_s RTLNAME top_qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_s}
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4}
  {SRCNAME matrixMultiplyAddTree MODELNAME matrixMultiplyAddTree RTLNAME top_matrixMultiplyAddTree}
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6}
  {SRCNAME matrixMultiply MODELNAME matrixMultiply RTLNAME top_matrixMultiply
    SUBMODULES {
      {MODELNAME top_matrixMultiply_C_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiply_C_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME qr_single_iteration MODELNAME qr_single_iteration RTLNAME top_qr_single_iteration
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixQStrm_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixRStrm_U}
      {MODELNAME top_start_for_matrixMultiply_U0 RTLNAME top_start_for_matrixMultiply_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_matrixMultiply_U0_U}
    }
  }
  {SRCNAME qr_iteration_Pipeline_VITIS_LOOP_81_3_VITIS_LOOP_82_4 MODELNAME qr_iteration_Pipeline_VITIS_LOOP_81_3_VITIS_LOOP_82_4 RTLNAME top_qr_iteration_Pipeline_VITIS_LOOP_81_3_VITIS_LOOP_82_4}
  {SRCNAME qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6 MODELNAME qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6 RTLNAME top_qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6}
  {SRCNAME qr_iteration MODELNAME qr_iteration RTLNAME top_qr_iteration
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S_x RTLNAME top_fifo_w64_d16_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixTinStrm_U}
      {MODELNAME top_fifo_w64_d16_S_x RTLNAME top_fifo_w64_d16_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixToutStrm_U}
    }
  }
  {SRCNAME top MODELNAME top RTLNAME top IS_TOP 1
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S_x0 RTLNAME top_fifo_w64_d16_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixRStrm_U}
      {MODELNAME top_start_for_qr_iteration_U0 RTLNAME top_start_for_qr_iteration_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_qr_iteration_U0_U}
      {MODELNAME top_control_s_axi RTLNAME top_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
