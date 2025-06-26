set moduleName qr_iteration
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set C_modelName {qr_iteration}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixRStrm int 64 regular {fifo 0 volatile }  }
	{ vectorEigvalsStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixRStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "vectorEigvalsStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 15
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixRStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixRStrm_num_data_valid sc_in sc_lv 5 signal 0 } 
	{ matrixRStrm_fifo_cap sc_in sc_lv 5 signal 0 } 
	{ matrixRStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixRStrm_read sc_out sc_logic 1 signal 0 } 
	{ vectorEigvalsStrm_din sc_out sc_lv 64 signal 1 } 
	{ vectorEigvalsStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ vectorEigvalsStrm_write sc_out sc_logic 1 signal 1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixRStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "dout" }} , 
 	{ "name": "matrixRStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixRStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixRStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "empty_n" }} , 
 	{ "name": "matrixRStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "read" }} , 
 	{ "name": "vectorEigvalsStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorEigvalsStrm", "role": "din" }} , 
 	{ "name": "vectorEigvalsStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorEigvalsStrm", "role": "full_n" }} , 
 	{ "name": "vectorEigvalsStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorEigvalsStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "248", "250"],
		"CDFG" : "qr_iteration",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "45943", "EstimateLatencyMax" : "45943",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2_fu_38", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "248", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5_fu_50", "Port" : "vectorEigvalsStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2_fu_38", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_24_1_VITIS_LOOP_25_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2_fu_38.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45", "Parent" : "0", "Child" : ["4", "218", "245", "246", "247"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_31_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "45902", "EstimateLatencyMax" : "45902",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "IO",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_i_blk_n", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "Port" : "matrixTStrm", "Inst_start_state" : "2", "Inst_end_state" : "186"},
					{"ID" : "218", "SubInstance" : "grp_matrixMultiply_fu_66", "Port" : "matrixTStrm", "Inst_start_state" : "187", "Inst_end_state" : "256"}]}],
		"SubInstanceBlock" : [
			{"SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "SubBlockPort" : ["matrixTStrm_blk_n", "matrixQStrm_blk_n", "matrixRStrm_blk_n"]},
			{"SubInstance" : "grp_matrixMultiply_fu_66", "SubBlockPort" : ["matrixRStrm_blk_n", "matrixQStrm_blk_n", "matrixTStrm_blk_n"]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_31_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "255", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "Parent" : "3", "Child" : ["5", "6", "7", "8", "9", "36", "65", "94", "123", "152", "181", "210", "211", "212", "213", "214", "215", "216", "217"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "165",
		"VariableLatency" : "0", "ExactLatency" : "184", "EstimateLatencyMin" : "184", "EstimateLatencyMax" : "184",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_blk_n", "Type" : "RtlPort"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlPort"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlPort"}]}]},
	{"ID" : "5", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.q_i_re_U", "Parent" : "4"},
	{"ID" : "6", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.q_i_im_U", "Parent" : "4"},
	{"ID" : "7", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.r_i_re_U", "Parent" : "4"},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.r_i_im_U", "Parent" : "4"},
	{"ID" : "9", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316", "Parent" : "4", "Child" : ["10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35"],
		"CDFG" : "qrf_givens_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "18", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "extra_pass", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "10", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U80", "Parent" : "9"},
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U81", "Parent" : "9"},
	{"ID" : "12", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U82", "Parent" : "9"},
	{"ID" : "13", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U83", "Parent" : "9"},
	{"ID" : "14", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U84", "Parent" : "9"},
	{"ID" : "15", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U85", "Parent" : "9"},
	{"ID" : "16", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U86", "Parent" : "9"},
	{"ID" : "17", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U87", "Parent" : "9"},
	{"ID" : "18", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U88", "Parent" : "9"},
	{"ID" : "19", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U89", "Parent" : "9"},
	{"ID" : "20", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U90", "Parent" : "9"},
	{"ID" : "21", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U91", "Parent" : "9"},
	{"ID" : "22", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U92", "Parent" : "9"},
	{"ID" : "23", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U93", "Parent" : "9"},
	{"ID" : "24", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U94", "Parent" : "9"},
	{"ID" : "25", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U95", "Parent" : "9"},
	{"ID" : "26", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U96", "Parent" : "9"},
	{"ID" : "27", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U97", "Parent" : "9"},
	{"ID" : "28", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U98", "Parent" : "9"},
	{"ID" : "29", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U99", "Parent" : "9"},
	{"ID" : "30", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U100", "Parent" : "9"},
	{"ID" : "31", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U101", "Parent" : "9"},
	{"ID" : "32", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U102", "Parent" : "9"},
	{"ID" : "33", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U103", "Parent" : "9"},
	{"ID" : "34", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fsqrt_32ns_32ns_32_4_no_dsp_0_U104", "Parent" : "9"},
	{"ID" : "35", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.sparsemux_7_2_32_1_0_U105", "Parent" : "9"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333", "Parent" : "4", "Child" : ["37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64"],
		"CDFG" : "qrf_mm_or_mag_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read8", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read19", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "mag_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "use_mag", "Type" : "None", "Direction" : "I"},
			{"Name" : "extra_pass", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "37", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U114", "Parent" : "36"},
	{"ID" : "38", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U115", "Parent" : "36"},
	{"ID" : "39", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U116", "Parent" : "36"},
	{"ID" : "40", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U117", "Parent" : "36"},
	{"ID" : "41", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U118", "Parent" : "36"},
	{"ID" : "42", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U119", "Parent" : "36"},
	{"ID" : "43", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U120", "Parent" : "36"},
	{"ID" : "44", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U121", "Parent" : "36"},
	{"ID" : "45", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U122", "Parent" : "36"},
	{"ID" : "46", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U123", "Parent" : "36"},
	{"ID" : "47", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U124", "Parent" : "36"},
	{"ID" : "48", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U125", "Parent" : "36"},
	{"ID" : "49", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U126", "Parent" : "36"},
	{"ID" : "50", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U127", "Parent" : "36"},
	{"ID" : "51", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U128", "Parent" : "36"},
	{"ID" : "52", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U129", "Parent" : "36"},
	{"ID" : "53", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U130", "Parent" : "36"},
	{"ID" : "54", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U131", "Parent" : "36"},
	{"ID" : "55", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U132", "Parent" : "36"},
	{"ID" : "56", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U133", "Parent" : "36"},
	{"ID" : "57", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U134", "Parent" : "36"},
	{"ID" : "58", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "36"},
	{"ID" : "59", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "36"},
	{"ID" : "60", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "36"},
	{"ID" : "61", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "36"},
	{"ID" : "62", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U139", "Parent" : "36"},
	{"ID" : "63", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U140", "Parent" : "36"},
	{"ID" : "64", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U141", "Parent" : "36"},
	{"ID" : "65", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355", "Parent" : "4", "Child" : ["66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93"],
		"CDFG" : "qrf_mm_or_mag_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read8", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read19", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "mag_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "use_mag", "Type" : "None", "Direction" : "I"},
			{"Name" : "extra_pass", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "66", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U114", "Parent" : "65"},
	{"ID" : "67", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U115", "Parent" : "65"},
	{"ID" : "68", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U116", "Parent" : "65"},
	{"ID" : "69", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U117", "Parent" : "65"},
	{"ID" : "70", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U118", "Parent" : "65"},
	{"ID" : "71", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U119", "Parent" : "65"},
	{"ID" : "72", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U120", "Parent" : "65"},
	{"ID" : "73", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U121", "Parent" : "65"},
	{"ID" : "74", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U122", "Parent" : "65"},
	{"ID" : "75", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U123", "Parent" : "65"},
	{"ID" : "76", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U124", "Parent" : "65"},
	{"ID" : "77", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U125", "Parent" : "65"},
	{"ID" : "78", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U126", "Parent" : "65"},
	{"ID" : "79", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U127", "Parent" : "65"},
	{"ID" : "80", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U128", "Parent" : "65"},
	{"ID" : "81", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U129", "Parent" : "65"},
	{"ID" : "82", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U130", "Parent" : "65"},
	{"ID" : "83", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U131", "Parent" : "65"},
	{"ID" : "84", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U132", "Parent" : "65"},
	{"ID" : "85", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U133", "Parent" : "65"},
	{"ID" : "86", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U134", "Parent" : "65"},
	{"ID" : "87", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "65"},
	{"ID" : "88", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "65"},
	{"ID" : "89", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "65"},
	{"ID" : "90", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "65"},
	{"ID" : "91", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U139", "Parent" : "65"},
	{"ID" : "92", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U140", "Parent" : "65"},
	{"ID" : "93", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U141", "Parent" : "65"},
	{"ID" : "94", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387", "Parent" : "4", "Child" : ["95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122"],
		"CDFG" : "qrf_mm_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "95", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "94"},
	{"ID" : "96", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "94"},
	{"ID" : "97", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "94"},
	{"ID" : "98", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "94"},
	{"ID" : "99", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "94"},
	{"ID" : "100", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "94"},
	{"ID" : "101", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "94"},
	{"ID" : "102", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "94"},
	{"ID" : "103", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "94"},
	{"ID" : "104", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "94"},
	{"ID" : "105", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "94"},
	{"ID" : "106", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "94"},
	{"ID" : "107", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "94"},
	{"ID" : "108", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "94"},
	{"ID" : "109", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "94"},
	{"ID" : "110", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "94"},
	{"ID" : "111", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "94"},
	{"ID" : "112", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "94"},
	{"ID" : "113", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "94"},
	{"ID" : "114", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "94"},
	{"ID" : "115", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "94"},
	{"ID" : "116", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "94"},
	{"ID" : "117", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "94"},
	{"ID" : "118", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "94"},
	{"ID" : "119", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "94"},
	{"ID" : "120", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "94"},
	{"ID" : "121", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "94"},
	{"ID" : "122", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "94"},
	{"ID" : "123", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403", "Parent" : "4", "Child" : ["124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151"],
		"CDFG" : "qrf_mm_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "124", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "123"},
	{"ID" : "125", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "123"},
	{"ID" : "126", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "123"},
	{"ID" : "127", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "123"},
	{"ID" : "128", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "123"},
	{"ID" : "129", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "123"},
	{"ID" : "130", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "123"},
	{"ID" : "131", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "123"},
	{"ID" : "132", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "123"},
	{"ID" : "133", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "123"},
	{"ID" : "134", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "123"},
	{"ID" : "135", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "123"},
	{"ID" : "136", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "123"},
	{"ID" : "137", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "123"},
	{"ID" : "138", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "123"},
	{"ID" : "139", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "123"},
	{"ID" : "140", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "123"},
	{"ID" : "141", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "123"},
	{"ID" : "142", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "123"},
	{"ID" : "143", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "123"},
	{"ID" : "144", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "123"},
	{"ID" : "145", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "123"},
	{"ID" : "146", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "123"},
	{"ID" : "147", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "123"},
	{"ID" : "148", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "123"},
	{"ID" : "149", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "123"},
	{"ID" : "150", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "123"},
	{"ID" : "151", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "123"},
	{"ID" : "152", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419", "Parent" : "4", "Child" : ["153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180"],
		"CDFG" : "qrf_mm_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "153", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "152"},
	{"ID" : "154", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "152"},
	{"ID" : "155", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "152"},
	{"ID" : "156", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "152"},
	{"ID" : "157", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "152"},
	{"ID" : "158", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "152"},
	{"ID" : "159", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "152"},
	{"ID" : "160", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "152"},
	{"ID" : "161", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "152"},
	{"ID" : "162", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "152"},
	{"ID" : "163", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "152"},
	{"ID" : "164", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "152"},
	{"ID" : "165", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "152"},
	{"ID" : "166", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "152"},
	{"ID" : "167", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "152"},
	{"ID" : "168", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "152"},
	{"ID" : "169", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "152"},
	{"ID" : "170", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "152"},
	{"ID" : "171", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "152"},
	{"ID" : "172", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "152"},
	{"ID" : "173", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "152"},
	{"ID" : "174", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "152"},
	{"ID" : "175", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "152"},
	{"ID" : "176", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "152"},
	{"ID" : "177", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "152"},
	{"ID" : "178", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "152"},
	{"ID" : "179", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "152"},
	{"ID" : "180", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "152"},
	{"ID" : "181", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435", "Parent" : "4", "Child" : ["182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209"],
		"CDFG" : "qrf_mm_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "182", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "181"},
	{"ID" : "183", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "181"},
	{"ID" : "184", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "181"},
	{"ID" : "185", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "181"},
	{"ID" : "186", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "181"},
	{"ID" : "187", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "181"},
	{"ID" : "188", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "181"},
	{"ID" : "189", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "181"},
	{"ID" : "190", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "181"},
	{"ID" : "191", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "181"},
	{"ID" : "192", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "181"},
	{"ID" : "193", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "181"},
	{"ID" : "194", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "181"},
	{"ID" : "195", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "181"},
	{"ID" : "196", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "181"},
	{"ID" : "197", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "181"},
	{"ID" : "198", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "181"},
	{"ID" : "199", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "181"},
	{"ID" : "200", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "181"},
	{"ID" : "201", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "181"},
	{"ID" : "202", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "181"},
	{"ID" : "203", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "181"},
	{"ID" : "204", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "181"},
	{"ID" : "205", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "181"},
	{"ID" : "206", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "181"},
	{"ID" : "207", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "181"},
	{"ID" : "208", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "181"},
	{"ID" : "209", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "181"},
	{"ID" : "210", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_fifo_U", "Parent" : "4"},
	{"ID" : "211", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_1_fifo_U", "Parent" : "4"},
	{"ID" : "212", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_2_fifo_U", "Parent" : "4"},
	{"ID" : "213", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_0_fifo_U", "Parent" : "4"},
	{"ID" : "214", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_1_fifo_U", "Parent" : "4"},
	{"ID" : "215", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_2_fifo_U", "Parent" : "4"},
	{"ID" : "216", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_3_fifo_U", "Parent" : "4"},
	{"ID" : "217", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_4_fifo_U", "Parent" : "4"},
	{"ID" : "218", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66", "Parent" : "3", "Child" : ["219", "220", "221", "222", "223"],
		"CDFG" : "matrixMultiply",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "47",
		"VariableLatency" : "0", "ExactLatency" : "69", "EstimateLatencyMin" : "69", "EstimateLatencyMax" : "69",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlPort"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlPort"}]},
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_blk_n", "Type" : "RtlPort"}]}]},
	{"ID" : "219", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.A_re_U", "Parent" : "218"},
	{"ID" : "220", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.A_im_U", "Parent" : "218"},
	{"ID" : "221", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.B_re_U", "Parent" : "218"},
	{"ID" : "222", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.B_im_U", "Parent" : "218"},
	{"ID" : "223", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645", "Parent" : "218", "Child" : ["224", "225", "232", "239", "242"],
		"CDFG" : "matrixMultiplyAlt2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "32",
		"VariableLatency" : "0", "ExactLatency" : "38", "EstimateLatencyMin" : "38", "EstimateLatencyMax" : "38",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "224", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_re"}]},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "224", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_im"}]},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "224", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_re"}]},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "224", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_im"}]}]},
	{"ID" : "224", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Parent" : "223",
		"CDFG" : "GetMatrixElement_NoTranspose_4_4_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "Row", "Type" : "None", "Direction" : "I"},
			{"Name" : "Col", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "225", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44", "Parent" : "223", "Child" : ["226", "227", "228", "229", "230", "231"],
		"CDFG" : "operator_mul",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "2", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "2",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "226", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fsub_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "225"},
	{"ID" : "227", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fadd_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "225"},
	{"ID" : "228", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U217", "Parent" : "225"},
	{"ID" : "229", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U218", "Parent" : "225"},
	{"ID" : "230", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U219", "Parent" : "225"},
	{"ID" : "231", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U220", "Parent" : "225"},
	{"ID" : "232", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52", "Parent" : "223", "Child" : ["233", "234", "235", "236", "237", "238"],
		"CDFG" : "operator_mul",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "2", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "2",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "233", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fsub_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "232"},
	{"ID" : "234", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fadd_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "232"},
	{"ID" : "235", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U217", "Parent" : "232"},
	{"ID" : "236", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U218", "Parent" : "232"},
	{"ID" : "237", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U219", "Parent" : "232"},
	{"ID" : "238", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U220", "Parent" : "232"},
	{"ID" : "239", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60", "Parent" : "223", "Child" : ["240", "241"],
		"CDFG" : "operator_add",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "240", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60.fadd_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "239"},
	{"ID" : "241", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "239"},
	{"ID" : "242", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68", "Parent" : "223", "Child" : ["243", "244"],
		"CDFG" : "operator_add",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "243", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68.fadd_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "242"},
	{"ID" : "244", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "242"},
	{"ID" : "245", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.matrixQStrm_fifo_U", "Parent" : "3"},
	{"ID" : "246", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.matrixRStrm1_fifo_U", "Parent" : "3"},
	{"ID" : "247", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "248", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5_fu_50", "Parent" : "0", "Child" : ["249"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorEigvalsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_42_4_VITIS_LOOP_43_5", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "249", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5_fu_50.flow_control_loop_pipe_sequential_init_U", "Parent" : "248"},
	{"ID" : "250", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixTStrm_fifo_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	qr_iteration {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2 {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixTStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_31_3 {
		matrixTStrm {Type IO LastRead 15 FirstWrite -1}}
	qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s {
		matrixTStrm {Type I LastRead 15 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 169}
		matrixRStrm {Type O LastRead -1 FirstWrite 169}}
	qrf_givens_float_s {
		extra_pass {Type I LastRead 0 FirstWrite -1}
		a_re {Type I LastRead 0 FirstWrite -1}
		a_im {Type I LastRead 0 FirstWrite -1}
		b_re {Type I LastRead 0 FirstWrite -1}
		b_im {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_or_mag_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		p_read8 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		p_read19 {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}
		mag_re {Type I LastRead 0 FirstWrite -1}
		use_mag {Type I LastRead 0 FirstWrite -1}
		extra_pass {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_or_mag_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		p_read8 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		p_read19 {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}
		mag_re {Type I LastRead 0 FirstWrite -1}
		use_mag {Type I LastRead 0 FirstWrite -1}
		extra_pass {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}}
	matrixMultiply {
		matrixRStrm {Type I LastRead 15 FirstWrite -1}
		matrixQStrm {Type I LastRead 15 FirstWrite -1}
		matrixTStrm {Type O LastRead -1 FirstWrite 54}}
	matrixMultiplyAlt2 {
		A_re {Type I LastRead 0 FirstWrite -1}
		A_im {Type I LastRead 0 FirstWrite -1}
		B_re {Type I LastRead 0 FirstWrite -1}
		B_im {Type I LastRead 0 FirstWrite -1}}
	GetMatrixElement_NoTranspose_4_4_x_complex_float_s {
		A_re {Type I LastRead 0 FirstWrite -1}
		A_im {Type I LastRead 0 FirstWrite -1}
		Row {Type I LastRead 0 FirstWrite -1}
		Col {Type I LastRead 0 FirstWrite -1}}
	operator_mul {
		this_re_val {Type I LastRead 0 FirstWrite -1}
		this_im_val {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	operator_mul {
		this_re_val {Type I LastRead 0 FirstWrite -1}
		this_im_val {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	operator_add {
		this_re_val {Type I LastRead 0 FirstWrite -1}
		this_im_val {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	operator_add {
		this_re_val {Type I LastRead 0 FirstWrite -1}
		this_im_val {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5 {
		matrixTStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "45943", "Max" : "45943"}
	, {"Name" : "Interval", "Min" : "45943", "Max" : "45943"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixRStrm { ap_fifo {  { matrixRStrm_dout fifo_data_in 0 64 }  { matrixRStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixRStrm_fifo_cap fifo_update 0 5 }  { matrixRStrm_empty_n fifo_status 0 1 }  { matrixRStrm_read fifo_port_we 1 1 } } }
	vectorEigvalsStrm { ap_fifo {  { vectorEigvalsStrm_din fifo_data_in 1 64 }  { vectorEigvalsStrm_full_n fifo_status 0 1 }  { vectorEigvalsStrm_write fifo_port_we 1 1 } } }
}
