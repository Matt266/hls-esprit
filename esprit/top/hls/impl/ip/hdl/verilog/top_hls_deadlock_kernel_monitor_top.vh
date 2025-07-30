
wire kernel_monitor_reset;
wire kernel_monitor_clock;
wire kernel_monitor_report;
assign kernel_monitor_reset = ~ap_rst_n;
assign kernel_monitor_clock = ap_clk;
assign kernel_monitor_report = 1'b0;
wire [8:0] axis_block_sigs;
wire [30:0] inst_idle_sigs;
wire [26:0] inst_block_sigs;
wire kernel_block;

assign axis_block_sigs[0] = ~receive_input_U0.in1_real_TDATA_blk_n;
assign axis_block_sigs[1] = ~receive_input_U0.in1_imag_TDATA_blk_n;
assign axis_block_sigs[2] = ~receive_input_U0.in2_real_TDATA_blk_n;
assign axis_block_sigs[3] = ~receive_input_U0.in2_imag_TDATA_blk_n;
assign axis_block_sigs[4] = ~receive_input_U0.in3_real_TDATA_blk_n;
assign axis_block_sigs[5] = ~receive_input_U0.in3_imag_TDATA_blk_n;
assign axis_block_sigs[6] = ~receive_input_U0.in4_real_TDATA_blk_n;
assign axis_block_sigs[7] = ~receive_input_U0.in4_imag_TDATA_blk_n;
assign axis_block_sigs[8] = ~package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_52_2_fu_130.outStrm_TDATA_blk_n;

