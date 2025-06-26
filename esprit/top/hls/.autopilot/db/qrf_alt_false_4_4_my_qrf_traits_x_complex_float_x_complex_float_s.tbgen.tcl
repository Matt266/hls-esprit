set moduleName qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type function
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set C_modelName {qrf_alt<false, 4, 4, my_qrf_traits, x_complex<float>, x_complex<float> >}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixTStrm int 64 regular {fifo 0 volatile }  }
	{ matrixQStrm int 64 regular {fifo 1 volatile }  }
	{ matrixRStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixTStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixQStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixRStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 19
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ ap_ce sc_in sc_logic 1 ce -1 } 
	{ matrixTStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixTStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixTStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixQStrm_din sc_out sc_lv 64 signal 1 } 
	{ matrixQStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ matrixQStrm_write sc_out sc_logic 1 signal 1 } 
	{ matrixRStrm_din sc_out sc_lv 64 signal 2 } 
	{ matrixRStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ matrixRStrm_write sc_out sc_logic 1 signal 2 } 
	{ matrixTStrm_blk_n sc_out sc_logic 1 signal -1 } 
	{ matrixQStrm_blk_n sc_out sc_logic 1 signal -1 } 
	{ matrixRStrm_blk_n sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "ap_ce", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "ce", "bundle":{"name": "ap_ce", "role": "default" }} , 
 	{ "name": "matrixTStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "dout" }} , 
 	{ "name": "matrixTStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "empty_n" }} , 
 	{ "name": "matrixTStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTStrm", "role": "read" }} , 
 	{ "name": "matrixQStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "din" }} , 
 	{ "name": "matrixQStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "full_n" }} , 
 	{ "name": "matrixQStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "write" }} , 
 	{ "name": "matrixRStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "din" }} , 
 	{ "name": "matrixRStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "full_n" }} , 
 	{ "name": "matrixRStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "write" }} , 
 	{ "name": "matrixTStrm_blk_n", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTStrm_blk_n", "role": "default" }} , 
 	{ "name": "matrixQStrm_blk_n", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm_blk_n", "role": "default" }} , 
 	{ "name": "matrixRStrm_blk_n", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm_blk_n", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "32", "61", "90", "119", "148", "177", "206", "207", "208", "209", "210", "211", "212", "213"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.q_i_re_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.q_i_im_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.r_i_re_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.r_i_im_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316", "Parent" : "0", "Child" : ["6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31"],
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
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U80", "Parent" : "5"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U81", "Parent" : "5"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U82", "Parent" : "5"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U83", "Parent" : "5"},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U84", "Parent" : "5"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U85", "Parent" : "5"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U86", "Parent" : "5"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U87", "Parent" : "5"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U88", "Parent" : "5"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U89", "Parent" : "5"},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U90", "Parent" : "5"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U91", "Parent" : "5"},
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U92", "Parent" : "5"},
	{"ID" : "19", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U93", "Parent" : "5"},
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U94", "Parent" : "5"},
	{"ID" : "21", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U95", "Parent" : "5"},
	{"ID" : "22", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U96", "Parent" : "5"},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U97", "Parent" : "5"},
	{"ID" : "24", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U98", "Parent" : "5"},
	{"ID" : "25", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U99", "Parent" : "5"},
	{"ID" : "26", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U100", "Parent" : "5"},
	{"ID" : "27", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U101", "Parent" : "5"},
	{"ID" : "28", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U102", "Parent" : "5"},
	{"ID" : "29", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U103", "Parent" : "5"},
	{"ID" : "30", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.fsqrt_32ns_32ns_32_4_no_dsp_0_U104", "Parent" : "5"},
	{"ID" : "31", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_givens_float_s_fu_2316.sparsemux_7_2_32_1_0_U105", "Parent" : "5"},
	{"ID" : "32", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333", "Parent" : "0", "Child" : ["33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60"],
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
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U114", "Parent" : "32"},
	{"ID" : "34", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U115", "Parent" : "32"},
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U116", "Parent" : "32"},
	{"ID" : "36", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U117", "Parent" : "32"},
	{"ID" : "37", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U118", "Parent" : "32"},
	{"ID" : "38", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U119", "Parent" : "32"},
	{"ID" : "39", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U120", "Parent" : "32"},
	{"ID" : "40", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U121", "Parent" : "32"},
	{"ID" : "41", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U122", "Parent" : "32"},
	{"ID" : "42", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U123", "Parent" : "32"},
	{"ID" : "43", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U124", "Parent" : "32"},
	{"ID" : "44", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U125", "Parent" : "32"},
	{"ID" : "45", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U126", "Parent" : "32"},
	{"ID" : "46", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U127", "Parent" : "32"},
	{"ID" : "47", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U128", "Parent" : "32"},
	{"ID" : "48", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U129", "Parent" : "32"},
	{"ID" : "49", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U130", "Parent" : "32"},
	{"ID" : "50", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U131", "Parent" : "32"},
	{"ID" : "51", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U132", "Parent" : "32"},
	{"ID" : "52", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U133", "Parent" : "32"},
	{"ID" : "53", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U134", "Parent" : "32"},
	{"ID" : "54", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "32"},
	{"ID" : "55", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "32"},
	{"ID" : "56", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "32"},
	{"ID" : "57", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "32"},
	{"ID" : "58", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U139", "Parent" : "32"},
	{"ID" : "59", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U140", "Parent" : "32"},
	{"ID" : "60", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U141", "Parent" : "32"},
	{"ID" : "61", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355", "Parent" : "0", "Child" : ["62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89"],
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
	{"ID" : "62", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U114", "Parent" : "61"},
	{"ID" : "63", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U115", "Parent" : "61"},
	{"ID" : "64", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U116", "Parent" : "61"},
	{"ID" : "65", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U117", "Parent" : "61"},
	{"ID" : "66", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U118", "Parent" : "61"},
	{"ID" : "67", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U119", "Parent" : "61"},
	{"ID" : "68", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U120", "Parent" : "61"},
	{"ID" : "69", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U121", "Parent" : "61"},
	{"ID" : "70", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U122", "Parent" : "61"},
	{"ID" : "71", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U123", "Parent" : "61"},
	{"ID" : "72", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U124", "Parent" : "61"},
	{"ID" : "73", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U125", "Parent" : "61"},
	{"ID" : "74", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U126", "Parent" : "61"},
	{"ID" : "75", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U127", "Parent" : "61"},
	{"ID" : "76", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U128", "Parent" : "61"},
	{"ID" : "77", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U129", "Parent" : "61"},
	{"ID" : "78", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U130", "Parent" : "61"},
	{"ID" : "79", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U131", "Parent" : "61"},
	{"ID" : "80", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U132", "Parent" : "61"},
	{"ID" : "81", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U133", "Parent" : "61"},
	{"ID" : "82", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U134", "Parent" : "61"},
	{"ID" : "83", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "61"},
	{"ID" : "84", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "61"},
	{"ID" : "85", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "61"},
	{"ID" : "86", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "61"},
	{"ID" : "87", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U139", "Parent" : "61"},
	{"ID" : "88", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U140", "Parent" : "61"},
	{"ID" : "89", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U141", "Parent" : "61"},
	{"ID" : "90", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387", "Parent" : "0", "Child" : ["91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118"],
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
	{"ID" : "91", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "90"},
	{"ID" : "92", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "90"},
	{"ID" : "93", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "90"},
	{"ID" : "94", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "90"},
	{"ID" : "95", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "90"},
	{"ID" : "96", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "90"},
	{"ID" : "97", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "90"},
	{"ID" : "98", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "90"},
	{"ID" : "99", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "90"},
	{"ID" : "100", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "90"},
	{"ID" : "101", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "90"},
	{"ID" : "102", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "90"},
	{"ID" : "103", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "90"},
	{"ID" : "104", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "90"},
	{"ID" : "105", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "90"},
	{"ID" : "106", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "90"},
	{"ID" : "107", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "90"},
	{"ID" : "108", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "90"},
	{"ID" : "109", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "90"},
	{"ID" : "110", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "90"},
	{"ID" : "111", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "90"},
	{"ID" : "112", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "90"},
	{"ID" : "113", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "90"},
	{"ID" : "114", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "90"},
	{"ID" : "115", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "90"},
	{"ID" : "116", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "90"},
	{"ID" : "117", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "90"},
	{"ID" : "118", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "90"},
	{"ID" : "119", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403", "Parent" : "0", "Child" : ["120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147"],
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
	{"ID" : "120", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "119"},
	{"ID" : "121", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "119"},
	{"ID" : "122", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "119"},
	{"ID" : "123", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "119"},
	{"ID" : "124", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "119"},
	{"ID" : "125", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "119"},
	{"ID" : "126", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "119"},
	{"ID" : "127", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "119"},
	{"ID" : "128", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "119"},
	{"ID" : "129", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "119"},
	{"ID" : "130", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "119"},
	{"ID" : "131", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "119"},
	{"ID" : "132", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "119"},
	{"ID" : "133", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "119"},
	{"ID" : "134", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "119"},
	{"ID" : "135", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "119"},
	{"ID" : "136", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "119"},
	{"ID" : "137", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "119"},
	{"ID" : "138", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "119"},
	{"ID" : "139", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "119"},
	{"ID" : "140", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "119"},
	{"ID" : "141", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "119"},
	{"ID" : "142", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "119"},
	{"ID" : "143", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "119"},
	{"ID" : "144", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "119"},
	{"ID" : "145", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "119"},
	{"ID" : "146", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "119"},
	{"ID" : "147", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "119"},
	{"ID" : "148", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419", "Parent" : "0", "Child" : ["149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176"],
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
	{"ID" : "149", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "148"},
	{"ID" : "150", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "148"},
	{"ID" : "151", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "148"},
	{"ID" : "152", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "148"},
	{"ID" : "153", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "148"},
	{"ID" : "154", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "148"},
	{"ID" : "155", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "148"},
	{"ID" : "156", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "148"},
	{"ID" : "157", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "148"},
	{"ID" : "158", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "148"},
	{"ID" : "159", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "148"},
	{"ID" : "160", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "148"},
	{"ID" : "161", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "148"},
	{"ID" : "162", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "148"},
	{"ID" : "163", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "148"},
	{"ID" : "164", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "148"},
	{"ID" : "165", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "148"},
	{"ID" : "166", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "148"},
	{"ID" : "167", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "148"},
	{"ID" : "168", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "148"},
	{"ID" : "169", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "148"},
	{"ID" : "170", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "148"},
	{"ID" : "171", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "148"},
	{"ID" : "172", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "148"},
	{"ID" : "173", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "148"},
	{"ID" : "174", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "148"},
	{"ID" : "175", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "148"},
	{"ID" : "176", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "148"},
	{"ID" : "177", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435", "Parent" : "0", "Child" : ["178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205"],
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
	{"ID" : "178", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "177"},
	{"ID" : "179", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "177"},
	{"ID" : "180", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "177"},
	{"ID" : "181", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "177"},
	{"ID" : "182", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "177"},
	{"ID" : "183", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "177"},
	{"ID" : "184", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "177"},
	{"ID" : "185", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "177"},
	{"ID" : "186", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "177"},
	{"ID" : "187", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "177"},
	{"ID" : "188", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "177"},
	{"ID" : "189", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "177"},
	{"ID" : "190", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "177"},
	{"ID" : "191", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "177"},
	{"ID" : "192", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "177"},
	{"ID" : "193", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "177"},
	{"ID" : "194", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "177"},
	{"ID" : "195", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "177"},
	{"ID" : "196", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "177"},
	{"ID" : "197", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "177"},
	{"ID" : "198", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "177"},
	{"ID" : "199", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "177"},
	{"ID" : "200", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "177"},
	{"ID" : "201", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "177"},
	{"ID" : "202", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "177"},
	{"ID" : "203", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "177"},
	{"ID" : "204", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "177"},
	{"ID" : "205", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "177"},
	{"ID" : "206", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.to_rot_fifo_U", "Parent" : "0"},
	{"ID" : "207", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.to_rot_1_fifo_U", "Parent" : "0"},
	{"ID" : "208", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.to_rot_2_fifo_U", "Parent" : "0"},
	{"ID" : "209", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.rotations_0_fifo_U", "Parent" : "0"},
	{"ID" : "210", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.rotations_1_fifo_U", "Parent" : "0"},
	{"ID" : "211", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.rotations_2_fifo_U", "Parent" : "0"},
	{"ID" : "212", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.rotations_3_fifo_U", "Parent" : "0"},
	{"ID" : "213", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.rotations_4_fifo_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		b_im_read {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "184", "Max" : "184"}
	, {"Name" : "Interval", "Min" : "165", "Max" : "165"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	matrixTStrm { ap_fifo {  { matrixTStrm_dout fifo_data_in 0 64 }  { matrixTStrm_empty_n fifo_status 0 1 }  { matrixTStrm_read fifo_port_we 1 1 } } }
	matrixQStrm { ap_fifo {  { matrixQStrm_din fifo_data_in 1 64 }  { matrixQStrm_full_n fifo_status 0 1 }  { matrixQStrm_write fifo_port_we 1 1 } } }
	matrixRStrm { ap_fifo {  { matrixRStrm_din fifo_data_in 1 64 }  { matrixRStrm_full_n fifo_status 0 1 }  { matrixRStrm_write fifo_port_we 1 1 } } }
}
