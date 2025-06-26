set moduleName qr_iteration_Pipeline_VITIS_LOOP_31_3
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set C_modelName {qr_iteration_Pipeline_VITIS_LOOP_31_3}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixTStrm int 64 regular {fifo 2 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixTStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READWRITE"} ]}
# RTL Port declarations: 
set portNum 12
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixTStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixTStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixTStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixTStrm_din sc_out sc_lv 64 signal 0 } 
	{ matrixTStrm_full_n sc_in sc_logic 1 signal 0 } 
	{ matrixTStrm_write sc_out sc_logic 1 signal 0 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixTStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "dout" }} , 
 	{ "name": "matrixTStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "empty_n" }} , 
 	{ "name": "matrixTStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "read" }} , 
 	{ "name": "matrixTStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "din" }} , 
 	{ "name": "matrixTStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "full_n" }} , 
 	{ "name": "matrixTStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "215", "242", "243", "244"],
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
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "Port" : "matrixTStrm", "Inst_start_state" : "2", "Inst_end_state" : "186"},
					{"ID" : "215", "SubInstance" : "grp_matrixMultiply_fu_66", "Port" : "matrixTStrm", "Inst_start_state" : "187", "Inst_end_state" : "256"}]}],
		"SubInstanceBlock" : [
			{"SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "SubBlockPort" : ["matrixTStrm_blk_n", "matrixQStrm_blk_n", "matrixRStrm_blk_n"]},
			{"SubInstance" : "grp_matrixMultiply_fu_66", "SubBlockPort" : ["matrixRStrm_blk_n", "matrixQStrm_blk_n", "matrixTStrm_blk_n"]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_31_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "255", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "Parent" : "0", "Child" : ["2", "3", "4", "5", "6", "33", "62", "91", "120", "149", "178", "207", "208", "209", "210", "211", "212", "213", "214"],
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
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.q_i_re_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.q_i_im_U", "Parent" : "1"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.r_i_re_U", "Parent" : "1"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.r_i_im_U", "Parent" : "1"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316", "Parent" : "1", "Child" : ["7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32"],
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
	{"ID" : "7", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U80", "Parent" : "6"},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U81", "Parent" : "6"},
	{"ID" : "9", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U82", "Parent" : "6"},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U83", "Parent" : "6"},
	{"ID" : "11", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U84", "Parent" : "6"},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U85", "Parent" : "6"},
	{"ID" : "13", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U86", "Parent" : "6"},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U87", "Parent" : "6"},
	{"ID" : "15", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U88", "Parent" : "6"},
	{"ID" : "16", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U89", "Parent" : "6"},
	{"ID" : "17", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U90", "Parent" : "6"},
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U91", "Parent" : "6"},
	{"ID" : "19", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U92", "Parent" : "6"},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U93", "Parent" : "6"},
	{"ID" : "21", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U94", "Parent" : "6"},
	{"ID" : "22", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U95", "Parent" : "6"},
	{"ID" : "23", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U96", "Parent" : "6"},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U97", "Parent" : "6"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U98", "Parent" : "6"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U99", "Parent" : "6"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U100", "Parent" : "6"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U101", "Parent" : "6"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U102", "Parent" : "6"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U103", "Parent" : "6"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fsqrt_32ns_32ns_32_4_no_dsp_0_U104", "Parent" : "6"},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.sparsemux_7_2_32_1_0_U105", "Parent" : "6"},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333", "Parent" : "1", "Child" : ["34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61"],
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
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U114", "Parent" : "33"},
	{"ID" : "35", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U115", "Parent" : "33"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U116", "Parent" : "33"},
	{"ID" : "37", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U117", "Parent" : "33"},
	{"ID" : "38", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U118", "Parent" : "33"},
	{"ID" : "39", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U119", "Parent" : "33"},
	{"ID" : "40", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U120", "Parent" : "33"},
	{"ID" : "41", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U121", "Parent" : "33"},
	{"ID" : "42", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U122", "Parent" : "33"},
	{"ID" : "43", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U123", "Parent" : "33"},
	{"ID" : "44", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U124", "Parent" : "33"},
	{"ID" : "45", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U125", "Parent" : "33"},
	{"ID" : "46", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U126", "Parent" : "33"},
	{"ID" : "47", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U127", "Parent" : "33"},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U128", "Parent" : "33"},
	{"ID" : "49", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U129", "Parent" : "33"},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U130", "Parent" : "33"},
	{"ID" : "51", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U131", "Parent" : "33"},
	{"ID" : "52", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U132", "Parent" : "33"},
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U133", "Parent" : "33"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U134", "Parent" : "33"},
	{"ID" : "55", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "33"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "33"},
	{"ID" : "57", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "33"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "33"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U139", "Parent" : "33"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U140", "Parent" : "33"},
	{"ID" : "61", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U141", "Parent" : "33"},
	{"ID" : "62", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355", "Parent" : "1", "Child" : ["63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90"],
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
	{"ID" : "63", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U114", "Parent" : "62"},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U115", "Parent" : "62"},
	{"ID" : "65", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U116", "Parent" : "62"},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U117", "Parent" : "62"},
	{"ID" : "67", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U118", "Parent" : "62"},
	{"ID" : "68", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U119", "Parent" : "62"},
	{"ID" : "69", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U120", "Parent" : "62"},
	{"ID" : "70", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U121", "Parent" : "62"},
	{"ID" : "71", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U122", "Parent" : "62"},
	{"ID" : "72", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U123", "Parent" : "62"},
	{"ID" : "73", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U124", "Parent" : "62"},
	{"ID" : "74", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U125", "Parent" : "62"},
	{"ID" : "75", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U126", "Parent" : "62"},
	{"ID" : "76", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U127", "Parent" : "62"},
	{"ID" : "77", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U128", "Parent" : "62"},
	{"ID" : "78", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U129", "Parent" : "62"},
	{"ID" : "79", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U130", "Parent" : "62"},
	{"ID" : "80", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U131", "Parent" : "62"},
	{"ID" : "81", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U132", "Parent" : "62"},
	{"ID" : "82", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U133", "Parent" : "62"},
	{"ID" : "83", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U134", "Parent" : "62"},
	{"ID" : "84", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "62"},
	{"ID" : "85", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "62"},
	{"ID" : "86", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "62"},
	{"ID" : "87", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "62"},
	{"ID" : "88", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U139", "Parent" : "62"},
	{"ID" : "89", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U140", "Parent" : "62"},
	{"ID" : "90", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U141", "Parent" : "62"},
	{"ID" : "91", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387", "Parent" : "1", "Child" : ["92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119"],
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
	{"ID" : "92", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "91"},
	{"ID" : "93", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "91"},
	{"ID" : "94", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "91"},
	{"ID" : "95", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "91"},
	{"ID" : "96", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "91"},
	{"ID" : "97", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "91"},
	{"ID" : "98", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "91"},
	{"ID" : "99", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "91"},
	{"ID" : "100", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "91"},
	{"ID" : "101", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "91"},
	{"ID" : "102", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "91"},
	{"ID" : "103", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "91"},
	{"ID" : "104", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "91"},
	{"ID" : "105", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "91"},
	{"ID" : "106", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "91"},
	{"ID" : "107", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "91"},
	{"ID" : "108", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "91"},
	{"ID" : "109", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "91"},
	{"ID" : "110", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "91"},
	{"ID" : "111", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "91"},
	{"ID" : "112", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "91"},
	{"ID" : "113", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "91"},
	{"ID" : "114", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "91"},
	{"ID" : "115", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "91"},
	{"ID" : "116", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "91"},
	{"ID" : "117", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "91"},
	{"ID" : "118", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "91"},
	{"ID" : "119", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "91"},
	{"ID" : "120", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403", "Parent" : "1", "Child" : ["121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148"],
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
	{"ID" : "121", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "120"},
	{"ID" : "122", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "120"},
	{"ID" : "123", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "120"},
	{"ID" : "124", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "120"},
	{"ID" : "125", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "120"},
	{"ID" : "126", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "120"},
	{"ID" : "127", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "120"},
	{"ID" : "128", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "120"},
	{"ID" : "129", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "120"},
	{"ID" : "130", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "120"},
	{"ID" : "131", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "120"},
	{"ID" : "132", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "120"},
	{"ID" : "133", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "120"},
	{"ID" : "134", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "120"},
	{"ID" : "135", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "120"},
	{"ID" : "136", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "120"},
	{"ID" : "137", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "120"},
	{"ID" : "138", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "120"},
	{"ID" : "139", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "120"},
	{"ID" : "140", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "120"},
	{"ID" : "141", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "120"},
	{"ID" : "142", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "120"},
	{"ID" : "143", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "120"},
	{"ID" : "144", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "120"},
	{"ID" : "145", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "120"},
	{"ID" : "146", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "120"},
	{"ID" : "147", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "120"},
	{"ID" : "148", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "120"},
	{"ID" : "149", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419", "Parent" : "1", "Child" : ["150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177"],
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
	{"ID" : "150", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "149"},
	{"ID" : "151", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "149"},
	{"ID" : "152", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "149"},
	{"ID" : "153", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "149"},
	{"ID" : "154", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "149"},
	{"ID" : "155", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "149"},
	{"ID" : "156", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "149"},
	{"ID" : "157", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "149"},
	{"ID" : "158", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "149"},
	{"ID" : "159", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "149"},
	{"ID" : "160", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "149"},
	{"ID" : "161", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "149"},
	{"ID" : "162", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "149"},
	{"ID" : "163", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "149"},
	{"ID" : "164", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "149"},
	{"ID" : "165", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "149"},
	{"ID" : "166", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "149"},
	{"ID" : "167", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "149"},
	{"ID" : "168", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "149"},
	{"ID" : "169", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "149"},
	{"ID" : "170", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "149"},
	{"ID" : "171", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "149"},
	{"ID" : "172", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "149"},
	{"ID" : "173", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "149"},
	{"ID" : "174", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "149"},
	{"ID" : "175", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "149"},
	{"ID" : "176", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "149"},
	{"ID" : "177", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "149"},
	{"ID" : "178", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435", "Parent" : "1", "Child" : ["179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206"],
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
	{"ID" : "179", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "178"},
	{"ID" : "180", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "178"},
	{"ID" : "181", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "178"},
	{"ID" : "182", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "178"},
	{"ID" : "183", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "178"},
	{"ID" : "184", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "178"},
	{"ID" : "185", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "178"},
	{"ID" : "186", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "178"},
	{"ID" : "187", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "178"},
	{"ID" : "188", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "178"},
	{"ID" : "189", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "178"},
	{"ID" : "190", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "178"},
	{"ID" : "191", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "178"},
	{"ID" : "192", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "178"},
	{"ID" : "193", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "178"},
	{"ID" : "194", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "178"},
	{"ID" : "195", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "178"},
	{"ID" : "196", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "178"},
	{"ID" : "197", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "178"},
	{"ID" : "198", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "178"},
	{"ID" : "199", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "178"},
	{"ID" : "200", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "178"},
	{"ID" : "201", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "178"},
	{"ID" : "202", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "178"},
	{"ID" : "203", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "178"},
	{"ID" : "204", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "178"},
	{"ID" : "205", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "178"},
	{"ID" : "206", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "178"},
	{"ID" : "207", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_fifo_U", "Parent" : "1"},
	{"ID" : "208", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_1_fifo_U", "Parent" : "1"},
	{"ID" : "209", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_2_fifo_U", "Parent" : "1"},
	{"ID" : "210", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_0_fifo_U", "Parent" : "1"},
	{"ID" : "211", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_1_fifo_U", "Parent" : "1"},
	{"ID" : "212", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_2_fifo_U", "Parent" : "1"},
	{"ID" : "213", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_3_fifo_U", "Parent" : "1"},
	{"ID" : "214", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_4_fifo_U", "Parent" : "1"},
	{"ID" : "215", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66", "Parent" : "0", "Child" : ["216", "217", "218", "219", "220"],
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
	{"ID" : "216", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.A_re_U", "Parent" : "215"},
	{"ID" : "217", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.A_im_U", "Parent" : "215"},
	{"ID" : "218", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.B_re_U", "Parent" : "215"},
	{"ID" : "219", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.B_im_U", "Parent" : "215"},
	{"ID" : "220", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645", "Parent" : "215", "Child" : ["221", "222", "229", "236", "239"],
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
					{"ID" : "221", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_re"}]},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "221", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_im"}]},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "221", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_re"}]},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "221", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_im"}]}]},
	{"ID" : "221", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Parent" : "220",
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
	{"ID" : "222", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44", "Parent" : "220", "Child" : ["223", "224", "225", "226", "227", "228"],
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
	{"ID" : "223", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fsub_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "222"},
	{"ID" : "224", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fadd_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "222"},
	{"ID" : "225", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U217", "Parent" : "222"},
	{"ID" : "226", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U218", "Parent" : "222"},
	{"ID" : "227", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U219", "Parent" : "222"},
	{"ID" : "228", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U220", "Parent" : "222"},
	{"ID" : "229", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52", "Parent" : "220", "Child" : ["230", "231", "232", "233", "234", "235"],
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
	{"ID" : "230", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fsub_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "229"},
	{"ID" : "231", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fadd_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "229"},
	{"ID" : "232", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U217", "Parent" : "229"},
	{"ID" : "233", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U218", "Parent" : "229"},
	{"ID" : "234", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U219", "Parent" : "229"},
	{"ID" : "235", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U220", "Parent" : "229"},
	{"ID" : "236", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60", "Parent" : "220", "Child" : ["237", "238"],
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
	{"ID" : "237", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60.fadd_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "236"},
	{"ID" : "238", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "236"},
	{"ID" : "239", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68", "Parent" : "220", "Child" : ["240", "241"],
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
	{"ID" : "240", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68.fadd_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "239"},
	{"ID" : "241", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "239"},
	{"ID" : "242", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixQStrm_fifo_U", "Parent" : "0"},
	{"ID" : "243", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixRStrm1_fifo_U", "Parent" : "0"},
	{"ID" : "244", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "45902", "Max" : "45902"}
	, {"Name" : "Interval", "Min" : "45902", "Max" : "45902"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	matrixTStrm { ap_fifo {  { matrixTStrm_dout fifo_data_in 0 64 }  { matrixTStrm_empty_n fifo_status 0 1 }  { matrixTStrm_read fifo_port_we 1 1 }  { matrixTStrm_din fifo_data_in 1 64 }  { matrixTStrm_full_n fifo_status 0 1 }  { matrixTStrm_write fifo_port_we 1 1 } } }
}
