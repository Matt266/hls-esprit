set SynModuleInfo {
  {SRCNAME {mdl<4, default_mdl_traits>_Pipeline_VITIS_LOOP_48_1} MODELNAME mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_48_1 RTLNAME top_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_48_1
    SUBMODULES {
      {MODELNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 RTLNAME top_fcmp_32ns_32ns_1_1_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_flow_control_loop_pipe_sequential_init RTLNAME top_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME top_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME {mdl<4, default_mdl_traits>_Pipeline_VITIS_LOOP_11_1} MODELNAME mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_11_1 RTLNAME top_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_11_1
    SUBMODULES {
      {MODELNAME top_fadd_32ns_32ns_32_2_full_dsp_1 RTLNAME top_fadd_32ns_32ns_32_2_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {mdl<4, default_mdl_traits>_Pipeline_VITIS_LOOP_20_1} MODELNAME mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_20_1 RTLNAME top_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_20_1}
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
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_bkb RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_bkb BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log0_lut_table_array_ROM_Acud RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log0_lut_table_array_ROM_Acud BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4dEe RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4dEe BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6eOg RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6eOg BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_fYi RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_fYi BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_arrg8j RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_arrg8j BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_arrayhbi RTLNAME top_pow_generic_float_s_pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_arrayhbi BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {mdl<4, default_mdl_traits>_Pipeline_VITIS_LOOP_11_11} MODELNAME mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_11_11 RTLNAME top_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_11_11}
  {SRCNAME {mdl<4, default_mdl_traits>_Pipeline_VITIS_LOOP_20_12} MODELNAME mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_20_12 RTLNAME top_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_20_12}
  {SRCNAME {mdl<4, default_mdl_traits>_Pipeline_VITIS_LOOP_11_13} MODELNAME mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_11_13 RTLNAME top_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_11_13}
  {SRCNAME {mdl<4, default_mdl_traits>_Pipeline_VITIS_LOOP_20_14} MODELNAME mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_20_14 RTLNAME top_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_20_14}
  {SRCNAME {mdl<4, default_mdl_traits>_Pipeline_VITIS_LOOP_29_1} MODELNAME mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_29_1 RTLNAME top_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_29_1}
  {SRCNAME {mdl<4, default_mdl_traits>} MODELNAME mdl_4_default_mdl_traits_s RTLNAME top_mdl_4_default_mdl_traits_s
    SUBMODULES {
      {MODELNAME top_fmul_32ns_32ns_32_2_max_dsp_1 RTLNAME top_fmul_32ns_32ns_32_2_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_fdiv_32ns_32ns_32_5_no_dsp_1 RTLNAME top_fdiv_32ns_32ns_32_5_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME top_fptrunc_64ns_32_1_no_dsp_1 RTLNAME top_fptrunc_64ns_32_1_no_dsp_1 BINDTYPE op TYPE fptrunc IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_fpext_32ns_64_1_no_dsp_1 RTLNAME top_fpext_32ns_64_1_no_dsp_1 BINDTYPE op TYPE fpext IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME top_flog_32ns_32ns_32_3_full_dsp_1 RTLNAME top_flog_32ns_32ns_32_3_full_dsp_1 BINDTYPE op TYPE flog IMPL fulldsp LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_dadd_64ns_64ns_64_2_full_dsp_1 RTLNAME top_dadd_64ns_64ns_64_2_full_dsp_1 BINDTYPE op TYPE dadd IMPL fulldsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME top_mdl_4_default_mdl_traits_s_eigvals_RAM_AUTO_1R1W RTLNAME top_mdl_4_default_mdl_traits_s_eigvals_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_mdl_4_default_mdl_traits_s_noise_eigvals_0_RAM_AUTO_1R1W RTLNAME top_mdl_4_default_mdl_traits_s_noise_eigvals_0_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME top_mdl_4_default_mdl_traits_s_mdl_costs_RAM_AUTO_1R1W RTLNAME top_mdl_4_default_mdl_traits_s_mdl_costs_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME Block_entry.split.split.split_proc1 MODELNAME Block_entry_split_split_split_proc1 RTLNAME top_Block_entry_split_split_split_proc1}
  {SRCNAME top MODELNAME top RTLNAME top IS_TOP 1
    SUBMODULES {
      {MODELNAME top_fifo_w32_d2_S RTLNAME top_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME numberSources_U}
      {MODELNAME top_control_s_axi RTLNAME top_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
