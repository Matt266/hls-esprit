set SynModuleInfo {
  {SRCNAME entry_proc20 MODELNAME entry_proc20 RTLNAME top_entry_proc20}
  {SRCNAME Block_entry.split_proc MODELNAME Block_entry_split_proc RTLNAME top_Block_entry_split_proc}
  {SRCNAME receive_input_Pipeline_VITIS_LOOP_76_1 MODELNAME receive_input_Pipeline_VITIS_LOOP_76_1 RTLNAME top_receive_input_Pipeline_VITIS_LOOP_76_1
    SUBMODULES {
      {MODELNAME top_flow_control_loop_pipe_sequential_init RTLNAME top_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME top_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME receive_input MODELNAME receive_input RTLNAME top_receive_input
    SUBMODULES {
      {MODELNAME top_receive_input_in_real_RAM_AUTO_1R1W RTLNAME top_receive_input_in_real_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_regslice_both RTLNAME top_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
    }
  }
  {SRCNAME entry_proc MODELNAME entry_proc RTLNAME top_entry_proc}
  {SRCNAME welford_covariance<4>_Pipeline_read_data_vector MODELNAME welford_covariance_4_Pipeline_read_data_vector RTLNAME top_welford_covariance_4_Pipeline_read_data_vector}
  {SRCNAME welford_covariance<4>_Pipeline_calc_mean_next MODELNAME welford_covariance_4_Pipeline_calc_mean_next RTLNAME top_welford_covariance_4_Pipeline_calc_mean_next
    SUBMODULES {
      {MODELNAME top_sparsemux_9_2_32_1_1 RTLNAME top_sparsemux_9_2_32_1_1 BINDTYPE op TYPE sparsemux IMPL auto}
    }
  }
  {SRCNAME welford_covariance<4>_Pipeline_update_variance_row_update_variance_col MODELNAME welford_covariance_4_Pipeline_update_variance_row_update_variance_col RTLNAME top_welford_covariance_4_Pipeline_update_variance_row_update_variance_col
    SUBMODULES {
      {MODELNAME top_fadd_32ns_32ns_32_4_full_dsp_1 RTLNAME top_fadd_32ns_32ns_32_4_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME top_fmul_32ns_32ns_32_3_max_dsp_1 RTLNAME top_fmul_32ns_32ns_32_3_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME welford_covariance<4>_Pipeline_update_mean MODELNAME welford_covariance_4_Pipeline_update_mean RTLNAME top_welford_covariance_4_Pipeline_update_mean}
  {SRCNAME welford_covariance<4>_Pipeline_output_row_output_col MODELNAME welford_covariance_4_Pipeline_output_row_output_col RTLNAME top_welford_covariance_4_Pipeline_output_row_output_col}
  {SRCNAME welford_covariance<4> MODELNAME welford_covariance_4_s RTLNAME top_welford_covariance_4_s
    SUBMODULES {
      {MODELNAME top_sitofp_32ns_32_4_no_dsp_1 RTLNAME top_sitofp_32ns_32_4_no_dsp_1 BINDTYPE op TYPE sitofp IMPL auto LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME top_fsub_32ns_32ns_32_4_full_dsp_1 RTLNAME top_fsub_32ns_32ns_32_4_full_dsp_1 BINDTYPE op TYPE fsub IMPL fulldsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME top_faddfsub_32ns_32ns_32_4_full_dsp_1 RTLNAME top_faddfsub_32ns_32ns_32_4_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME top_fdiv_32ns_32ns_32_9_no_dsp_1 RTLNAME top_fdiv_32ns_32ns_32_9_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 8 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME qr_iteration<4>_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2 MODELNAME qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2 RTLNAME top_qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2}
  {SRCNAME qr_iteration<4>_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4 MODELNAME qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4 RTLNAME top_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4}
  {SRCNAME qrf_alt<false,4,4,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin.1 MODELNAME qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1 RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1}
  {SRCNAME qrf_alt<false,4,4,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin.3 MODELNAME qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3 RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3
    SUBMODULES {
      {MODELNAME top_fcmp_32ns_32ns_1_2_no_dsp_1 RTLNAME top_fcmp_32ns_32ns_1_2_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fsqrt_32ns_32ns_32_8_no_dsp_1 RTLNAME top_fsqrt_32ns_32ns_32_8_no_dsp_1 BINDTYPE op TYPE fsqrt IMPL fabric LATENCY 7 ALLOW_PRAGMA 1}
      {MODELNAME top_sparsemux_7_2_32_1_1 RTLNAME top_sparsemux_7_2_32_1_1 BINDTYPE op TYPE sparsemux IMPL auto}
      {MODELNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelibkb RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelibkb BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelicud RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelicud BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_PipelidEe RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_PipelidEe BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_frp_fifoout RTLNAME top_frp_fifoout BINDTYPE interface TYPE internal_frp_fifoout}
      {MODELNAME top_frp_pipeline_valid RTLNAME top_frp_pipeline_valid BINDTYPE interface TYPE internal_frp_validbits INSTNAME top_frp_pipeline_valid_U}
    }
  }
  {SRCNAME qrf_alt<false,4,4,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin MODELNAME qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin}
  {SRCNAME qrf_alt<false,4,4,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin.2 MODELNAME qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2 RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2}
  {SRCNAME qrf_alt<false,4,4,my_qr_iteration_qrf_traits,x_complex,x_complex<float>> MODELNAME qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s
    SUBMODULES {
      {MODELNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_CONFeOg RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_CONFeOg BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_q_i_fYi RTLNAME top_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_q_i_fYi BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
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
  {SRCNAME qrf<false,4,4,x_complex,x_complex<float>,my_qr_iteration_qrf_traits<4>> MODELNAME qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s RTLNAME top_qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s}
  {SRCNAME copy_matrxStrm<4> MODELNAME copy_matrxStrm_4_s RTLNAME top_copy_matrxStrm_4_s
    SUBMODULES {
      {MODELNAME top_flow_control_loop_pipe RTLNAME top_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME top_flow_control_loop_pipe_U}
    }
  }
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4}
  {SRCNAME matrixMultiplyAddTree MODELNAME matrixMultiplyAddTree RTLNAME top_matrixMultiplyAddTree}
  {SRCNAME matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 MODELNAME matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 RTLNAME top_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6}
  {SRCNAME matrixMultiply MODELNAME matrixMultiply RTLNAME top_matrixMultiply
    SUBMODULES {
      {MODELNAME top_matrixMultiply_C_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiply_C_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME matrixMultiply.1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 MODELNAME matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 RTLNAME top_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
  {SRCNAME matrixMultiply.1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 MODELNAME matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 RTLNAME top_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4}
  {SRCNAME matrixMultiply.1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 MODELNAME matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 RTLNAME top_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6}
  {SRCNAME matrixMultiply.1 MODELNAME matrixMultiply_1 RTLNAME top_matrixMultiply_1
    SUBMODULES {
      {MODELNAME top_matrixMultiply_1_C_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiply_1_C_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME qr_single_iteration<4> MODELNAME qr_single_iteration_4_s RTLNAME top_qr_single_iteration_4_s
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixQStrm1_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixRStrm_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixQStrm2_U}
      {MODELNAME top_fifo_w64_d16_S RTLNAME top_fifo_w64_d16_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixQStrm3_U}
      {MODELNAME top_start_for_copy_matrxStrm_4_U0 RTLNAME top_start_for_copy_matrxStrm_4_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_copy_matrxStrm_4_U0_U}
      {MODELNAME top_start_for_matrixMultiply_U0 RTLNAME top_start_for_matrixMultiply_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_matrixMultiply_U0_U}
      {MODELNAME top_start_for_matrixMultiply_1_U0 RTLNAME top_start_for_matrixMultiply_1_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_matrixMultiply_1_U0_U}
    }
  }
  {SRCNAME qr_iteration<4>_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6 MODELNAME qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6 RTLNAME top_qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6}
  {SRCNAME qr_iteration<4>_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8 MODELNAME qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8 RTLNAME top_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8}
  {SRCNAME qr_iteration<4> MODELNAME qr_iteration_4_s RTLNAME top_qr_iteration_4_s
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S_x RTLNAME top_fifo_w64_d16_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixTinStrm_i_U}
      {MODELNAME top_fifo_w64_d16_S_x RTLNAME top_fifo_w64_d16_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixToutStrm_i_U}
      {MODELNAME top_fifo_w64_d16_S_x RTLNAME top_fifo_w64_d16_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixUinStrm_i_U}
      {MODELNAME top_fifo_w64_d16_S_x RTLNAME top_fifo_w64_d16_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixUoutStrm_i_U}
    }
  }
  {SRCNAME mdl<4>_Pipeline_VITIS_LOOP_87_1 MODELNAME mdl_4_Pipeline_VITIS_LOOP_87_1 RTLNAME top_mdl_4_Pipeline_VITIS_LOOP_87_1}
  {SRCNAME {unrolled_mdl_cost_impl<4, 0, 1, 2, 3>_Pipeline_VITIS_LOOP_11_1} MODELNAME unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1 RTLNAME top_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1}
  {SRCNAME {unrolled_mdl_cost_impl<4, 0, 1, 2, 3>_Pipeline_VITIS_LOOP_21_1} MODELNAME unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1 RTLNAME top_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1}
  {SRCNAME pow_generic<float> MODELNAME pow_generic_float_s RTLNAME top_pow_generic_float_s
    SUBMODULES {
      {MODELNAME top_mul_6ns_41ns_47_1_0 RTLNAME top_mul_6ns_41ns_47_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_mul_6ns_44ns_50_1_0 RTLNAME top_mul_6ns_44ns_50_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_mul_9s_45ns_52_1_0 RTLNAME top_mul_9s_45ns_52_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_mul_10s_36s_36_1_0 RTLNAME top_mul_10s_36s_36_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_mul_23ns_23ns_46_1_0 RTLNAME top_mul_23ns_23ns_46_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_mul_42s_25s_66_1_0 RTLNAME top_mul_42s_25s_66_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_mul_25ns_6ns_31_1_0 RTLNAME top_mul_25ns_6ns_31_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_mul_39ns_4ns_43_1_0 RTLNAME top_mul_39ns_4ns_43_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_sparsemux_7_2_1_1_0 RTLNAME top_sparsemux_7_2_1_1_0 BINDTYPE op TYPE sparsemux IMPL auto}
      {MODELNAME top_mul_18ns_18ns_36_1_0 RTLNAME top_mul_18ns_18ns_36_1_0 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_sparsemux_19_8_32_1_0 RTLNAME top_sparsemux_19_8_32_1_0 BINDTYPE op TYPE sparsemux IMPL auto}
      {MODELNAME top_mac_muladd_13s_12ns_16s_25_4_0 RTLNAME top_mac_muladd_13s_12ns_16s_25_4_0 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_jbC RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_jbC BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log0_lut_table_array_ROM_AkbM RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log0_lut_table_array_ROM_AkbM BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4lbW RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4lbW BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6mb6 RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6mb6 BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_ncg RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_ncg BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_arrocq RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_arrocq BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_arraypcA RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_arraypcA BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {unrolled_mdl_cost_impl<4, 0, 1, 2, 3>_Pipeline_VITIS_LOOP_11_16} MODELNAME unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16 RTLNAME top_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16
    SUBMODULES {
      {MODELNAME top_sparsemux_7_2_32_1_1_x RTLNAME top_sparsemux_7_2_32_1_1_x BINDTYPE op TYPE sparsemux IMPL auto}
    }
  }
  {SRCNAME {unrolled_mdl_cost_impl<4, 0, 1, 2, 3>_Pipeline_VITIS_LOOP_21_17} MODELNAME unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17 RTLNAME top_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17}
  {SRCNAME {unrolled_mdl_cost_impl<4, 0, 1, 2, 3>_Pipeline_VITIS_LOOP_11_18} MODELNAME unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18 RTLNAME top_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18}
  {SRCNAME {unrolled_mdl_cost_impl<4, 0, 1, 2, 3>_Pipeline_VITIS_LOOP_21_19} MODELNAME unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19 RTLNAME top_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19}
  {SRCNAME {unrolled_mdl_cost_impl<4, 0, 1, 2, 3>} MODELNAME unrolled_mdl_cost_impl_4_0_1_2_3_s RTLNAME top_unrolled_mdl_cost_impl_4_0_1_2_3_s
    SUBMODULES {
      {MODELNAME top_fptrunc_64ns_32_2_no_dsp_1 RTLNAME top_fptrunc_64ns_32_2_no_dsp_1 BINDTYPE op TYPE fptrunc IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fpext_32ns_64_2_no_dsp_1 RTLNAME top_fpext_32ns_64_2_no_dsp_1 BINDTYPE op TYPE fpext IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_flog_32ns_32ns_32_9_full_dsp_1 RTLNAME top_flog_32ns_32ns_32_9_full_dsp_1 BINDTYPE op TYPE flog IMPL fulldsp LATENCY 8 ALLOW_PRAGMA 1}
      {MODELNAME top_dadd_64ns_64ns_64_5_full_dsp_1 RTLNAME top_dadd_64ns_64ns_64_5_full_dsp_1 BINDTYPE op TYPE dadd IMPL fulldsp LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME top_dmul_64ns_64ns_64_5_max_dsp_1 RTLNAME top_dmul_64ns_64ns_64_5_max_dsp_1 BINDTYPE op TYPE dmul IMPL maxdsp LATENCY 4 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME mdl<4>_Pipeline_VITIS_LOOP_30_1 MODELNAME mdl_4_Pipeline_VITIS_LOOP_30_1 RTLNAME top_mdl_4_Pipeline_VITIS_LOOP_30_1
    SUBMODULES {
      {MODELNAME top_sparsemux_7_2_32_1_1_x0 RTLNAME top_sparsemux_7_2_32_1_1_x0 BINDTYPE op TYPE sparsemux IMPL auto}
    }
  }
  {SRCNAME mdl<4> MODELNAME mdl_4_s RTLNAME top_mdl_4_s}
  {SRCNAME partition_least_squares<4>_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2 MODELNAME partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2 RTLNAME top_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2}
  {SRCNAME partition_least_squares<4>_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4 MODELNAME partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4 RTLNAME top_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4}
  {SRCNAME partition_least_squares<4>_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6 MODELNAME partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6 RTLNAME top_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6}
  {SRCNAME partition_least_squares<4> MODELNAME partition_least_squares_4_s RTLNAME top_partition_least_squares_4_s
    SUBMODULES {
      {MODELNAME top_partition_least_squares_4_s_matrixEigvecs_re_RAM_AUTO_1R1W RTLNAME top_partition_least_squares_4_s_matrixEigvecs_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_partition_least_squares_4_s_matrixA_re_RAM_AUTO_1R1W RTLNAME top_partition_least_squares_4_s_matrixA_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME diagonal_loading<3> MODELNAME diagonal_loading_3_s RTLNAME top_diagonal_loading_3_s}
  {SRCNAME {qrf_alt<true,3,3,qrfTraits,x_complex,x_complex >_Pipeline_col_copy_r_i} MODELNAME qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i}
  {SRCNAME {qrf_alt<true,3,3,qrfTraits,x_complex,x_complex >_Pipeline_calc_rotations} MODELNAME qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations
    SUBMODULES {
      {MODELNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qqcK RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qqcK BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qrcU RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qrcU BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qsc4 RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_void_qsc4 BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME qrf_alt<true,3,3,qrfTraits,x_complex,x_complex<float>>_Pipeline_update_q MODELNAME qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q}
  {SRCNAME {qrf_alt<true,3,3,qrfTraits,x_complex,x_complex >_Pipeline_col_assign_loop} MODELNAME qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop}
  {SRCNAME {qrf_alt<true, 3, 3, qrfTraits, x_complex<float>, x_complex<float> >} MODELNAME qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s
    SUBMODULES {
      {MODELNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_CONFIG_BATCH_CNTtde RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_CONFIG_BATCH_CNTtde BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_q_i_re_RAM_AUTO_udo RTLNAME top_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_q_i_re_RAM_AUTO_udo BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_fifo_w32_d1_S RTLNAME top_fifo_w32_d1_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_U}
      {MODELNAME top_fifo_w32_d1_S RTLNAME top_fifo_w32_d1_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_1_U}
      {MODELNAME top_fifo_w32_d1_S RTLNAME top_fifo_w32_d1_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_2_U}
      {MODELNAME top_fifo_w64_d1_S RTLNAME top_fifo_w64_d1_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_0_U}
      {MODELNAME top_fifo_w64_d1_S RTLNAME top_fifo_w64_d1_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_1_U}
      {MODELNAME top_fifo_w64_d1_S RTLNAME top_fifo_w64_d1_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_2_U}
      {MODELNAME top_fifo_w64_d1_S RTLNAME top_fifo_w64_d1_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_3_U}
      {MODELNAME top_fifo_w64_d1_S RTLNAME top_fifo_w64_d1_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_4_U}
    }
  }
  {SRCNAME {qrf<true, 3, 3, x_complex<float>, x_complex<float>, qrfTraits>} MODELNAME qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_s RTLNAME top_qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_s}
  {SRCNAME backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2 MODELNAME backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2 RTLNAME top_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2}
  {SRCNAME backSubstituteAlt<3,backSubstituteTraits,x_complex,x_complex<float>>_Pipeline_di MODELNAME backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di RTLNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di}
  {SRCNAME backSubstituteAlt<3,backSubstituteTraits,x_complex,x_complex<float>>_Pipeline_b_ MODELNAME backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s RTLNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s
    SUBMODULES {
      {MODELNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_byd2 RTLNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_byd2 BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_bAem RTLNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_bAem BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME backSubstituteAlt<3,backSubstituteTraits,x_complex<float>,x_complex<float>> MODELNAME backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s RTLNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s
    SUBMODULES {
      {MODELNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_diCeG RTLNAME top_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_diCeG BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4 MODELNAME backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4 RTLNAME top_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4}
  {SRCNAME {backSubstitute<3,x_complex,x_complex,backSubstituteTraits >} MODELNAME backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s RTLNAME top_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s
    SUBMODULES {
      {MODELNAME top_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s_A_re_RAM_AUTO_1R1W RTLNAME top_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s_A_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s_B_re_RAM_AUTO_1R1W RTLNAME top_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s_B_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME matrixMultiply.2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 MODELNAME matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 RTLNAME top_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
  {SRCNAME matrixMultiply.2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 MODELNAME matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 RTLNAME top_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4}
  {SRCNAME matrixMultiplyAlt2 MODELNAME matrixMultiplyAlt2 RTLNAME top_matrixMultiplyAlt2
    SUBMODULES {
      {MODELNAME top_matrixMultiplyAlt2_sum_mult_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiplyAlt2_sum_mult_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME matrixMultiply.2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 MODELNAME matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 RTLNAME top_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6}
  {SRCNAME matrixMultiply.2 MODELNAME matrixMultiply_2 RTLNAME top_matrixMultiply_2
    SUBMODULES {
      {MODELNAME top_matrixMultiply_2_A_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiply_2_A_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {qrInverse<3,x_complex,x_complex,qrInverseTraits<3,x_complex,x_complex >>} MODELNAME qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_s RTLNAME top_qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_s
    SUBMODULES {
      {MODELNAME top_fifo_w64_d16_S_x0 RTLNAME top_fifo_w64_d16_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixQStrm_U}
      {MODELNAME top_fifo_w64_d16_S_x0 RTLNAME top_fifo_w64_d16_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixRStrm_U}
      {MODELNAME top_fifo_w64_d16_S_x0 RTLNAME top_fifo_w64_d16_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixInverseRStrm_U}
      {MODELNAME top_start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0 RTLNAME top_start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U}
      {MODELNAME top_start_for_matrixMultiply_2_U0 RTLNAME top_start_for_matrixMultiply_2_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_matrixMultiply_2_U0_U}
    }
  }
  {SRCNAME matrixMultiply.4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 MODELNAME matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 RTLNAME top_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
  {SRCNAME matrixMultiply.4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 MODELNAME matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 RTLNAME top_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4}
  {SRCNAME matrixMultiplyAddTree.2 MODELNAME matrixMultiplyAddTree_2 RTLNAME top_matrixMultiplyAddTree_2}
  {SRCNAME matrixMultiply.4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 MODELNAME matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 RTLNAME top_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6}
  {SRCNAME matrixMultiply.4 MODELNAME matrixMultiply_4 RTLNAME top_matrixMultiply_4
    SUBMODULES {
      {MODELNAME top_matrixMultiply_4_C_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiply_4_C_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME least_squares<3> MODELNAME least_squares_3_s RTLNAME top_least_squares_3_s
    SUBMODULES {
      {MODELNAME top_fifo_w64_d9_S RTLNAME top_fifo_w64_d9_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixInverseAStrm_U}
      {MODELNAME top_start_for_matrixMultiply_4_U0 RTLNAME top_start_for_matrixMultiply_4_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_matrixMultiply_4_U0_U}
    }
  }
  {SRCNAME qr_iteration<3>_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2 MODELNAME qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2 RTLNAME top_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2}
  {SRCNAME qrf_alt<false,3,3,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin.1 MODELNAME qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1 RTLNAME top_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1}
  {SRCNAME qrf_alt<false,3,3,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin.3 MODELNAME qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3 RTLNAME top_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3}
  {SRCNAME qrf_alt<false,3,3,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin MODELNAME qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin RTLNAME top_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin}
  {SRCNAME qrf_alt<false,3,3,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin.2 MODELNAME qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2 RTLNAME top_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2}
  {SRCNAME qrf_alt<false,3,3,my_qr_iteration_qrf_traits,x_complex,x_complex<float>> MODELNAME qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s RTLNAME top_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s
    SUBMODULES {
      {MODELNAME top_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_q_i_IfE RTLNAME top_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_q_i_IfE BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_fifo_w32_d1_S_x RTLNAME top_fifo_w32_d1_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_U}
      {MODELNAME top_fifo_w32_d1_S_x RTLNAME top_fifo_w32_d1_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_1_U}
      {MODELNAME top_fifo_w32_d1_S_x RTLNAME top_fifo_w32_d1_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME to_rot_2_U}
      {MODELNAME top_fifo_w64_d1_S_x RTLNAME top_fifo_w64_d1_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_0_U}
      {MODELNAME top_fifo_w64_d1_S_x RTLNAME top_fifo_w64_d1_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_1_U}
      {MODELNAME top_fifo_w64_d1_S_x RTLNAME top_fifo_w64_d1_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_2_U}
      {MODELNAME top_fifo_w64_d1_S_x RTLNAME top_fifo_w64_d1_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_3_U}
      {MODELNAME top_fifo_w64_d1_S_x RTLNAME top_fifo_w64_d1_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME rotations_4_U}
    }
  }
  {SRCNAME qrf<false,3,3,x_complex,x_complex<float>,my_qr_iteration_qrf_traits<3>> MODELNAME qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s RTLNAME top_qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s}
  {SRCNAME matrixMultiply.3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 MODELNAME matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 RTLNAME top_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
  {SRCNAME matrixMultiply.3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 MODELNAME matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 RTLNAME top_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4}
  {SRCNAME matrixMultiplyAddTree.1 MODELNAME matrixMultiplyAddTree_1 RTLNAME top_matrixMultiplyAddTree_1}
  {SRCNAME matrixMultiply.3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 MODELNAME matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 RTLNAME top_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6}
  {SRCNAME matrixMultiply.3 MODELNAME matrixMultiply_3 RTLNAME top_matrixMultiply_3
    SUBMODULES {
      {MODELNAME top_matrixMultiply_3_C_re_RAM_AUTO_1R1W RTLNAME top_matrixMultiply_3_C_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME qr_single_iteration<3> MODELNAME qr_single_iteration_3_s RTLNAME top_qr_single_iteration_3_s
    SUBMODULES {
      {MODELNAME top_fifo_w64_d9_S_x RTLNAME top_fifo_w64_d9_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixQStrm_U}
      {MODELNAME top_fifo_w64_d9_S_x RTLNAME top_fifo_w64_d9_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixRStrm_U}
      {MODELNAME top_start_for_matrixMultiply_3_U0 RTLNAME top_start_for_matrixMultiply_3_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_matrixMultiply_3_U0_U}
    }
  }
  {SRCNAME qr_iteration<3>_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4 MODELNAME qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4 RTLNAME top_qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4}
  {SRCNAME qr_iteration<3>_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6 MODELNAME qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6 RTLNAME top_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6}
  {SRCNAME qr_iteration<3> MODELNAME qr_iteration_3_s RTLNAME top_qr_iteration_3_s
    SUBMODULES {
      {MODELNAME top_fifo_w64_d9_S_x0 RTLNAME top_fifo_w64_d9_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixTinStrm_i_U}
      {MODELNAME top_fifo_w64_d9_S_x0 RTLNAME top_fifo_w64_d9_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixToutStrm_i_U}
    }
  }
  {SRCNAME clip_to_zero<3> MODELNAME clip_to_zero_3_s RTLNAME top_clip_to_zero_3_s}
  {SRCNAME retrieve_doas<3>_Pipeline_VITIS_LOOP_18_1 MODELNAME retrieve_doas_3_Pipeline_VITIS_LOOP_18_1 RTLNAME top_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1}
  {SRCNAME atan2_generic<float>_Pipeline_1 MODELNAME atan2_generic_float_Pipeline_1 RTLNAME top_atan2_generic_float_Pipeline_1
    SUBMODULES {
      {MODELNAME top_atan2_generic_float_Pipeline_1_cordic_ctab_table_128_ROM_AUTO_1R RTLNAME top_atan2_generic_float_Pipeline_1_cordic_ctab_table_128_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME atan2_generic<float> MODELNAME atan2_generic_float_s RTLNAME top_atan2_generic_float_s}
  {SRCNAME atan2_cordic<float> MODELNAME atan2_cordic_float_s RTLNAME top_atan2_cordic_float_s}
  {SRCNAME generic_asin<float>_Pipeline_1 MODELNAME generic_asin_float_Pipeline_1 RTLNAME top_generic_asin_float_Pipeline_1}
  {SRCNAME generic_asin<float> MODELNAME generic_asin_float_s RTLNAME top_generic_asin_float_s
    SUBMODULES {
      {MODELNAME top_sparsemux_11_4_55_1_1 RTLNAME top_sparsemux_11_4_55_1_1 BINDTYPE op TYPE sparsemux IMPL auto}
    }
  }
  {SRCNAME retrieve_doas<3>_Pipeline_VITIS_LOOP_31_3 MODELNAME retrieve_doas_3_Pipeline_VITIS_LOOP_31_3 RTLNAME top_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3}
  {SRCNAME retrieve_doas<3> MODELNAME retrieve_doas_3_s RTLNAME top_retrieve_doas_3_s
    SUBMODULES {
      {MODELNAME top_retrieve_doas_3_s_Phasors_re_RAM_AUTO_1R1W RTLNAME top_retrieve_doas_3_s_Phasors_re_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_retrieve_doas_3_s_DoAs_RAM_AUTO_1R1W RTLNAME top_retrieve_doas_3_s_DoAs_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME output_number_sources MODELNAME output_number_sources RTLNAME top_output_number_sources}
  {SRCNAME esprit<4> MODELNAME esprit_4_s RTLNAME top_esprit_4_s
    SUBMODULES {
      {MODELNAME top_fifo_w32_d10_S RTLNAME top_fifo_w32_d10_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME args_Delta_c_U}
      {MODELNAME top_fifo_w32_d10_S RTLNAME top_fifo_w32_d10_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME args_frequency_c_U}
      {MODELNAME top_fifo_w32_d10_S RTLNAME top_fifo_w32_d10_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME args_c_c_U}
      {MODELNAME top_fifo_w32_d3_S RTLNAME top_fifo_w32_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME args_vec_iters_c_U}
      {MODELNAME top_fifo_w32_d8_S RTLNAME top_fifo_w32_d8_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME args_val_iters_c_U}
      {MODELNAME top_fifo_w64_d16_S_x1 RTLNAME top_fifo_w64_d16_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixCovarianceStrm_U}
      {MODELNAME top_fifo_w32_d3_S RTLNAME top_fifo_w32_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME args_num_snapshots_c_U}
      {MODELNAME top_fifo_w64_d4_S RTLNAME top_fifo_w64_d4_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME vectorCovarianceEigvalsStrm_U}
      {MODELNAME top_fifo_w64_d16_S_x1 RTLNAME top_fifo_w64_d16_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixCovarianceEigvecsStrm_U}
      {MODELNAME top_fifo_w32_d2_S_x RTLNAME top_fifo_w32_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME number_sources_c_channel_U}
      {MODELNAME top_fifo_w32_d2_S_x RTLNAME top_fifo_w32_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME number_sources_c1_channel_U}
      {MODELNAME top_fifo_w64_d9_S_x1 RTLNAME top_fifo_w64_d9_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixTempLeastSquaresAStrm_U}
      {MODELNAME top_fifo_w64_d9_S_x1 RTLNAME top_fifo_w64_d9_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixLeastSquaresBStrm_U}
      {MODELNAME top_fifo_w64_d9_S_x1 RTLNAME top_fifo_w64_d9_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixLeastSquaresAStrm_U}
      {MODELNAME top_fifo_w64_d9_S_x1 RTLNAME top_fifo_w64_d9_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixPsiStrm_U}
      {MODELNAME top_fifo_w64_d9_S_x1 RTLNAME top_fifo_w64_d9_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixTempPhiStrm_U}
      {MODELNAME top_fifo_w64_d9_S_x1 RTLNAME top_fifo_w64_d9_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME matrixPhiStrm_U}
      {MODELNAME top_start_for_qr_iteration_4_U0 RTLNAME top_start_for_qr_iteration_4_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_qr_iteration_4_U0_U}
      {MODELNAME top_start_for_qr_iteration_3_U0 RTLNAME top_start_for_qr_iteration_3_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_qr_iteration_3_U0_U}
      {MODELNAME top_start_for_retrieve_doas_3_U0 RTLNAME top_start_for_retrieve_doas_3_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_retrieve_doas_3_U0_U}
      {MODELNAME top_start_for_mdl_4_U0 RTLNAME top_start_for_mdl_4_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_mdl_4_U0_U}
      {MODELNAME top_start_for_diagonal_loading_3_U0 RTLNAME top_start_for_diagonal_loading_3_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_diagonal_loading_3_U0_U}
      {MODELNAME top_start_for_least_squares_3_U0 RTLNAME top_start_for_least_squares_3_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_least_squares_3_U0_U}
      {MODELNAME top_start_for_clip_to_zero_3_U0 RTLNAME top_start_for_clip_to_zero_3_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_clip_to_zero_3_U0_U}
    }
  }
  {SRCNAME package_output<4>_Pipeline_VITIS_LOOP_25_1 MODELNAME package_output_4_Pipeline_VITIS_LOOP_25_1 RTLNAME top_package_output_4_Pipeline_VITIS_LOOP_25_1}
  {SRCNAME package_output<4>_Pipeline_VITIS_LOOP_47_2 MODELNAME package_output_4_Pipeline_VITIS_LOOP_47_2 RTLNAME top_package_output_4_Pipeline_VITIS_LOOP_47_2}
  {SRCNAME package_output<4> MODELNAME package_output_4_s RTLNAME top_package_output_4_s
    SUBMODULES {
      {MODELNAME top_package_output_4_s_packet_last_RAM_AUTO_1R1W RTLNAME top_package_output_4_s_packet_last_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME top MODELNAME top RTLNAME top IS_TOP 1
    SUBMODULES {
      {MODELNAME top_fifo_w32_d5_S RTLNAME top_fifo_w32_d5_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME args_axis_packet_size_c_U}
      {MODELNAME top_fifo_w8_d2_S RTLNAME top_fifo_w8_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME args_invert_channel_load_loc_channel_U}
      {MODELNAME top_fifo_w32_d3_S_x RTLNAME top_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME internal_args_Delta_channel_U}
      {MODELNAME top_fifo_w32_d3_S_x RTLNAME top_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME internal_args_frequency_channel_U}
      {MODELNAME top_fifo_w32_d3_S_x RTLNAME top_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME internal_args_c_channel_U}
      {MODELNAME top_fifo_w32_d3_S_x RTLNAME top_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME internal_args_num_snapshots_channel_U}
      {MODELNAME top_fifo_w32_d3_S_x RTLNAME top_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME internal_args_vec_iters_channel_U}
      {MODELNAME top_fifo_w32_d3_S_x RTLNAME top_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME internal_args_val_iters_channel_U}
      {MODELNAME top_fifo_w64_d4_S_x RTLNAME top_fifo_w64_d4_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME vectorXStrm_U}
      {MODELNAME top_fifo_w32_d3_S_x RTLNAME top_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME vectorDoAsStrm_U}
      {MODELNAME top_fifo_w32_d2_S_x0 RTLNAME top_fifo_w32_d2_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME numberSources_U}
      {MODELNAME top_control_s_axi RTLNAME top_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
