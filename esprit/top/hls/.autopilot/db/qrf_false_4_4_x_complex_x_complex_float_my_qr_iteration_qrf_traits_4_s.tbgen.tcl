set moduleName qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s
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
set C_modelName {qrf<false,4,4,x_complex,x_complex<float>,my_qr_iteration_qrf_traits<4>>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixTinStrm int 64 regular {fifo 0 volatile }  }
	{ matrixQStrm1 int 64 regular {fifo 1 volatile }  }
	{ matrixRStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixTinStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixQStrm1", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixRStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 23
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ start_full_n sc_in sc_logic 1 signal -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ start_out sc_out sc_logic 1 signal -1 } 
	{ start_write sc_out sc_logic 1 signal -1 } 
	{ matrixTinStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixTinStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixTinStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixQStrm1_din sc_out sc_lv 64 signal 1 } 
	{ matrixQStrm1_num_data_valid sc_in sc_lv 5 signal 1 } 
	{ matrixQStrm1_fifo_cap sc_in sc_lv 5 signal 1 } 
	{ matrixQStrm1_full_n sc_in sc_logic 1 signal 1 } 
	{ matrixQStrm1_write sc_out sc_logic 1 signal 1 } 
	{ matrixRStrm_din sc_out sc_lv 64 signal 2 } 
	{ matrixRStrm_num_data_valid sc_in sc_lv 5 signal 2 } 
	{ matrixRStrm_fifo_cap sc_in sc_lv 5 signal 2 } 
	{ matrixRStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ matrixRStrm_write sc_out sc_logic 1 signal 2 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "start_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_full_n", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "start_out", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_out", "role": "default" }} , 
 	{ "name": "start_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "start_write", "role": "default" }} , 
 	{ "name": "matrixTinStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "dout" }} , 
 	{ "name": "matrixTinStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "empty_n" }} , 
 	{ "name": "matrixTinStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "read" }} , 
 	{ "name": "matrixQStrm1_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixQStrm1", "role": "din" }} , 
 	{ "name": "matrixQStrm1_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixQStrm1", "role": "num_data_valid" }} , 
 	{ "name": "matrixQStrm1_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixQStrm1", "role": "fifo_cap" }} , 
 	{ "name": "matrixQStrm1_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm1", "role": "full_n" }} , 
 	{ "name": "matrixQStrm1_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm1", "role": "write" }} , 
 	{ "name": "matrixRStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "din" }} , 
 	{ "name": "matrixRStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixRStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixRStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "full_n" }} , 
 	{ "name": "matrixRStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "328", "EstimateLatencyMax" : "583",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "0", "Child" : ["2", "3", "4", "5", "6", "7", "9", "42", "65", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "327", "EstimateLatencyMax" : "582",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixQStrm1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_1_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "1"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "1"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "1"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "1"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Parent" : "1", "Child" : ["8"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "6", "EstimateLatencyMax" : "6",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "empty_50", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "col_copy_q_i", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "7"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Parent" : "1", "Child" : ["10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "47", "EstimateLatencyMax" : "48",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "sext_ln785", "Type" : "None", "Direction" : "I"},
			{"Name" : "add_ln785", "Type" : "None", "Direction" : "I"},
			{"Name" : "rotations_0", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_0_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "rotations_1", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "rotations_2", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "rotations_3", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_3_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "rotations_4", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_4_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "to_rot", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "to_rot_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "to_rot_1", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "to_rot_1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "to_rot_2", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "to_rot_2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1_U", "Parent" : "9"},
	{"ID" : "11", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1_U", "Parent" : "9"},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1_U", "Parent" : "9"},
	{"ID" : "13", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U292", "Parent" : "9"},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U293", "Parent" : "9"},
	{"ID" : "15", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U294", "Parent" : "9"},
	{"ID" : "16", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U295", "Parent" : "9"},
	{"ID" : "17", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U296", "Parent" : "9"},
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U297", "Parent" : "9"},
	{"ID" : "19", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U298", "Parent" : "9"},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U299", "Parent" : "9"},
	{"ID" : "21", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U300", "Parent" : "9"},
	{"ID" : "22", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U301", "Parent" : "9"},
	{"ID" : "23", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U302", "Parent" : "9"},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U303", "Parent" : "9"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U304", "Parent" : "9"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U305", "Parent" : "9"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U306", "Parent" : "9"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U307", "Parent" : "9"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U308", "Parent" : "9"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fsqrt_32ns_32ns_32_8_no_dsp_1_U309", "Parent" : "9"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.sparsemux_7_2_32_1_1_U310", "Parent" : "9"},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "9"},
	{"ID" : "33", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.frp_pipeline_valid_U", "Parent" : "9"},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_0_U", "Parent" : "9"},
	{"ID" : "35", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_1_U", "Parent" : "9"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_2_U", "Parent" : "9"},
	{"ID" : "37", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_3_U", "Parent" : "9"},
	{"ID" : "38", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_4_U", "Parent" : "9"},
	{"ID" : "39", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_1_U", "Parent" : "9"},
	{"ID" : "40", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_2_U", "Parent" : "9"},
	{"ID" : "41", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_U", "Parent" : "9"},
	{"ID" : "42", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268", "Parent" : "1", "Child" : ["43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "23", "EstimateLatencyMax" : "23",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "zext_ln842", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "zext_ln842_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "G_delay_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_11", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_11", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "rot_col", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_r", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter7", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter7", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "43", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U334", "Parent" : "42"},
	{"ID" : "44", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.faddfsub_32ns_32ns_32_4_full_dsp_1_U335", "Parent" : "42"},
	{"ID" : "45", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U336", "Parent" : "42"},
	{"ID" : "46", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fsub_32ns_32ns_32_4_full_dsp_1_U337", "Parent" : "42"},
	{"ID" : "47", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U338", "Parent" : "42"},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U339", "Parent" : "42"},
	{"ID" : "49", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U340", "Parent" : "42"},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U341", "Parent" : "42"},
	{"ID" : "51", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U342", "Parent" : "42"},
	{"ID" : "52", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U347", "Parent" : "42"},
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U348", "Parent" : "42"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U349", "Parent" : "42"},
	{"ID" : "55", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U350", "Parent" : "42"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U351", "Parent" : "42"},
	{"ID" : "57", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U352", "Parent" : "42"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U353", "Parent" : "42"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U354", "Parent" : "42"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U355", "Parent" : "42"},
	{"ID" : "61", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U356", "Parent" : "42"},
	{"ID" : "62", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U357", "Parent" : "42"},
	{"ID" : "63", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U358", "Parent" : "42"},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "42"},
	{"ID" : "65", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Parent" : "1", "Child" : ["66"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "6", "EstimateLatencyMax" : "6",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "zext_ln849", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "zext_ln862", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "col_assign_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "65"},
	{"ID" : "67", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U384", "Parent" : "1"},
	{"ID" : "68", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U385", "Parent" : "1"},
	{"ID" : "69", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U386", "Parent" : "1"},
	{"ID" : "70", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U387", "Parent" : "1"},
	{"ID" : "71", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U388", "Parent" : "1"},
	{"ID" : "72", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U389", "Parent" : "1"},
	{"ID" : "73", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U390", "Parent" : "1"},
	{"ID" : "74", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "1"},
	{"ID" : "75", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "1"},
	{"ID" : "76", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "1"},
	{"ID" : "77", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "1"},
	{"ID" : "78", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "1"},
	{"ID" : "79", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "1"},
	{"ID" : "80", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "1"},
	{"ID" : "81", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "1"}]}


set ArgLastReadFirstWriteLatency {
	qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1 {
		empty_50 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3 {
		sext_ln785 {Type I LastRead 0 FirstWrite -1}
		add_ln785 {Type I LastRead 0 FirstWrite -1}
		rotations_0 {Type O LastRead -1 FirstWrite 46}
		rotations_1 {Type O LastRead -1 FirstWrite 46}
		rotations_2 {Type O LastRead -1 FirstWrite 46}
		rotations_3 {Type O LastRead -1 FirstWrite 46}
		rotations_4 {Type O LastRead -1 FirstWrite 46}
		to_rot {Type O LastRead -1 FirstWrite 46}
		to_rot_1 {Type O LastRead -1 FirstWrite 46}
		to_rot_2 {Type O LastRead -1 FirstWrite 46}
		r_i_re {Type I LastRead 3 FirstWrite -1}
		r_i_im {Type I LastRead 3 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin {
		zext_ln842 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 13}
		zext_ln842_1 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 13}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_10 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_10 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_11 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_11 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_12 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_12 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 13}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2 {
		zext_ln849 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		zext_ln862 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "328", "Max" : "583"}
	, {"Name" : "Interval", "Min" : "328", "Max" : "583"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixTinStrm { ap_fifo {  { matrixTinStrm_dout fifo_data_in 0 64 }  { matrixTinStrm_empty_n fifo_status 0 1 }  { matrixTinStrm_read fifo_port_we 1 1 } } }
	matrixQStrm1 { ap_fifo {  { matrixQStrm1_din fifo_data_in 1 64 }  { matrixQStrm1_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixQStrm1_fifo_cap fifo_update 0 5 }  { matrixQStrm1_full_n fifo_status 0 1 }  { matrixQStrm1_write fifo_port_we 1 1 } } }
	matrixRStrm { ap_fifo {  { matrixRStrm_din fifo_data_in 1 64 }  { matrixRStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixRStrm_fifo_cap fifo_update 0 5 }  { matrixRStrm_full_n fifo_status 0 1 }  { matrixRStrm_write fifo_port_we 1 1 } } }
}
