set moduleName qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s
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
set C_modelName {qrf<false,3,3,x_complex,x_complex<float>,my_qr_iteration_qrf_traits<3>>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixTinStrm int 64 regular {fifo 0 volatile }  }
	{ matrixQStrm int 64 regular {fifo 1 volatile }  }
	{ matrixRStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixTinStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixQStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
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
	{ matrixQStrm_din sc_out sc_lv 64 signal 1 } 
	{ matrixQStrm_num_data_valid sc_in sc_lv 5 signal 1 } 
	{ matrixQStrm_fifo_cap sc_in sc_lv 5 signal 1 } 
	{ matrixQStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ matrixQStrm_write sc_out sc_logic 1 signal 1 } 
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
 	{ "name": "matrixQStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "din" }} , 
 	{ "name": "matrixQStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixQStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixQStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "full_n" }} , 
 	{ "name": "matrixQStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "write" }} , 
 	{ "name": "matrixRStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "din" }} , 
 	{ "name": "matrixRStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixRStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixRStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "full_n" }} , 
 	{ "name": "matrixRStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "254", "EstimateLatencyMax" : "346",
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
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "0", "Child" : ["2", "3", "4", "5", "6", "7", "9", "42", "65", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "253", "EstimateLatencyMax" : "345",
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
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_2_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "1"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "1"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "1"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "1"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Parent" : "1", "Child" : ["8"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "5", "EstimateLatencyMax" : "5",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "empty_51", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236.flow_control_loop_pipe_sequential_init_U", "Parent" : "7"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Parent" : "1", "Child" : ["10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "47", "EstimateLatencyMax" : "47",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "sext_ln785", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONFIG_BATCH_CNTS_2_load", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2_U", "Parent" : "9"},
	{"ID" : "11", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2_U", "Parent" : "9"},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2_U", "Parent" : "9"},
	{"ID" : "13", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U946", "Parent" : "9"},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U947", "Parent" : "9"},
	{"ID" : "15", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U948", "Parent" : "9"},
	{"ID" : "16", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U949", "Parent" : "9"},
	{"ID" : "17", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U950", "Parent" : "9"},
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U951", "Parent" : "9"},
	{"ID" : "19", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U952", "Parent" : "9"},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U953", "Parent" : "9"},
	{"ID" : "21", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U954", "Parent" : "9"},
	{"ID" : "22", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U955", "Parent" : "9"},
	{"ID" : "23", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U956", "Parent" : "9"},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U957", "Parent" : "9"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U958", "Parent" : "9"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U959", "Parent" : "9"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U960", "Parent" : "9"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U961", "Parent" : "9"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U962", "Parent" : "9"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fsqrt_32ns_32ns_32_8_no_dsp_1_U963", "Parent" : "9"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.sparsemux_7_2_32_1_1_U964", "Parent" : "9"},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.flow_control_loop_pipe_sequential_init_U", "Parent" : "9"},
	{"ID" : "33", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.frp_pipeline_valid_U", "Parent" : "9"},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_0_U", "Parent" : "9"},
	{"ID" : "35", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_1_U", "Parent" : "9"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_2_U", "Parent" : "9"},
	{"ID" : "37", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_3_U", "Parent" : "9"},
	{"ID" : "38", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_4_U", "Parent" : "9"},
	{"ID" : "39", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_1_U", "Parent" : "9"},
	{"ID" : "40", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_2_U", "Parent" : "9"},
	{"ID" : "41", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_U", "Parent" : "9"},
	{"ID" : "42", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273", "Parent" : "1", "Child" : ["43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "21", "EstimateLatencyMax" : "21",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mul_ln842", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "mul_ln842_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "G_delay_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_16", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_16", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_17", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_17", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_18", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_18", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "rot_col", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_r", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter7", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter7", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "43", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U982", "Parent" : "42"},
	{"ID" : "44", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.faddfsub_32ns_32ns_32_4_full_dsp_1_U983", "Parent" : "42"},
	{"ID" : "45", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U984", "Parent" : "42"},
	{"ID" : "46", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fsub_32ns_32ns_32_4_full_dsp_1_U985", "Parent" : "42"},
	{"ID" : "47", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U986", "Parent" : "42"},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U987", "Parent" : "42"},
	{"ID" : "49", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U988", "Parent" : "42"},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U989", "Parent" : "42"},
	{"ID" : "51", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U990", "Parent" : "42"},
	{"ID" : "52", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U995", "Parent" : "42"},
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U996", "Parent" : "42"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U997", "Parent" : "42"},
	{"ID" : "55", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U998", "Parent" : "42"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U999", "Parent" : "42"},
	{"ID" : "57", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1000", "Parent" : "42"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1001", "Parent" : "42"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1002", "Parent" : "42"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1003", "Parent" : "42"},
	{"ID" : "61", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1004", "Parent" : "42"},
	{"ID" : "62", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1005", "Parent" : "42"},
	{"ID" : "63", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1006", "Parent" : "42"},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "42"},
	{"ID" : "65", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Parent" : "1", "Child" : ["66"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "5", "EstimateLatencyMax" : "5",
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
			{"Name" : "mul_ln862", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "col_assign_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.flow_control_loop_pipe_sequential_init_U", "Parent" : "65"},
	{"ID" : "67", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1032", "Parent" : "1"},
	{"ID" : "68", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1033", "Parent" : "1"},
	{"ID" : "69", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1034", "Parent" : "1"},
	{"ID" : "70", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1035", "Parent" : "1"},
	{"ID" : "71", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1036", "Parent" : "1"},
	{"ID" : "72", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1037", "Parent" : "1"},
	{"ID" : "73", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1038", "Parent" : "1"},
	{"ID" : "74", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "1"},
	{"ID" : "75", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "1"},
	{"ID" : "76", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "1"},
	{"ID" : "77", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "1"},
	{"ID" : "78", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "1"},
	{"ID" : "79", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "1"},
	{"ID" : "80", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "1"},
	{"ID" : "81", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "1"}]}


set ArgLastReadFirstWriteLatency {
	qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1 {
		empty_51 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3 {
		sext_ln785 {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_2_load {Type I LastRead 0 FirstWrite -1}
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
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin {
		mul_ln842 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 13}
		mul_ln842_2 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 13}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_16 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_16 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_17 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_17 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_18 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_18 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 13}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2 {
		zext_ln849 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		mul_ln862 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "254", "Max" : "346"}
	, {"Name" : "Interval", "Min" : "254", "Max" : "346"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixTinStrm { ap_fifo {  { matrixTinStrm_dout fifo_data_in 0 64 }  { matrixTinStrm_empty_n fifo_status 0 1 }  { matrixTinStrm_read fifo_port_we 1 1 } } }
	matrixQStrm { ap_fifo {  { matrixQStrm_din fifo_data_in 1 64 }  { matrixQStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixQStrm_fifo_cap fifo_update 0 5 }  { matrixQStrm_full_n fifo_status 0 1 }  { matrixQStrm_write fifo_port_we 1 1 } } }
	matrixRStrm { ap_fifo {  { matrixRStrm_din fifo_data_in 1 64 }  { matrixRStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixRStrm_fifo_cap fifo_update 0 5 }  { matrixRStrm_full_n fifo_status 0 1 }  { matrixRStrm_write fifo_port_we 1 1 } } }
}