assign inst_idle_sigs[0] = entry_proc20_U0.ap_idle;
assign inst_block_sigs[0] = (entry_proc20_U0.ap_done & ~entry_proc20_U0.ap_continue) | ~entry_proc20_U0.args_axis_packet_size_c_blk_n;
assign inst_idle_sigs[1] = Block_entry_split_proc_U0.ap_idle;
assign inst_block_sigs[1] = (Block_entry_split_proc_U0.ap_done & ~Block_entry_split_proc_U0.ap_continue);
assign inst_idle_sigs[2] = receive_input_U0.ap_idle;
assign inst_block_sigs[2] = (receive_input_U0.ap_done & ~receive_input_U0.ap_continue) | ~receive_input_U0.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396.vectorXStrm_blk_n;
assign inst_idle_sigs[3] = esprit_4_U0.ap_idle;
assign inst_block_sigs[3] = (esprit_4_U0.ap_done & ~esprit_4_U0.ap_continue) | ~esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364.vectorXStrm_blk_n | ~esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_37_3_fu_243.vectorDoAsStrm_blk_n;
assign inst_idle_sigs[4] = package_output_4_U0.ap_idle;
assign inst_block_sigs[4] = (package_output_4_U0.ap_done & ~package_output_4_U0.ap_continue) | ~package_output_4_U0.args_axis_packet_size_blk_n | ~package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122.vectorDoAsStrm_blk_n;
assign inst_idle_sigs[5] = esprit_4_U0.entry_proc_U0.ap_idle;
assign inst_block_sigs[5] = (esprit_4_U0.entry_proc_U0.ap_done & ~esprit_4_U0.entry_proc_U0.ap_continue);
assign inst_idle_sigs[6] = esprit_4_U0.welford_covariance_4_U0.ap_idle;
assign inst_block_sigs[6] = (esprit_4_U0.welford_covariance_4_U0.ap_done & ~esprit_4_U0.welford_covariance_4_U0.ap_continue);
assign inst_idle_sigs[7] = esprit_4_U0.qr_iteration_4_U0.ap_idle;
assign inst_block_sigs[7] = (esprit_4_U0.qr_iteration_4_U0.ap_done & ~esprit_4_U0.qr_iteration_4_U0.ap_continue);
assign inst_idle_sigs[8] = esprit_4_U0.mdl_4_U0.ap_idle;
assign inst_block_sigs[8] = (esprit_4_U0.mdl_4_U0.ap_done & ~esprit_4_U0.mdl_4_U0.ap_continue);
assign inst_idle_sigs[9] = esprit_4_U0.partition_least_squares_4_U0.ap_idle;
assign inst_block_sigs[9] = (esprit_4_U0.partition_least_squares_4_U0.ap_done & ~esprit_4_U0.partition_least_squares_4_U0.ap_continue);
assign inst_idle_sigs[10] = esprit_4_U0.diagonal_loading_3_U0.ap_idle;
assign inst_block_sigs[10] = (esprit_4_U0.diagonal_loading_3_U0.ap_done & ~esprit_4_U0.diagonal_loading_3_U0.ap_continue);
assign inst_idle_sigs[11] = esprit_4_U0.least_squares_3_U0.ap_idle;
assign inst_block_sigs[11] = (esprit_4_U0.least_squares_3_U0.ap_done & ~esprit_4_U0.least_squares_3_U0.ap_continue);
assign inst_idle_sigs[12] = esprit_4_U0.qr_iteration_3_U0.ap_idle;
assign inst_block_sigs[12] = (esprit_4_U0.qr_iteration_3_U0.ap_done & ~esprit_4_U0.qr_iteration_3_U0.ap_continue);
assign inst_idle_sigs[13] = esprit_4_U0.clip_to_zero_3_U0.ap_idle;
assign inst_block_sigs[13] = (esprit_4_U0.clip_to_zero_3_U0.ap_done & ~esprit_4_U0.clip_to_zero_3_U0.ap_continue);
assign inst_idle_sigs[14] = esprit_4_U0.retrieve_doas_3_U0.ap_idle;
assign inst_block_sigs[14] = (esprit_4_U0.retrieve_doas_3_U0.ap_done & ~esprit_4_U0.retrieve_doas_3_U0.ap_continue);
assign inst_idle_sigs[15] = esprit_4_U0.output_number_sources_U0.ap_idle;
assign inst_block_sigs[15] = (esprit_4_U0.output_number_sources_U0.ap_done & ~esprit_4_U0.output_number_sources_U0.ap_continue);
assign inst_idle_sigs[16] = esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.ap_idle;
assign inst_block_sigs[16] = (esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.ap_done & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.ap_continue);
assign inst_idle_sigs[17] = esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.ap_idle;
assign inst_block_sigs[17] = (esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.ap_done & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.ap_continue);
assign inst_idle_sigs[18] = esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_idle;
assign inst_block_sigs[18] = (esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_done & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_continue);
assign inst_idle_sigs[19] = esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_idle;
assign inst_block_sigs[19] = (esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_done & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_continue);
assign inst_idle_sigs[20] = esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.ap_idle;
assign inst_block_sigs[20] = (esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.ap_done & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.ap_continue);
assign inst_idle_sigs[21] = esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.ap_idle;
assign inst_block_sigs[21] = (esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.ap_done & ~esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.ap_continue);
assign inst_idle_sigs[22] = esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.ap_idle;
assign inst_block_sigs[22] = (esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.ap_done & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.ap_continue);
assign inst_idle_sigs[23] = esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.ap_idle;
assign inst_block_sigs[23] = (esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.ap_done & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.ap_continue);
assign inst_idle_sigs[24] = esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.ap_idle;
assign inst_block_sigs[24] = (esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.ap_done & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.ap_continue);
assign inst_idle_sigs[25] = esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.ap_idle;
assign inst_block_sigs[25] = (esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.ap_done & ~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.ap_continue);
assign inst_idle_sigs[26] = esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.ap_idle;
assign inst_block_sigs[26] = (esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.ap_done & ~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.ap_continue);

assign inst_idle_sigs[27] = 1'b0;
assign inst_idle_sigs[28] = receive_input_U0.ap_idle;
assign inst_idle_sigs[29] = package_output_4_U0.ap_idle;
assign inst_idle_sigs[30] = package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_52_2_fu_130.ap_idle;

top_hls_deadlock_idx0_monitor top_hls_deadlock_idx0_monitor_U (
    .clock(kernel_monitor_clock),
    .reset(kernel_monitor_reset),
    .axis_block_sigs(axis_block_sigs),
    .inst_idle_sigs(inst_idle_sigs),
    .inst_block_sigs(inst_block_sigs),
    .block(kernel_block)
);


always @ (kernel_block or kernel_monitor_reset) begin
    if (kernel_block == 1'b1 && kernel_monitor_reset == 1'b0) begin
        find_kernel_block = 1'b1;
    end
    else begin
        find_kernel_block = 1'b0;
    end
end
