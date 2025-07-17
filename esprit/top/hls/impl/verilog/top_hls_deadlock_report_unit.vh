   
    parameter PROC_NUM = 27;
    parameter ST_IDLE = 3'b000;
    parameter ST_FILTER_FAKE = 3'b001;
    parameter ST_DL_DETECTED = 3'b010;
    parameter ST_DL_REPORT = 3'b100;
   

    reg [2:0] CS_fsm;
    reg [2:0] NS_fsm;
    reg [PROC_NUM - 1:0] dl_detect_reg;
    reg [PROC_NUM - 1:0] dl_done_reg;
    reg [PROC_NUM - 1:0] origin_reg;
    reg [PROC_NUM - 1:0] dl_in_vec_reg;
    reg [31:0] dl_keep_cnt;
    reg stop_report_path;
    reg [PROC_NUM - 1:0] reported_proc;
    integer i;
    integer fp;

    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            reported_proc <= 'b0;
        end
        else if (CS_fsm == ST_DL_REPORT) begin
            reported_proc <= reported_proc | dl_in_vec;
        end
        else if (CS_fsm == ST_DL_DETECTED) begin
            reported_proc <= 'b0;
        end
    end

    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            stop_report_path <= 1'b0;
        end
        else if (CS_fsm == ST_DL_REPORT && (|(dl_in_vec & reported_proc))) begin
            stop_report_path <= 1'b1;
        end
        else if (CS_fsm == ST_IDLE) begin
            stop_report_path <= 1'b0;
        end
    end

    // FSM State machine
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            CS_fsm <= ST_IDLE;
        end
        else begin
            CS_fsm <= NS_fsm;
        end
    end

    always @ (CS_fsm or dl_in_vec or dl_detect_reg or dl_done_reg or dl_in_vec or origin_reg or dl_keep_cnt) begin
        case (CS_fsm)
            ST_IDLE : begin
                if (|dl_in_vec) begin
                    NS_fsm = ST_FILTER_FAKE;
                end
                else begin
                    NS_fsm = ST_IDLE;
                end
            end
            ST_FILTER_FAKE: begin
                if (dl_keep_cnt >= 32'd1000) begin
                    NS_fsm = ST_DL_DETECTED;
                end
                else if (dl_detect_reg != (dl_detect_reg & dl_in_vec)) begin
                    NS_fsm = ST_IDLE;
                end
                else begin
                    NS_fsm = ST_FILTER_FAKE;
                end
            end
            ST_DL_DETECTED: begin
                // has unreported deadlock cycle
                if ((dl_detect_reg != dl_done_reg) && stop_report_path == 1'b0) begin
                    NS_fsm = ST_DL_REPORT;
                end
                else begin
                    NS_fsm = ST_DL_DETECTED;
                end
            end
            ST_DL_REPORT: begin
                if (|(dl_in_vec & origin_reg)) begin
                    NS_fsm = ST_DL_DETECTED;
                end
                // avoid report deadlock ring.
                else if (|(dl_in_vec & reported_proc)) begin
                    NS_fsm = ST_DL_DETECTED;
                end
                else begin
                    NS_fsm = ST_DL_REPORT;
                end
            end
            default: NS_fsm = ST_IDLE;
        endcase
    end

    // dl_detect_reg record the procs that first detect deadlock
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            dl_detect_reg <= 'b0;
        end
        else begin
            if (CS_fsm == ST_IDLE) begin
                dl_detect_reg <= dl_in_vec;
            end
        end
    end

    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            dl_keep_cnt <= 32'h0;
        end
        else begin
            if (CS_fsm == ST_FILTER_FAKE && (dl_detect_reg == (dl_detect_reg & dl_in_vec))) begin
                dl_keep_cnt <= dl_keep_cnt + 32'h1;
            end
            else if (CS_fsm == ST_FILTER_FAKE && (dl_detect_reg != (dl_detect_reg & dl_in_vec))) begin
                dl_keep_cnt <= 32'h0;
            end
        end
    end

    // dl_detect_out keeps in high after deadlock detected
    assign dl_detect_out = (|dl_detect_reg) && (CS_fsm == ST_DL_DETECTED || CS_fsm == ST_DL_REPORT);

    // dl_done_reg record the cycles has been reported
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            dl_done_reg <= 'b0;
        end
        else begin
            if ((CS_fsm == ST_DL_REPORT) && (|(dl_in_vec & dl_detect_reg) == 'b1)) begin
                dl_done_reg <= dl_done_reg | dl_in_vec;
            end
        end
    end

    // clear token once a cycle is done
    assign token_clear = (CS_fsm == ST_DL_REPORT) ? ((|(dl_in_vec & origin_reg)) ? 'b1 : 'b0) : 'b0;

    // origin_reg record the current cycle start id
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            origin_reg <= 'b0;
        end
        else begin
            if (CS_fsm == ST_DL_DETECTED) begin
                origin_reg <= origin;
            end
        end
    end
   
    // origin will be valid for only one cycle
    wire [PROC_NUM*PROC_NUM - 1:0] origin_tmp;
    assign origin_tmp[PROC_NUM - 1:0] = (dl_detect_reg[0] & ~dl_done_reg[0]) ? 'b1 : 'b0;
    genvar j;
    generate
    for(j = 1;j < PROC_NUM;j = j + 1) begin: F1
        assign origin_tmp[j*PROC_NUM +: PROC_NUM] = (dl_detect_reg[j] & ~dl_done_reg[j]) ? ('b1 << j) : origin_tmp[(j - 1)*PROC_NUM +: PROC_NUM];
    end
    endgenerate
    always @ (CS_fsm or origin_tmp) begin
        if (CS_fsm == ST_DL_DETECTED) begin
            origin = origin_tmp[(PROC_NUM - 1)*PROC_NUM +: PROC_NUM];
        end
        else begin
            origin = 'b0;
        end
    end

    
    // dl_in_vec_reg record the current cycle dl_in_vec
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            dl_in_vec_reg <= 'b0;
        end
        else begin
            if (CS_fsm == ST_DL_DETECTED) begin
                dl_in_vec_reg <= origin;
            end
            else if (CS_fsm == ST_DL_REPORT) begin
                dl_in_vec_reg <= dl_in_vec;
            end
        end
    end
    
    // find_df_deadlock to report the deadlock
    always @ (negedge dl_reset or posedge dl_clock) begin
        if (~dl_reset) begin
            find_df_deadlock <= 1'b0;
        end
        else begin
            if (CS_fsm == ST_DL_DETECTED && ((dl_detect_reg == dl_done_reg) || (stop_report_path == 1'b1))) begin
                find_df_deadlock <= 1'b1;
            end
            else if (CS_fsm == ST_IDLE) begin
                find_df_deadlock <= 1'b0;
            end
        end
    end
    
    // get the first valid proc index in dl vector
    function integer proc_index(input [PROC_NUM - 1:0] dl_vec);
        begin
            proc_index = 0;
            for (i = 0; i < PROC_NUM; i = i + 1) begin
                if (dl_vec[i]) begin
                    proc_index = i;
                end
            end
        end
    endfunction

    // get the proc path based on dl vector
    function [1416:0] proc_path(input [PROC_NUM - 1:0] dl_vec);
        integer index;
        begin
            index = proc_index(dl_vec);
            case (index)
                0 : begin
                    proc_path = "top_top.entry_proc20_U0";
                end
                1 : begin
                    proc_path = "top_top.Block_entry_split_proc_U0";
                end
                2 : begin
                    proc_path = "top_top.receive_input_U0";
                end
                3 : begin
                    proc_path = "top_top.esprit_4_U0";
                end
                4 : begin
                    proc_path = "top_top.esprit_4_U0.entry_proc_U0";
                end
                5 : begin
                    proc_path = "top_top.esprit_4_U0.welford_covariance_4_U0";
                end
                6 : begin
                    proc_path = "top_top.esprit_4_U0.qr_iteration_4_U0";
                end
                7 : begin
                    proc_path = "top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0";
                end
                8 : begin
                    proc_path = "top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0";
                end
                9 : begin
                    proc_path = "top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0";
                end
                10 : begin
                    proc_path = "top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0";
                end
                11 : begin
                    proc_path = "top_top.esprit_4_U0.mdl_4_U0";
                end
                12 : begin
                    proc_path = "top_top.esprit_4_U0.partition_least_squares_4_U0";
                end
                13 : begin
                    proc_path = "top_top.esprit_4_U0.diagonal_loading_3_U0";
                end
                14 : begin
                    proc_path = "top_top.esprit_4_U0.least_squares_3_U0";
                end
                15 : begin
                    proc_path = "top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0";
                end
                16 : begin
                    proc_path = "top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0";
                end
                17 : begin
                    proc_path = "top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0";
                end
                18 : begin
                    proc_path = "top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0";
                end
                19 : begin
                    proc_path = "top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0";
                end
                20 : begin
                    proc_path = "top_top.esprit_4_U0.qr_iteration_3_U0";
                end
                21 : begin
                    proc_path = "top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0";
                end
                22 : begin
                    proc_path = "top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0";
                end
                23 : begin
                    proc_path = "top_top.esprit_4_U0.clip_to_zero_3_U0";
                end
                24 : begin
                    proc_path = "top_top.esprit_4_U0.retrieve_doas_3_U0";
                end
                25 : begin
                    proc_path = "top_top.esprit_4_U0.output_number_sources_U0";
                end
                26 : begin
                    proc_path = "top_top.package_output_4_U0";
                end
                default : begin
                    proc_path = "unknown";
                end
            endcase
        end
    endfunction

    // print the headlines of deadlock detection
    task print_dl_head;
        begin
            $display("\n//////////////////////////////////////////////////////////////////////////////");
            $display("// ERROR!!! DEADLOCK DETECTED at %0t ns! SIMULATION WILL BE STOPPED! //", $time);
            $display("//////////////////////////////////////////////////////////////////////////////");
            fp = $fopen("deadlock_db.dat", "w");
        end
    endtask

    // print the start of a cycle
    task print_cycle_start(input reg [1416:0] proc_path, input integer cycle_id);
        begin
            $display("/////////////////////////");
            $display("// Dependence cycle %0d:", cycle_id);
            $display("// (1): Process: %0s", proc_path);
            $fdisplay(fp, "Dependence_Cycle_ID %0d", cycle_id);
            $fdisplay(fp, "Dependence_Process_ID 1");
            $fdisplay(fp, "Dependence_Process_path %0s", proc_path);
        end
    endtask

    // print the end of deadlock detection
    task print_dl_end(input integer num, input integer record_time);
        begin
            $display("////////////////////////////////////////////////////////////////////////");
            $display("// Totally %0d cycles detected!", num);
            $display("////////////////////////////////////////////////////////////////////////");
            $display("// ERROR!!! DEADLOCK DETECTED at %0t ns! SIMULATION WILL BE STOPPED! //", record_time);
            $display("//////////////////////////////////////////////////////////////////////////////");
            $fdisplay(fp, "Dependence_Cycle_Number %0d", num);
            $fclose(fp);
        end
    endtask

    // print one proc component in the cycle
    task print_cycle_proc_comp(input reg [1416:0] proc_path, input integer cycle_comp_id);
        begin
            $display("// (%0d): Process: %0s", cycle_comp_id, proc_path);
            $fdisplay(fp, "Dependence_Process_ID %0d", cycle_comp_id);
            $fdisplay(fp, "Dependence_Process_path %0s", proc_path);
        end
    endtask

    // print one channel component in the cycle
    task print_cycle_chan_comp(input [PROC_NUM - 1:0] dl_vec1, input [PROC_NUM - 1:0] dl_vec2);
        reg [1512:0] chan_path;
        integer index1;
        integer index2;
        begin
            index1 = proc_index(dl_vec1);
            index2 = proc_index(dl_vec2);
            case (index1)
                0 : begin // for proc 'top_top.entry_proc20_U0'
                    case(index2)
                    26: begin //  for dep proc 'top_top.package_output_4_U0'
// for dep channel 'top_top.args_axis_packet_size_c_U' info is :
// blk sig is {~top_top_inst.entry_proc20_U0.args_axis_packet_size_c_blk_n data_FIFO}
                        if ((~entry_proc20_U0.args_axis_packet_size_c_blk_n)) begin
                            if (~args_axis_packet_size_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.args_axis_packet_size_c_U' written by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.args_axis_packet_size_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~args_axis_packet_size_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.args_axis_packet_size_c_U' read by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.args_axis_packet_size_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    1: begin //  for dep proc 'top_top.Block_entry_split_proc_U0'
// for dep channel '' info is :
// blk sig is {{top_top_inst.ap_sync_entry_proc20_U0_ap_ready & top_top_inst.entry_proc20_U0.ap_idle & ~top_top_inst.ap_sync_Block_entry_split_proc_U0_ap_ready} input_sync}
                        if ((ap_sync_entry_proc20_U0_ap_ready & entry_proc20_U0.ap_idle & ~ap_sync_Block_entry_split_proc_U0_ap_ready)) begin
                            $display("//      Blocked by input sync logic with process : 'top_top.Block_entry_split_proc_U0'");
                        end
                    end
                    endcase
                end
                1 : begin // for proc 'top_top.Block_entry_split_proc_U0'
                    case(index2)
                    0: begin //  for dep proc 'top_top.entry_proc20_U0'
// for dep channel '' info is :
// blk sig is {{top_top_inst.ap_sync_Block_entry_split_proc_U0_ap_ready & top_top_inst.Block_entry_split_proc_U0.ap_idle & ~top_top_inst.ap_sync_entry_proc20_U0_ap_ready} input_sync}
                        if ((ap_sync_Block_entry_split_proc_U0_ap_ready & Block_entry_split_proc_U0.ap_idle & ~ap_sync_entry_proc20_U0_ap_ready)) begin
                            $display("//      Blocked by input sync logic with process : 'top_top.entry_proc20_U0'");
                        end
                    end
                    endcase
                end
                2 : begin // for proc 'top_top.receive_input_U0'
                    case(index2)
                    1: begin //  for dep proc 'top_top.Block_entry_split_proc_U0'
// for dep channel 'top_top.args_invert_channel_load_loc_channel_U' info is :
// blk sig is {{~top_top_inst.args_invert_channel_load_loc_channel_U.if_empty_n & top_top_inst.receive_input_U0.ap_idle & ~top_top_inst.args_invert_channel_load_loc_channel_U.if_write} TLF_FIFO}
                        if ((~args_invert_channel_load_loc_channel_U.if_empty_n & receive_input_U0.ap_idle & ~args_invert_channel_load_loc_channel_U.if_write)) begin
                            if (~args_invert_channel_load_loc_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.args_invert_channel_load_loc_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.args_invert_channel_load_loc_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~args_invert_channel_load_loc_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.args_invert_channel_load_loc_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.args_invert_channel_load_loc_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_num_snapshots_1_loc_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_num_snapshots_1_loc_channel_U.if_empty_n & top_top_inst.receive_input_U0.ap_idle & ~top_top_inst.internal_args_num_snapshots_1_loc_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_num_snapshots_1_loc_channel_U.if_empty_n & receive_input_U0.ap_idle & ~internal_args_num_snapshots_1_loc_channel_U.if_write)) begin
                            if (~internal_args_num_snapshots_1_loc_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_num_snapshots_1_loc_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_num_snapshots_1_loc_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_num_snapshots_1_loc_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_num_snapshots_1_loc_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_num_snapshots_1_loc_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    3: begin //  for dep proc 'top_top.esprit_4_U0'
// for dep channel 'top_top.vectorXStrm_U' info is :
// blk sig is {~top_top_inst.receive_input_U0.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396.vectorXStrm_blk_n data_FIFO}
                        if ((~receive_input_U0.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396.vectorXStrm_blk_n)) begin
                            if (~vectorXStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.vectorXStrm_U' written by process 'top_top.esprit_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorXStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~vectorXStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.vectorXStrm_U' read by process 'top_top.esprit_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorXStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    5: begin //  for dep proc 'top_top.esprit_4_U0.welford_covariance_4_U0'
// for dep channel 'top_top.vectorXStrm_U' info is :
// blk sig is {~top_top_inst.receive_input_U0.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396.vectorXStrm_blk_n data_FIFO}
                        if ((~receive_input_U0.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396.vectorXStrm_blk_n)) begin
                            if (~vectorXStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.vectorXStrm_U' written by process 'top_top.esprit_4_U0.welford_covariance_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorXStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~vectorXStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.vectorXStrm_U' read by process 'top_top.esprit_4_U0.welford_covariance_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorXStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                3 : begin // for proc 'top_top.esprit_4_U0'
                    case(index2)
                    1: begin //  for dep proc 'top_top.Block_entry_split_proc_U0'
// for dep channel 'top_top.internal_args_Delta_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_Delta_channel_U.if_empty_n & top_top_inst.esprit_4_U0.ap_idle & ~top_top_inst.internal_args_Delta_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_Delta_channel_U.if_empty_n & esprit_4_U0.ap_idle & ~internal_args_Delta_channel_U.if_write)) begin
                            if (~internal_args_Delta_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_Delta_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_Delta_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_Delta_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_Delta_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_Delta_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_frequency_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_frequency_channel_U.if_empty_n & top_top_inst.esprit_4_U0.ap_idle & ~top_top_inst.internal_args_frequency_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_frequency_channel_U.if_empty_n & esprit_4_U0.ap_idle & ~internal_args_frequency_channel_U.if_write)) begin
                            if (~internal_args_frequency_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_frequency_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_frequency_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_frequency_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_frequency_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_frequency_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_c_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_c_channel_U.if_empty_n & top_top_inst.esprit_4_U0.ap_idle & ~top_top_inst.internal_args_c_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_c_channel_U.if_empty_n & esprit_4_U0.ap_idle & ~internal_args_c_channel_U.if_write)) begin
                            if (~internal_args_c_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_c_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_c_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_c_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_c_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_c_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_num_snapshots_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_num_snapshots_channel_U.if_empty_n & top_top_inst.esprit_4_U0.ap_idle & ~top_top_inst.internal_args_num_snapshots_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_num_snapshots_channel_U.if_empty_n & esprit_4_U0.ap_idle & ~internal_args_num_snapshots_channel_U.if_write)) begin
                            if (~internal_args_num_snapshots_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_num_snapshots_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_num_snapshots_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_num_snapshots_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_num_snapshots_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_num_snapshots_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_vec_iters_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_vec_iters_channel_U.if_empty_n & top_top_inst.esprit_4_U0.ap_idle & ~top_top_inst.internal_args_vec_iters_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_vec_iters_channel_U.if_empty_n & esprit_4_U0.ap_idle & ~internal_args_vec_iters_channel_U.if_write)) begin
                            if (~internal_args_vec_iters_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_vec_iters_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_vec_iters_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_vec_iters_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_vec_iters_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_vec_iters_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_val_iters_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_val_iters_channel_U.if_empty_n & top_top_inst.esprit_4_U0.ap_idle & ~top_top_inst.internal_args_val_iters_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_val_iters_channel_U.if_empty_n & esprit_4_U0.ap_idle & ~internal_args_val_iters_channel_U.if_write)) begin
                            if (~internal_args_val_iters_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_val_iters_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_val_iters_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_val_iters_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_val_iters_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_val_iters_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    2: begin //  for dep proc 'top_top.receive_input_U0'
// for dep channel 'top_top.vectorXStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364.vectorXStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364.vectorXStrm_blk_n)) begin
                            if (~vectorXStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.vectorXStrm_U' written by process 'top_top.receive_input_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorXStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~vectorXStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.vectorXStrm_U' read by process 'top_top.receive_input_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorXStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    26: begin //  for dep proc 'top_top.package_output_4_U0'
// for dep channel 'top_top.vectorDoAsStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229.vectorDoAsStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229.vectorDoAsStrm_blk_n)) begin
                            if (~vectorDoAsStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.vectorDoAsStrm_U' written by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorDoAsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~vectorDoAsStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.vectorDoAsStrm_U' read by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorDoAsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.numberSources_U' info is :
// blk sig is {{~top_top_inst.numberSources_U.if_full_n & top_top_inst.esprit_4_U0.ap_done & ap_done_reg_1 & ~top_top_inst.numberSources_U.if_read} TLF_FIFO}
                        if ((~numberSources_U.if_full_n & esprit_4_U0.ap_done & ap_done_reg_1 & ~numberSources_U.if_read)) begin
                            if (~numberSources_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.numberSources_U' written by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.numberSources_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~numberSources_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.numberSources_U' read by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.numberSources_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                4 : begin // for proc 'top_top.esprit_4_U0.entry_proc_U0'
                    case(index2)
                    1: begin //  for dep proc 'top_top.Block_entry_split_proc_U0'
// for dep channel 'top_top.internal_args_Delta_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_Delta_channel_U.if_empty_n & top_top_inst.esprit_4_U0.entry_proc_U0.ap_idle & ~top_top_inst.internal_args_Delta_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_Delta_channel_U.if_empty_n & esprit_4_U0.entry_proc_U0.ap_idle & ~internal_args_Delta_channel_U.if_write)) begin
                            if (~internal_args_Delta_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_Delta_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_Delta_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_Delta_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_Delta_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_Delta_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_frequency_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_frequency_channel_U.if_empty_n & top_top_inst.esprit_4_U0.entry_proc_U0.ap_idle & ~top_top_inst.internal_args_frequency_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_frequency_channel_U.if_empty_n & esprit_4_U0.entry_proc_U0.ap_idle & ~internal_args_frequency_channel_U.if_write)) begin
                            if (~internal_args_frequency_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_frequency_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_frequency_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_frequency_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_frequency_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_frequency_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_c_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_c_channel_U.if_empty_n & top_top_inst.esprit_4_U0.entry_proc_U0.ap_idle & ~top_top_inst.internal_args_c_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_c_channel_U.if_empty_n & esprit_4_U0.entry_proc_U0.ap_idle & ~internal_args_c_channel_U.if_write)) begin
                            if (~internal_args_c_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_c_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_c_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_c_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_c_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_c_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_vec_iters_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_vec_iters_channel_U.if_empty_n & top_top_inst.esprit_4_U0.entry_proc_U0.ap_idle & ~top_top_inst.internal_args_vec_iters_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_vec_iters_channel_U.if_empty_n & esprit_4_U0.entry_proc_U0.ap_idle & ~internal_args_vec_iters_channel_U.if_write)) begin
                            if (~internal_args_vec_iters_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_vec_iters_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_vec_iters_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_vec_iters_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_vec_iters_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_vec_iters_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.internal_args_val_iters_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_val_iters_channel_U.if_empty_n & top_top_inst.esprit_4_U0.entry_proc_U0.ap_idle & ~top_top_inst.internal_args_val_iters_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_val_iters_channel_U.if_empty_n & esprit_4_U0.entry_proc_U0.ap_idle & ~internal_args_val_iters_channel_U.if_write)) begin
                            if (~internal_args_val_iters_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_val_iters_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_val_iters_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_val_iters_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_val_iters_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_val_iters_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    24: begin //  for dep proc 'top_top.esprit_4_U0.retrieve_doas_3_U0'
// for dep channel 'top_top.esprit_4_U0.args_Delta_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.entry_proc_U0.args_Delta_c_blk_n data_FIFO}
                        if ((~esprit_4_U0.entry_proc_U0.args_Delta_c_blk_n)) begin
                            if (~esprit_4_U0.args_Delta_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_Delta_c_U' written by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_Delta_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_Delta_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_Delta_c_U' read by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_Delta_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.args_frequency_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.entry_proc_U0.args_frequency_c_blk_n data_FIFO}
                        if ((~esprit_4_U0.entry_proc_U0.args_frequency_c_blk_n)) begin
                            if (~esprit_4_U0.args_frequency_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_frequency_c_U' written by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_frequency_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_frequency_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_frequency_c_U' read by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_frequency_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.args_c_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.entry_proc_U0.args_c_c_blk_n data_FIFO}
                        if ((~esprit_4_U0.entry_proc_U0.args_c_c_blk_n)) begin
                            if (~esprit_4_U0.args_c_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_c_c_U' written by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_c_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_c_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_c_c_U' read by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_c_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_retrieve_doas_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_retrieve_doas_3_U0_U.if_full_n & top_top_inst.esprit_4_U0.entry_proc_U0.ap_start & ~top_top_inst.esprit_4_U0.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~top_top_inst.esprit_4_U0.start_for_retrieve_doas_3_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.start_for_retrieve_doas_3_U0_U.if_full_n & esprit_4_U0.entry_proc_U0.ap_start & ~esprit_4_U0.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~esprit_4_U0.start_for_retrieve_doas_3_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.start_for_retrieve_doas_3_U0_U' read by process 'top_top.esprit_4_U0.retrieve_doas_3_U0',");
                        end
                    end
                    6: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0'
// for dep channel 'top_top.esprit_4_U0.args_vec_iters_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.entry_proc_U0.args_vec_iters_c_blk_n data_FIFO}
                        if ((~esprit_4_U0.entry_proc_U0.args_vec_iters_c_blk_n)) begin
                            if (~esprit_4_U0.args_vec_iters_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_vec_iters_c_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_vec_iters_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_vec_iters_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_vec_iters_c_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_vec_iters_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_qr_iteration_4_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_qr_iteration_4_U0_U.if_full_n & top_top_inst.esprit_4_U0.entry_proc_U0.ap_start & ~top_top_inst.esprit_4_U0.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~top_top_inst.esprit_4_U0.start_for_qr_iteration_4_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.start_for_qr_iteration_4_U0_U.if_full_n & esprit_4_U0.entry_proc_U0.ap_start & ~esprit_4_U0.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~esprit_4_U0.start_for_qr_iteration_4_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.start_for_qr_iteration_4_U0_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0',");
                        end
                    end
                    20: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_3_U0'
// for dep channel 'top_top.esprit_4_U0.args_val_iters_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.entry_proc_U0.args_val_iters_c_blk_n data_FIFO}
                        if ((~esprit_4_U0.entry_proc_U0.args_val_iters_c_blk_n)) begin
                            if (~esprit_4_U0.args_val_iters_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_val_iters_c_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_val_iters_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_val_iters_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_val_iters_c_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_val_iters_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_qr_iteration_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_qr_iteration_3_U0_U.if_full_n & top_top_inst.esprit_4_U0.entry_proc_U0.ap_start & ~top_top_inst.esprit_4_U0.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~top_top_inst.esprit_4_U0.start_for_qr_iteration_3_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.start_for_qr_iteration_3_U0_U.if_full_n & esprit_4_U0.entry_proc_U0.ap_start & ~esprit_4_U0.entry_proc_U0.real_start & (trans_in_cnt_0 == trans_out_cnt_0) & ~esprit_4_U0.start_for_qr_iteration_3_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.start_for_qr_iteration_3_U0_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0',");
                        end
                    end
                    5: begin //  for dep proc 'top_top.esprit_4_U0.welford_covariance_4_U0'
// for dep channel '' info is :
// blk sig is {{top_top_inst.esprit_4_U0.ap_sync_entry_proc_U0_ap_ready & top_top_inst.esprit_4_U0.entry_proc_U0.ap_idle & ~top_top_inst.esprit_4_U0.ap_sync_welford_covariance_4_U0_ap_ready} input_sync}
                        if ((esprit_4_U0.ap_sync_entry_proc_U0_ap_ready & esprit_4_U0.entry_proc_U0.ap_idle & ~esprit_4_U0.ap_sync_welford_covariance_4_U0_ap_ready)) begin
                            $display("//      Blocked by input sync logic with process : 'top_top.esprit_4_U0.welford_covariance_4_U0'");
                        end
                    end
                    endcase
                end
                5 : begin // for proc 'top_top.esprit_4_U0.welford_covariance_4_U0'
                    case(index2)
                    1: begin //  for dep proc 'top_top.Block_entry_split_proc_U0'
// for dep channel 'top_top.internal_args_num_snapshots_channel_U' info is :
// blk sig is {{~top_top_inst.internal_args_num_snapshots_channel_U.if_empty_n & top_top_inst.esprit_4_U0.welford_covariance_4_U0.ap_idle & ~top_top_inst.internal_args_num_snapshots_channel_U.if_write} TLF_FIFO}
                        if ((~internal_args_num_snapshots_channel_U.if_empty_n & esprit_4_U0.welford_covariance_4_U0.ap_idle & ~internal_args_num_snapshots_channel_U.if_write)) begin
                            if (~internal_args_num_snapshots_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.internal_args_num_snapshots_channel_U' written by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_num_snapshots_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~internal_args_num_snapshots_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.internal_args_num_snapshots_channel_U' read by process 'top_top.Block_entry_split_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.internal_args_num_snapshots_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    2: begin //  for dep proc 'top_top.receive_input_U0'
// for dep channel 'top_top.vectorXStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364.vectorXStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364.vectorXStrm_blk_n)) begin
                            if (~vectorXStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.vectorXStrm_U' written by process 'top_top.receive_input_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorXStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~vectorXStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.vectorXStrm_U' read by process 'top_top.receive_input_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorXStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    6: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixCovarianceStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.matrixCovarianceStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.matrixCovarianceStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixCovarianceStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixCovarianceStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixCovarianceStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixCovarianceStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixCovarianceStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixCovarianceStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    11: begin //  for dep proc 'top_top.esprit_4_U0.mdl_4_U0'
// for dep channel 'top_top.esprit_4_U0.args_num_snapshots_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.welford_covariance_4_U0.args_num_snapshots_c_blk_n data_FIFO}
                        if ((~esprit_4_U0.welford_covariance_4_U0.args_num_snapshots_c_blk_n)) begin
                            if (~esprit_4_U0.args_num_snapshots_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_num_snapshots_c_U' written by process 'top_top.esprit_4_U0.mdl_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_num_snapshots_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_num_snapshots_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_num_snapshots_c_U' read by process 'top_top.esprit_4_U0.mdl_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_num_snapshots_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_mdl_4_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_mdl_4_U0_U.if_full_n & top_top_inst.esprit_4_U0.welford_covariance_4_U0.ap_start & ~top_top_inst.esprit_4_U0.welford_covariance_4_U0.real_start & (trans_in_cnt_3 == trans_out_cnt_3) & ~top_top_inst.esprit_4_U0.start_for_mdl_4_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.start_for_mdl_4_U0_U.if_full_n & esprit_4_U0.welford_covariance_4_U0.ap_start & ~esprit_4_U0.welford_covariance_4_U0.real_start & (trans_in_cnt_3 == trans_out_cnt_3) & ~esprit_4_U0.start_for_mdl_4_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.start_for_mdl_4_U0_U' read by process 'top_top.esprit_4_U0.mdl_4_U0',");
                        end
                    end
                    4: begin //  for dep proc 'top_top.esprit_4_U0.entry_proc_U0'
// for dep channel '' info is :
// blk sig is {{top_top_inst.esprit_4_U0.ap_sync_welford_covariance_4_U0_ap_ready & top_top_inst.esprit_4_U0.welford_covariance_4_U0.ap_idle & ~top_top_inst.esprit_4_U0.ap_sync_entry_proc_U0_ap_ready} input_sync}
                        if ((esprit_4_U0.ap_sync_welford_covariance_4_U0_ap_ready & esprit_4_U0.welford_covariance_4_U0.ap_idle & ~esprit_4_U0.ap_sync_entry_proc_U0_ap_ready)) begin
                            $display("//      Blocked by input sync logic with process : 'top_top.esprit_4_U0.entry_proc_U0'");
                        end
                    end
                    endcase
                end
                6 : begin // for proc 'top_top.esprit_4_U0.qr_iteration_4_U0'
                    case(index2)
                    5: begin //  for dep proc 'top_top.esprit_4_U0.welford_covariance_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixCovarianceStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99.matrixCovarianceStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99.matrixCovarianceStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixCovarianceStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixCovarianceStrm_U' written by process 'top_top.esprit_4_U0.welford_covariance_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixCovarianceStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixCovarianceStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixCovarianceStrm_U' read by process 'top_top.esprit_4_U0.welford_covariance_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixCovarianceStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    11: begin //  for dep proc 'top_top.esprit_4_U0.mdl_4_U0'
// for dep channel 'top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122.vectorCovarianceEigvalsStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122.vectorCovarianceEigvalsStrm_blk_n)) begin
                            if (~esprit_4_U0.vectorCovarianceEigvalsStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U' written by process 'top_top.esprit_4_U0.mdl_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.vectorCovarianceEigvalsStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U' read by process 'top_top.esprit_4_U0.mdl_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    12: begin //  for dep proc 'top_top.esprit_4_U0.partition_least_squares_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122.matrixCovarianceEigvecsStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122.matrixCovarianceEigvecsStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixCovarianceEigvecsStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U' written by process 'top_top.esprit_4_U0.partition_least_squares_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixCovarianceEigvecsStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U' read by process 'top_top.esprit_4_U0.partition_least_squares_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    4: begin //  for dep proc 'top_top.esprit_4_U0.entry_proc_U0'
// for dep channel 'top_top.esprit_4_U0.args_vec_iters_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.args_vec_iters_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.args_vec_iters_blk_n)) begin
                            if (~esprit_4_U0.args_vec_iters_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_vec_iters_c_U' written by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_vec_iters_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_vec_iters_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_vec_iters_c_U' read by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_vec_iters_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_qr_iteration_4_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_qr_iteration_4_U0_U.if_empty_n & top_top_inst.esprit_4_U0.qr_iteration_4_U0.ap_idle & ~top_top_inst.esprit_4_U0.start_for_qr_iteration_4_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.start_for_qr_iteration_4_U0_U.if_empty_n & esprit_4_U0.qr_iteration_4_U0.ap_idle & ~esprit_4_U0.start_for_qr_iteration_4_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.start_for_qr_iteration_4_U0_U' written by process 'top_top.esprit_4_U0.entry_proc_U0',");
                        end
                    end
                    endcase
                end
                7 : begin // for proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0'
                    case(index2)
                    8: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.matrixQStrm1_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.matrixQStrm1_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U.if_full_n & top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.ap_start & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U.if_full_n & esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.ap_start & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0',");
                        end
                    end
                    9: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.matrixRStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.matrixRStrm_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U.if_full_n & top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.ap_start & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U.if_full_n & esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.ap_start & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.real_start & (trans_in_cnt_1 == trans_out_cnt_1) & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0',");
                        end
                    end
                    endcase
                end
                8 : begin // for proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'
                    case(index2)
                    7: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.matrixQStrm1_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.matrixQStrm1_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U.if_empty_n & top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.ap_idle & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U.if_empty_n & esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.ap_idle & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0',");
                        end
                    end
                    9: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.matrixQStrm2_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.matrixQStrm2_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    10: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.matrixQStrm3_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.matrixQStrm3_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U.if_full_n & top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.ap_start & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.real_start & (trans_in_cnt_2 == trans_out_cnt_2) & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U.if_full_n & esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.ap_start & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.real_start & (trans_in_cnt_2 == trans_out_cnt_2) & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0',");
                        end
                    end
                    endcase
                end
                9 : begin // for proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'
                    case(index2)
                    7: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.matrixRStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.matrixRStrm_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U.if_empty_n & top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_idle & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U.if_empty_n & esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_idle & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0',");
                        end
                    end
                    8: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.matrixQStrm2_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.matrixQStrm2_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    10: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_8 & top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_done & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_done} output_sync}
                        if ((ap_done_reg_8 & esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_done & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0'");
                        end
                    end
                    endcase
                end
                10 : begin // for proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0'
                    case(index2)
                    8: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.matrixQStrm3_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.matrixQStrm3_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U.if_empty_n & top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_idle & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U.if_empty_n & esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_idle & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0',");
                        end
                    end
                    9: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_9 & top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_done & ~top_top_inst.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_done} output_sync}
                        if ((ap_done_reg_9 & esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.ap_done & ~esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'top_top.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0'");
                        end
                    end
                    endcase
                end
                11 : begin // for proc 'top_top.esprit_4_U0.mdl_4_U0'
                    case(index2)
                    5: begin //  for dep proc 'top_top.esprit_4_U0.welford_covariance_4_U0'
// for dep channel 'top_top.esprit_4_U0.args_num_snapshots_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.mdl_4_U0.args_num_snapshots_blk_n data_FIFO}
                        if ((~esprit_4_U0.mdl_4_U0.args_num_snapshots_blk_n)) begin
                            if (~esprit_4_U0.args_num_snapshots_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_num_snapshots_c_U' written by process 'top_top.esprit_4_U0.welford_covariance_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_num_snapshots_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_num_snapshots_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_num_snapshots_c_U' read by process 'top_top.esprit_4_U0.welford_covariance_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_num_snapshots_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_mdl_4_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_mdl_4_U0_U.if_empty_n & top_top_inst.esprit_4_U0.mdl_4_U0.ap_idle & ~top_top_inst.esprit_4_U0.start_for_mdl_4_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.start_for_mdl_4_U0_U.if_empty_n & esprit_4_U0.mdl_4_U0.ap_idle & ~esprit_4_U0.start_for_mdl_4_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.start_for_mdl_4_U0_U' written by process 'top_top.esprit_4_U0.welford_covariance_4_U0',");
                        end
                    end
                    6: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0'
// for dep channel 'top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_88_1_fu_94.vectorCovarianceEigvalsStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_88_1_fu_94.vectorCovarianceEigvalsStrm_blk_n)) begin
                            if (~esprit_4_U0.vectorCovarianceEigvalsStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.vectorCovarianceEigvalsStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.vectorCovarianceEigvalsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                12 : begin // for proc 'top_top.esprit_4_U0.partition_least_squares_4_U0'
                    case(index2)
                    11: begin //  for dep proc 'top_top.esprit_4_U0.mdl_4_U0'
// for dep channel 'top_top.esprit_4_U0.number_sources_c1_channel_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.number_sources_c1_channel_U.if_empty_n & top_top_inst.esprit_4_U0.partition_least_squares_4_U0.ap_idle & ~top_top_inst.esprit_4_U0.number_sources_c1_channel_U.if_write} TLF_FIFO}
                        if ((~esprit_4_U0.number_sources_c1_channel_U.if_empty_n & esprit_4_U0.partition_least_squares_4_U0.ap_idle & ~esprit_4_U0.number_sources_c1_channel_U.if_write)) begin
                            if (~esprit_4_U0.number_sources_c1_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.number_sources_c1_channel_U' written by process 'top_top.esprit_4_U0.mdl_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.number_sources_c1_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.number_sources_c1_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.number_sources_c1_channel_U' read by process 'top_top.esprit_4_U0.mdl_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.number_sources_c1_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    6: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60.matrixCovarianceEigvecsStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60.matrixCovarianceEigvecsStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixCovarianceEigvecsStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixCovarianceEigvecsStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixCovarianceEigvecsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    13: begin //  for dep proc 'top_top.esprit_4_U0.diagonal_loading_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.matrixTempLeastSquaresAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.matrixTempLeastSquaresAStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixTempLeastSquaresAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U' written by process 'top_top.esprit_4_U0.diagonal_loading_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixTempLeastSquaresAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U' read by process 'top_top.esprit_4_U0.diagonal_loading_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_diagonal_loading_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_diagonal_loading_3_U0_U.if_full_n & top_top_inst.esprit_4_U0.partition_least_squares_4_U0.ap_start & ~top_top_inst.esprit_4_U0.partition_least_squares_4_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~top_top_inst.esprit_4_U0.start_for_diagonal_loading_3_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.start_for_diagonal_loading_3_U0_U.if_full_n & esprit_4_U0.partition_least_squares_4_U0.ap_start & ~esprit_4_U0.partition_least_squares_4_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~esprit_4_U0.start_for_diagonal_loading_3_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.start_for_diagonal_loading_3_U0_U' read by process 'top_top.esprit_4_U0.diagonal_loading_3_U0',");
                        end
                    end
                    14: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.matrixLeastSquaresBStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.matrixLeastSquaresBStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresBStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresBStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresBStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresBStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_least_squares_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_least_squares_3_U0_U.if_full_n & top_top_inst.esprit_4_U0.partition_least_squares_4_U0.ap_start & ~top_top_inst.esprit_4_U0.partition_least_squares_4_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~top_top_inst.esprit_4_U0.start_for_least_squares_3_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.start_for_least_squares_3_U0_U.if_full_n & esprit_4_U0.partition_least_squares_4_U0.ap_start & ~esprit_4_U0.partition_least_squares_4_U0.real_start & (trans_in_cnt_4 == trans_out_cnt_4) & ~esprit_4_U0.start_for_least_squares_3_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.start_for_least_squares_3_U0_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0',");
                        end
                    end
                    19: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.matrixLeastSquaresBStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.matrixLeastSquaresBStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresBStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresBStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresBStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresBStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                13 : begin // for proc 'top_top.esprit_4_U0.diagonal_loading_3_U0'
                    case(index2)
                    12: begin //  for dep proc 'top_top.esprit_4_U0.partition_least_squares_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.diagonal_loading_3_U0.matrixTempLeastSquaresAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.diagonal_loading_3_U0.matrixTempLeastSquaresAStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixTempLeastSquaresAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U' written by process 'top_top.esprit_4_U0.partition_least_squares_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixTempLeastSquaresAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U' read by process 'top_top.esprit_4_U0.partition_least_squares_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixTempLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_diagonal_loading_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_diagonal_loading_3_U0_U.if_empty_n & top_top_inst.esprit_4_U0.diagonal_loading_3_U0.ap_idle & ~top_top_inst.esprit_4_U0.start_for_diagonal_loading_3_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.start_for_diagonal_loading_3_U0_U.if_empty_n & esprit_4_U0.diagonal_loading_3_U0.ap_idle & ~esprit_4_U0.start_for_diagonal_loading_3_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.start_for_diagonal_loading_3_U0_U' written by process 'top_top.esprit_4_U0.partition_least_squares_4_U0',");
                        end
                    end
                    14: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.diagonal_loading_3_U0.matrixLeastSquaresAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.diagonal_loading_3_U0.matrixLeastSquaresAStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    15: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.diagonal_loading_3_U0.matrixLeastSquaresAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.diagonal_loading_3_U0.matrixLeastSquaresAStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    16: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.diagonal_loading_3_U0.matrixLeastSquaresAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.diagonal_loading_3_U0.matrixLeastSquaresAStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                14 : begin // for proc 'top_top.esprit_4_U0.least_squares_3_U0'
                    case(index2)
                    13: begin //  for dep proc 'top_top.esprit_4_U0.diagonal_loading_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.matrixLeastSquaresAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.matrixLeastSquaresAStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' written by process 'top_top.esprit_4_U0.diagonal_loading_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' read by process 'top_top.esprit_4_U0.diagonal_loading_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    12: begin //  for dep proc 'top_top.esprit_4_U0.partition_least_squares_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.matrixLeastSquaresBStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.matrixLeastSquaresBStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresBStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' written by process 'top_top.esprit_4_U0.partition_least_squares_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresBStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresBStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' read by process 'top_top.esprit_4_U0.partition_least_squares_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresBStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_least_squares_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_least_squares_3_U0_U.if_empty_n & top_top_inst.esprit_4_U0.least_squares_3_U0.ap_idle & ~top_top_inst.esprit_4_U0.start_for_least_squares_3_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.start_for_least_squares_3_U0_U.if_empty_n & esprit_4_U0.least_squares_3_U0.ap_idle & ~esprit_4_U0.start_for_least_squares_3_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.start_for_least_squares_3_U0_U' written by process 'top_top.esprit_4_U0.partition_least_squares_4_U0',");
                        end
                    end
                    20: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixPsiStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.matrixPsiStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.matrixPsiStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixPsiStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixPsiStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPsiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixPsiStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixPsiStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPsiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                15 : begin // for proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0'
                    case(index2)
                    13: begin //  for dep proc 'top_top.esprit_4_U0.diagonal_loading_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.matrixLeastSquaresAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.matrixLeastSquaresAStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' written by process 'top_top.esprit_4_U0.diagonal_loading_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' read by process 'top_top.esprit_4_U0.diagonal_loading_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    19: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.matrixInverseAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.matrixInverseAStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U.if_full_n & top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.ap_start & ~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.real_start & (trans_in_cnt_6 == trans_out_cnt_6) & ~top_top_inst.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U.if_full_n & esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.ap_start & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.real_start & (trans_in_cnt_6 == trans_out_cnt_6) & ~esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0',");
                        end
                    end
                    endcase
                end
                16 : begin // for proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'
                    case(index2)
                    13: begin //  for dep proc 'top_top.esprit_4_U0.diagonal_loading_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.matrixLeastSquaresAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.matrixLeastSquaresAStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' written by process 'top_top.esprit_4_U0.diagonal_loading_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresAStrm_U' read by process 'top_top.esprit_4_U0.diagonal_loading_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    18: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295.matrixQStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295.matrixQStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U.if_full_n & top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.ap_start & ~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U.if_full_n & esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.ap_start & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0',");
                        end
                    end
                    17: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295.matrixRStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295.matrixRStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U.if_full_n & top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.ap_start & ~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U.if_full_n & esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.ap_start & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.real_start & (trans_in_cnt_5 == trans_out_cnt_5) & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0',");
                        end
                    end
                    endcase
                end
                17 : begin // for proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0'
                    case(index2)
                    16: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40.matrixRStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40.matrixRStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U.if_empty_n & top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.ap_idle & ~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U.if_empty_n & esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.ap_idle & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0',");
                        end
                    end
                    18: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58.matrixInverseRStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58.matrixInverseRStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                18 : begin // for proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'
                    case(index2)
                    17: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52.matrixInverseRStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52.matrixInverseRStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    16: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62.matrixQStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62.matrixQStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U.if_empty_n & top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.ap_idle & ~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U.if_empty_n & esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.ap_idle & ~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0',");
                        end
                    end
                    19: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.matrixInverseAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.matrixInverseAStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                19 : begin // for proc 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'
                    case(index2)
                    15: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.matrixInverseAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.matrixInverseAStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U.if_empty_n & top_top_inst.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.ap_idle & ~top_top_inst.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U.if_empty_n & esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.ap_idle & ~esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0',");
                        end
                    end
                    18: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'
// for dep channel 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.matrixInverseAStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.matrixInverseAStrm_blk_n)) begin
                            if (~esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    12: begin //  for dep proc 'top_top.esprit_4_U0.partition_least_squares_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.matrixLeastSquaresBStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.matrixLeastSquaresBStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixLeastSquaresBStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' written by process 'top_top.esprit_4_U0.partition_least_squares_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresBStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixLeastSquaresBStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixLeastSquaresBStrm_U' read by process 'top_top.esprit_4_U0.partition_least_squares_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixLeastSquaresBStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    20: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixPsiStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.matrixPsiStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.matrixPsiStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixPsiStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixPsiStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPsiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixPsiStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixPsiStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPsiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                20 : begin // for proc 'top_top.esprit_4_U0.qr_iteration_3_U0'
                    case(index2)
                    14: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixPsiStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80.matrixPsiStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80.matrixPsiStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixPsiStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixPsiStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPsiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixPsiStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixPsiStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPsiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    19: begin //  for dep proc 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'
// for dep channel 'top_top.esprit_4_U0.matrixPsiStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80.matrixPsiStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80.matrixPsiStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixPsiStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixPsiStrm_U' written by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPsiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixPsiStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixPsiStrm_U' read by process 'top_top.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPsiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    23: begin //  for dep proc 'top_top.esprit_4_U0.clip_to_zero_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixTempPhiStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101.matrixTempPhiStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101.matrixTempPhiStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixTempPhiStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixTempPhiStrm_U' written by process 'top_top.esprit_4_U0.clip_to_zero_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixTempPhiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixTempPhiStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixTempPhiStrm_U' read by process 'top_top.esprit_4_U0.clip_to_zero_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixTempPhiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_clip_to_zero_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_clip_to_zero_3_U0_U.if_full_n & top_top_inst.esprit_4_U0.qr_iteration_3_U0.ap_start & ~top_top_inst.esprit_4_U0.qr_iteration_3_U0.real_start & (trans_in_cnt_8 == trans_out_cnt_8) & ~top_top_inst.esprit_4_U0.start_for_clip_to_zero_3_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.start_for_clip_to_zero_3_U0_U.if_full_n & esprit_4_U0.qr_iteration_3_U0.ap_start & ~esprit_4_U0.qr_iteration_3_U0.real_start & (trans_in_cnt_8 == trans_out_cnt_8) & ~esprit_4_U0.start_for_clip_to_zero_3_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.start_for_clip_to_zero_3_U0_U' read by process 'top_top.esprit_4_U0.clip_to_zero_3_U0',");
                        end
                    end
                    4: begin //  for dep proc 'top_top.esprit_4_U0.entry_proc_U0'
// for dep channel 'top_top.esprit_4_U0.args_val_iters_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_3_U0.args_val_iters_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.args_val_iters_blk_n)) begin
                            if (~esprit_4_U0.args_val_iters_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_val_iters_c_U' written by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_val_iters_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_val_iters_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_val_iters_c_U' read by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_val_iters_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_qr_iteration_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_qr_iteration_3_U0_U.if_empty_n & top_top_inst.esprit_4_U0.qr_iteration_3_U0.ap_idle & ~top_top_inst.esprit_4_U0.start_for_qr_iteration_3_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.start_for_qr_iteration_3_U0_U.if_empty_n & esprit_4_U0.qr_iteration_3_U0.ap_idle & ~esprit_4_U0.start_for_qr_iteration_3_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.start_for_qr_iteration_3_U0_U' written by process 'top_top.esprit_4_U0.entry_proc_U0',");
                        end
                    end
                    endcase
                end
                21 : begin // for proc 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0'
                    case(index2)
                    22: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.matrixQStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.matrixQStrm_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.matrixRStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.matrixRStrm_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U.if_full_n & top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.ap_start & ~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.real_start & (trans_in_cnt_7 == trans_out_cnt_7) & ~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U.if_read} start_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U.if_full_n & esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.ap_start & ~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.real_start & (trans_in_cnt_7 == trans_out_cnt_7) & ~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U.if_read)) begin
                            $display("//      Blocked by full output start propagation FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0',");
                        end
                    end
                    endcase
                end
                22 : begin // for proc 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0'
                    case(index2)
                    21: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0'
// for dep channel 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.matrixRStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.matrixRStrm_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.matrixQStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.matrixQStrm_blk_n)) begin
                            if (~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U.if_empty_n & top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.ap_idle & ~top_top_inst.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U.if_empty_n & esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.ap_idle & ~esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0',");
                        end
                    end
                    endcase
                end
                23 : begin // for proc 'top_top.esprit_4_U0.clip_to_zero_3_U0'
                    case(index2)
                    20: begin //  for dep proc 'top_top.esprit_4_U0.qr_iteration_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixTempPhiStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.clip_to_zero_3_U0.matrixTempPhiStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.clip_to_zero_3_U0.matrixTempPhiStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixTempPhiStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixTempPhiStrm_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixTempPhiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixTempPhiStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixTempPhiStrm_U' read by process 'top_top.esprit_4_U0.qr_iteration_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixTempPhiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_clip_to_zero_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_clip_to_zero_3_U0_U.if_empty_n & top_top_inst.esprit_4_U0.clip_to_zero_3_U0.ap_idle & ~top_top_inst.esprit_4_U0.start_for_clip_to_zero_3_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.start_for_clip_to_zero_3_U0_U.if_empty_n & esprit_4_U0.clip_to_zero_3_U0.ap_idle & ~esprit_4_U0.start_for_clip_to_zero_3_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.start_for_clip_to_zero_3_U0_U' written by process 'top_top.esprit_4_U0.qr_iteration_3_U0',");
                        end
                    end
                    24: begin //  for dep proc 'top_top.esprit_4_U0.retrieve_doas_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixPhiStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.clip_to_zero_3_U0.matrixPhiStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.clip_to_zero_3_U0.matrixPhiStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixPhiStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixPhiStrm_U' written by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPhiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixPhiStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixPhiStrm_U' read by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPhiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
                24 : begin // for proc 'top_top.esprit_4_U0.retrieve_doas_3_U0'
                    case(index2)
                    4: begin //  for dep proc 'top_top.esprit_4_U0.entry_proc_U0'
// for dep channel 'top_top.esprit_4_U0.args_Delta_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.retrieve_doas_3_U0.args_Delta_blk_n data_FIFO}
                        if ((~esprit_4_U0.retrieve_doas_3_U0.args_Delta_blk_n)) begin
                            if (~esprit_4_U0.args_Delta_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_Delta_c_U' written by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_Delta_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_Delta_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_Delta_c_U' read by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_Delta_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.args_frequency_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.retrieve_doas_3_U0.args_frequency_blk_n data_FIFO}
                        if ((~esprit_4_U0.retrieve_doas_3_U0.args_frequency_blk_n)) begin
                            if (~esprit_4_U0.args_frequency_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_frequency_c_U' written by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_frequency_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_frequency_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_frequency_c_U' read by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_frequency_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.args_c_c_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.retrieve_doas_3_U0.args_c_blk_n data_FIFO}
                        if ((~esprit_4_U0.retrieve_doas_3_U0.args_c_blk_n)) begin
                            if (~esprit_4_U0.args_c_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.args_c_c_U' written by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_c_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.args_c_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.args_c_c_U' read by process 'top_top.esprit_4_U0.entry_proc_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.args_c_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.esprit_4_U0.start_for_retrieve_doas_3_U0_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.start_for_retrieve_doas_3_U0_U.if_empty_n & top_top_inst.esprit_4_U0.retrieve_doas_3_U0.ap_idle & ~top_top_inst.esprit_4_U0.start_for_retrieve_doas_3_U0_U.if_write} start_FIFO}
                        if ((~esprit_4_U0.start_for_retrieve_doas_3_U0_U.if_empty_n & esprit_4_U0.retrieve_doas_3_U0.ap_idle & ~esprit_4_U0.start_for_retrieve_doas_3_U0_U.if_write)) begin
                            $display("//      Blocked by missing 'ap_start' from start propagation FIFO 'top_top.esprit_4_U0.start_for_retrieve_doas_3_U0_U' written by process 'top_top.esprit_4_U0.entry_proc_U0',");
                        end
                    end
                    23: begin //  for dep proc 'top_top.esprit_4_U0.clip_to_zero_3_U0'
// for dep channel 'top_top.esprit_4_U0.matrixPhiStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185.matrixPhiStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185.matrixPhiStrm_blk_n)) begin
                            if (~esprit_4_U0.matrixPhiStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.matrixPhiStrm_U' written by process 'top_top.esprit_4_U0.clip_to_zero_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPhiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.matrixPhiStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.matrixPhiStrm_U' read by process 'top_top.esprit_4_U0.clip_to_zero_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.matrixPhiStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    26: begin //  for dep proc 'top_top.package_output_4_U0'
// for dep channel 'top_top.vectorDoAsStrm_U' info is :
// blk sig is {~top_top_inst.esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229.vectorDoAsStrm_blk_n data_FIFO}
                        if ((~esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229.vectorDoAsStrm_blk_n)) begin
                            if (~vectorDoAsStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.vectorDoAsStrm_U' written by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorDoAsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~vectorDoAsStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.vectorDoAsStrm_U' read by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorDoAsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    25: begin //  for dep proc 'top_top.esprit_4_U0.output_number_sources_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_7 & top_top_inst.esprit_4_U0.retrieve_doas_3_U0.ap_done & ~top_top_inst.esprit_4_U0.output_number_sources_U0.ap_done} output_sync}
                        if ((ap_done_reg_7 & esprit_4_U0.retrieve_doas_3_U0.ap_done & ~esprit_4_U0.output_number_sources_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'top_top.esprit_4_U0.output_number_sources_U0'");
                        end
                    end
                    endcase
                end
                25 : begin // for proc 'top_top.esprit_4_U0.output_number_sources_U0'
                    case(index2)
                    11: begin //  for dep proc 'top_top.esprit_4_U0.mdl_4_U0'
// for dep channel 'top_top.esprit_4_U0.number_sources_c_channel_U' info is :
// blk sig is {{~top_top_inst.esprit_4_U0.number_sources_c_channel_U.if_empty_n & top_top_inst.esprit_4_U0.output_number_sources_U0.ap_idle & ~top_top_inst.esprit_4_U0.number_sources_c_channel_U.if_write} TLF_FIFO}
                        if ((~esprit_4_U0.number_sources_c_channel_U.if_empty_n & esprit_4_U0.output_number_sources_U0.ap_idle & ~esprit_4_U0.number_sources_c_channel_U.if_write)) begin
                            if (~esprit_4_U0.number_sources_c_channel_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.esprit_4_U0.number_sources_c_channel_U' written by process 'top_top.esprit_4_U0.mdl_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.number_sources_c_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~esprit_4_U0.number_sources_c_channel_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.esprit_4_U0.number_sources_c_channel_U' read by process 'top_top.esprit_4_U0.mdl_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.esprit_4_U0.number_sources_c_channel_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    26: begin //  for dep proc 'top_top.package_output_4_U0'
// for dep channel 'top_top.numberSources_U' info is :
// blk sig is {{~top_top_inst.numberSources_U.if_full_n & top_top_inst.esprit_4_U0.output_number_sources_U0.ap_done & ap_done_reg_5 & ~top_top_inst.numberSources_U.if_read} TLF_FIFO}
                        if ((~numberSources_U.if_full_n & esprit_4_U0.output_number_sources_U0.ap_done & ap_done_reg_5 & ~numberSources_U.if_read)) begin
                            if (~numberSources_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.numberSources_U' written by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.numberSources_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~numberSources_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.numberSources_U' read by process 'top_top.package_output_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.numberSources_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    24: begin //  for dep proc 'top_top.esprit_4_U0.retrieve_doas_3_U0'
// for dep channel '' info is :
// blk sig is {{ap_done_reg_5 & top_top_inst.esprit_4_U0.output_number_sources_U0.ap_done & ~top_top_inst.esprit_4_U0.retrieve_doas_3_U0.ap_done} output_sync}
                        if ((ap_done_reg_5 & esprit_4_U0.output_number_sources_U0.ap_done & ~esprit_4_U0.retrieve_doas_3_U0.ap_done)) begin
                            $display("//      Blocked by output sync logic with process : 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                        end
                    end
                    endcase
                end
                26 : begin // for proc 'top_top.package_output_4_U0'
                    case(index2)
                    0: begin //  for dep proc 'top_top.entry_proc20_U0'
// for dep channel 'top_top.args_axis_packet_size_c_U' info is :
// blk sig is {~top_top_inst.package_output_4_U0.args_axis_packet_size_blk_n data_FIFO}
                        if ((~package_output_4_U0.args_axis_packet_size_blk_n)) begin
                            if (~args_axis_packet_size_c_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.args_axis_packet_size_c_U' written by process 'top_top.entry_proc20_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.args_axis_packet_size_c_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~args_axis_packet_size_c_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.args_axis_packet_size_c_U' read by process 'top_top.entry_proc20_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.args_axis_packet_size_c_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    3: begin //  for dep proc 'top_top.esprit_4_U0'
// for dep channel 'top_top.numberSources_U' info is :
// blk sig is {{~top_top_inst.numberSources_U.if_empty_n & top_top_inst.package_output_4_U0.ap_idle & ~top_top_inst.numberSources_U.if_write} TLF_FIFO}
                        if ((~numberSources_U.if_empty_n & package_output_4_U0.ap_idle & ~numberSources_U.if_write)) begin
                            if (~numberSources_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.numberSources_U' written by process 'top_top.esprit_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.numberSources_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~numberSources_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.numberSources_U' read by process 'top_top.esprit_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.numberSources_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
// for dep channel 'top_top.vectorDoAsStrm_U' info is :
// blk sig is {~top_top_inst.package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122.vectorDoAsStrm_blk_n data_FIFO}
                        if ((~package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122.vectorDoAsStrm_blk_n)) begin
                            if (~vectorDoAsStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.vectorDoAsStrm_U' written by process 'top_top.esprit_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorDoAsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~vectorDoAsStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.vectorDoAsStrm_U' read by process 'top_top.esprit_4_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorDoAsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    25: begin //  for dep proc 'top_top.esprit_4_U0.output_number_sources_U0'
// for dep channel 'top_top.numberSources_U' info is :
// blk sig is {{~top_top_inst.numberSources_U.if_empty_n & top_top_inst.package_output_4_U0.ap_idle & ~top_top_inst.numberSources_U.if_write} TLF_FIFO}
                        if ((~numberSources_U.if_empty_n & package_output_4_U0.ap_idle & ~numberSources_U.if_write)) begin
                            if (~numberSources_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.numberSources_U' written by process 'top_top.esprit_4_U0.output_number_sources_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.numberSources_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~numberSources_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.numberSources_U' read by process 'top_top.esprit_4_U0.output_number_sources_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.numberSources_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    24: begin //  for dep proc 'top_top.esprit_4_U0.retrieve_doas_3_U0'
// for dep channel 'top_top.vectorDoAsStrm_U' info is :
// blk sig is {~top_top_inst.package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122.vectorDoAsStrm_blk_n data_FIFO}
                        if ((~package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122.vectorDoAsStrm_blk_n)) begin
                            if (~vectorDoAsStrm_U.if_empty_n) begin
                                $display("//      Blocked by empty input FIFO 'top_top.vectorDoAsStrm_U' written by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorDoAsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status EMPTY");
                            end
                            else if (~vectorDoAsStrm_U.if_full_n) begin
                                $display("//      Blocked by full output FIFO 'top_top.vectorDoAsStrm_U' read by process 'top_top.esprit_4_U0.retrieve_doas_3_U0'");
                                $fdisplay(fp, "Dependence_Channel_path top_top.vectorDoAsStrm_U");
                                $fdisplay(fp, "Dependence_Channel_status FULL");
                            end
                        end
                    end
                    endcase
                end
            endcase
        end
    endtask

    // report
    initial begin : report_deadlock
        integer cycle_id;
        integer cycle_comp_id;
        integer record_time;
        wait (dl_reset == 1);
        cycle_id = 1;
        record_time = 0;
        while (1) begin
            @ (negedge dl_clock);
            case (CS_fsm)
                ST_DL_DETECTED: begin
                    cycle_comp_id = 2;
                    if (dl_detect_reg != dl_done_reg && stop_report_path == 1'b0) begin
                        if (dl_done_reg == 'b0) begin
                            print_dl_head;
                            record_time = $time;
                        end
                        print_cycle_start(proc_path(origin), cycle_id);
                        cycle_id = cycle_id + 1;
                    end
                    else begin
                        print_dl_end((cycle_id - 1),record_time);
                        @(negedge dl_clock);
                        @(negedge dl_clock);
                        $finish;
                    end
                end
                ST_DL_REPORT: begin
                    if ((|(dl_in_vec)) & ~(|(dl_in_vec & origin_reg)) & ~(|(reported_proc & dl_in_vec))) begin
                        print_cycle_chan_comp(dl_in_vec_reg, dl_in_vec);
                        print_cycle_proc_comp(proc_path(dl_in_vec), cycle_comp_id);
                        cycle_comp_id = cycle_comp_id + 1;
                    end
                    else if (~(|(dl_in_vec)))begin
                        print_cycle_chan_comp(dl_in_vec_reg, dl_in_vec);
                    end
                end
            endcase
        end
    end
 
