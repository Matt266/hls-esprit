set SynModuleInfo {
  {SRCNAME {qrf_alt<true,4,4,qrfTraits,x_complex,x_complex >_Pipeline_col_copy_r_i} MODELNAME qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i
    SUBMODULES {
      {MODELNAME top_flow_control_loop_pipe_sequential_init RTLNAME top_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME top_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME {qrf_alt<true,4,4,qrfTraits,x_complex,x_complex >_Pipeline_calc_rotations} MODELNAME qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations
    SUBMODULES {
      {MODELNAME top_fdiv_32ns_32ns_32_5_no_dsp_1 RTLNAME top_fdiv_32ns_32ns_32_5_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 RTLNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_fsqrt_32ns_32ns_32_4_no_dsp_1 RTLNAME top_fsqrt_32ns_32ns_32_4_no_dsp_1 BINDTYPE op TYPE fsqrt IMPL fabric LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME top_sparsemux_7_2_32_1_1 RTLNAME top_sparsemux_7_2_32_1_1 BINDTYPE op TYPE sparsemux IMPL auto}
      {MODELNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qbkb RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qbkb BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qcud RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qcud BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qdEe RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qdEe BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_frp_fifoout RTLNAME top_frp_fifoout BINDTYPE interface TYPE internal_frp_fifoout}
      {MODELNAME top_frp_pipeline_valid RTLNAME top_frp_pipeline_valid BINDTYPE interface TYPE internal_frp_validbits INSTNAME top_frp_pipeline_valid_U}
    }
  }
  {SRCNAME qrf_alt<true,4,4,qrfTraits,x_complex,x_complex<float>>_Pipeline_update_q MODELNAME qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q}
  {SRCNAME {qrf_alt<true,4,4,qrfTraits,x_complex,x_complex >_Pipeline_col_assign_loop} MODELNAME qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop}
  {SRCNAME {qrf_alt<true, 4, 4, qrfTraits, x_complex<float>, x_complex<float> >} MODELNAME qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s
    SUBMODULES {
      {MODELNAME top_faddfsub_32ns_32ns_32_2_full_dsp_1 RTLNAME top_faddfsub_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fadd_32ns_32ns_32_2_full_dsp_1 RTLNAME top_fadd_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fmul_32ns_32ns_32_2_max_dsp_1 RTLNAME top_fmul_32ns_32ns_32_2_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_CONFIG_BATCH_CNTeOg RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_CONFIG_BATCH_CNTeOg BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_q_i_re_RAM_AUTO_fYi RTLNAME top_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_q_i_re_RAM_AUTO_fYi BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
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
  {SRCNAME {qrf<true, 4, 4, x_complex<float>, x_complex<float>, qrfTraits>} MODELNAME qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_s RTLNAME top_qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_s}
  {SRCNAME backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2 MODELNAME backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2 RTLNAME top_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2}
  {SRCNAME backSubstituteAlt<4,backSubstituteTraits,x_complex,x_complex<float>>_Pipeline_di MODELNAME backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di RTLNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di}
  {SRCNAME backSubstituteAlt<4,backSubstituteTraits,x_complex,x_complex<float>>_Pipeline_b_ MODELNAME backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s RTLNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s
    SUBMODULES {
      {MODELNAME top_fsub_32ns_32ns_32_2_full_dsp_1 RTLNAME top_fsub_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fsub IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_bjbC RTLNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_bjbC BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_blbW RTLNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_blbW BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME backSubstituteAlt<4,backSubstituteTraits,x_complex<float>,x_complex<float>> MODELNAME backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s RTLNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s
    SUBMODULES {
      {MODELNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_dincg RTLNAME top_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_dincg BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4 MODELNAME backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4 RTLNAME top_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4}
  {SRCNAME {backSubstitute<4,x_complex,x_complex,backSubstituteTraits >} MODELNAME backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s RTLNAME top_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s
    SUBMODULES {
      {MODELNAME top_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s_A_re_RAM_AUTO_1R1W RTLNAME top_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s_A_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s_B_re_RAM_AUTO_1R1W RTLNAME top_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s_B_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4}
  {SRCNAME matrixMultiplyAlt2 MODELNAME matrixMultiplyAlt2 RTLNAME top_matrixMultiplyAlt2
    SUBMODULES {
      {MODELNAME top_matrixMultiplyAlt2_sum_mult_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiplyAlt2_sum_mult_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6}
  {SRCNAME matrixMultiply MODELNAME matrixMultiply RTLNAME top_matrixMultiply
    SUBMODULES {
      {MODELNAME top_matrixMultiply_A_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiply_A_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {qrInverse<4,x_complex,x_complex,qrInverseTraits<4,x_complex,x_complex >>} MODELNAME qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_s RTLNAME top_qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_s
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixQStrm_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixRStrm_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixInverseRStrm_U}
      {MODELNAME top_start_for_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0 RTLNAME top_start_for_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0_U}
      {MODELNAME top_start_for_matrixMultiply_U0 RTLNAME top_start_for_matrixMultiply_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_matrixMultiply_U0_U}
    }
  }
  {SRCNAME matrixMultiply.1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 MODELNAME matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 RTLNAME top_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
  {SRCNAME matrixMultiply.1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 MODELNAME matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 RTLNAME top_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4}
  {SRCNAME matrixMultiplyAddTree MODELNAME matrixMultiplyAddTree RTLNAME top_matrixMultiplyAddTree}
  {SRCNAME matrixMultiply.1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 MODELNAME matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 RTLNAME top_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6}
  {SRCNAME matrixMultiply.1 MODELNAME matrixMultiply_1 RTLNAME top_matrixMultiply_1
    SUBMODULES {
      {MODELNAME top_matrixMultiply_1_C_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiply_1_C_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME least_squares<4> MODELNAME least_squares_4_s RTLNAME top_least_squares_4_s
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S_x RTLNAME top_fifo_w64_d16_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixInverseAStrm_U}
      {MODELNAME top_start_for_matrixMultiply_1_U0 RTLNAME top_start_for_matrixMultiply_1_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_matrixMultiply_1_U0_U}
    }
  }
  {SRCNAME top MODELNAME top RTLNAME top IS_TOP 1
    SUBMODULES {
      {MODELNAME top_control_s_axi RTLNAME top_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
