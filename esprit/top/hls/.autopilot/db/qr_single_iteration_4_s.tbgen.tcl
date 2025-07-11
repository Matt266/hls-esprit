set moduleName qr_single_iteration_4_s
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type dataflow
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set C_modelName {qr_single_iteration<4>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixTinStrm int 64 regular {fifo 0 volatile }  }
	{ matrixToutStrm int 64 regular {fifo 1 volatile }  }
	{ matrixUinStrm int 64 regular {fifo 0 volatile }  }
	{ matrixUoutStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixTinStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixToutStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixUinStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixUoutStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 19
set portList { 
	{ matrixTinStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixTinStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixTinStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixToutStrm_din sc_out sc_lv 64 signal 1 } 
	{ matrixToutStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ matrixToutStrm_write sc_out sc_logic 1 signal 1 } 
	{ matrixUinStrm_dout sc_in sc_lv 64 signal 2 } 
	{ matrixUinStrm_empty_n sc_in sc_logic 1 signal 2 } 
	{ matrixUinStrm_read sc_out sc_logic 1 signal 2 } 
	{ matrixUoutStrm_din sc_out sc_lv 64 signal 3 } 
	{ matrixUoutStrm_full_n sc_in sc_logic 1 signal 3 } 
	{ matrixUoutStrm_write sc_out sc_logic 1 signal 3 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
}
set NewPortList {[ 
	{ "name": "matrixTinStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "dout" }} , 
 	{ "name": "matrixTinStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "empty_n" }} , 
 	{ "name": "matrixTinStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "read" }} , 
 	{ "name": "matrixToutStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "din" }} , 
 	{ "name": "matrixToutStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "full_n" }} , 
 	{ "name": "matrixToutStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "write" }} , 
 	{ "name": "matrixUinStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixUinStrm", "role": "dout" }} , 
 	{ "name": "matrixUinStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixUinStrm", "role": "empty_n" }} , 
 	{ "name": "matrixUinStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixUinStrm", "role": "read" }} , 
 	{ "name": "matrixUoutStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixUoutStrm", "role": "din" }} , 
 	{ "name": "matrixUoutStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixUoutStrm", "role": "full_n" }} , 
 	{ "name": "matrixUoutStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixUoutStrm", "role": "write" }} , 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "69", "71", "128", "185", "186", "187", "188", "189", "190", "191"],
		"CDFG" : "qr_single_iteration_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "328", "EstimateLatencyMax" : "663",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "1", "Name" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0"}],
		"OutputProcess" : [
			{"ID" : "71", "Name" : "matrixMultiply_U0"},
			{"ID" : "128", "Name" : "matrixMultiply_1_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "128", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUinStrm"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "128", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUoutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "328", "EstimateLatencyMax" : "663",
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
					{"ID" : "2", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["69"], "DependentChan" : "185", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["71"], "DependentChan" : "186", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "1", "Child" : ["3", "4", "5", "6", "7", "8", "10", "43", "52", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "327", "EstimateLatencyMax" : "662",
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
					{"ID" : "8", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixQStrm1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "10", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "10", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "10", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "3", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_1_U", "Parent" : "2"},
	{"ID" : "4", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "2"},
	{"ID" : "5", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "2"},
	{"ID" : "6", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "2"},
	{"ID" : "7", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "2"},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Parent" : "2", "Child" : ["9"],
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
	{"ID" : "9", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "8"},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Parent" : "2", "Child" : ["11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42"],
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
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1_U", "Parent" : "10"},
	{"ID" : "12", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1_U", "Parent" : "10"},
	{"ID" : "13", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1_U", "Parent" : "10"},
	{"ID" : "14", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U291", "Parent" : "10"},
	{"ID" : "15", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U292", "Parent" : "10"},
	{"ID" : "16", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U293", "Parent" : "10"},
	{"ID" : "17", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U294", "Parent" : "10"},
	{"ID" : "18", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U295", "Parent" : "10"},
	{"ID" : "19", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U296", "Parent" : "10"},
	{"ID" : "20", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U297", "Parent" : "10"},
	{"ID" : "21", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U298", "Parent" : "10"},
	{"ID" : "22", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U299", "Parent" : "10"},
	{"ID" : "23", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U300", "Parent" : "10"},
	{"ID" : "24", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U301", "Parent" : "10"},
	{"ID" : "25", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U302", "Parent" : "10"},
	{"ID" : "26", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U303", "Parent" : "10"},
	{"ID" : "27", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U304", "Parent" : "10"},
	{"ID" : "28", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U305", "Parent" : "10"},
	{"ID" : "29", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U306", "Parent" : "10"},
	{"ID" : "30", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U307", "Parent" : "10"},
	{"ID" : "31", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fsqrt_32ns_32ns_32_8_no_dsp_1_U308", "Parent" : "10"},
	{"ID" : "32", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.sparsemux_7_2_32_1_1_U309", "Parent" : "10"},
	{"ID" : "33", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "10"},
	{"ID" : "34", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.frp_pipeline_valid_U", "Parent" : "10"},
	{"ID" : "35", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_0_U", "Parent" : "10"},
	{"ID" : "36", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_1_U", "Parent" : "10"},
	{"ID" : "37", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_2_U", "Parent" : "10"},
	{"ID" : "38", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_3_U", "Parent" : "10"},
	{"ID" : "39", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_4_U", "Parent" : "10"},
	{"ID" : "40", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_1_U", "Parent" : "10"},
	{"ID" : "41", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_2_U", "Parent" : "10"},
	{"ID" : "42", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_U", "Parent" : "10"},
	{"ID" : "43", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268", "Parent" : "2", "Child" : ["44", "45", "46", "47", "48", "49", "50", "51"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "31", "EstimateLatencyMax" : "31",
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
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "44", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U333", "Parent" : "43"},
	{"ID" : "45", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U334", "Parent" : "43"},
	{"ID" : "46", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U335", "Parent" : "43"},
	{"ID" : "47", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U340", "Parent" : "43"},
	{"ID" : "48", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U341", "Parent" : "43"},
	{"ID" : "49", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U342", "Parent" : "43"},
	{"ID" : "50", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U343", "Parent" : "43"},
	{"ID" : "51", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "43"},
	{"ID" : "52", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Parent" : "2", "Child" : ["53"],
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
	{"ID" : "53", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "52"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U369", "Parent" : "2"},
	{"ID" : "55", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U370", "Parent" : "2"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U371", "Parent" : "2"},
	{"ID" : "57", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U372", "Parent" : "2"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U373", "Parent" : "2"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U374", "Parent" : "2"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U375", "Parent" : "2"},
	{"ID" : "61", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "2"},
	{"ID" : "62", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "2"},
	{"ID" : "63", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "2"},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "2"},
	{"ID" : "65", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "2"},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "2"},
	{"ID" : "67", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "2"},
	{"ID" : "68", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "2"},
	{"ID" : "69", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.copy_matrxStrm_4_U0", "Parent" : "0", "Child" : ["70"],
		"CDFG" : "copy_matrxStrm_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "1",
		"StartFifo" : "start_for_copy_matrxStrm_4_U0_U",
		"Port" : [
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["1"], "DependentChan" : "185", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["71"], "DependentChan" : "187", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["128"], "DependentChan" : "188", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm3_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_109_1_VITIS_LOOP_110_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "70", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.copy_matrxStrm_4_U0.flow_control_loop_pipe_U", "Parent" : "69"},
	{"ID" : "71", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0", "Parent" : "0", "Child" : ["72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "92", "94", "126"],
		"CDFG" : "matrixMultiply",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "95", "EstimateLatencyMax" : "95",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "1",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["1"], "DependentChan" : "186", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "90", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["69"], "DependentChan" : "187", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "92", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "126", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "72", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.A_re_U", "Parent" : "71"},
	{"ID" : "73", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.A_re_1_U", "Parent" : "71"},
	{"ID" : "74", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.A_re_2_U", "Parent" : "71"},
	{"ID" : "75", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.A_re_3_U", "Parent" : "71"},
	{"ID" : "76", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.A_im_U", "Parent" : "71"},
	{"ID" : "77", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.A_im_1_U", "Parent" : "71"},
	{"ID" : "78", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.A_im_2_U", "Parent" : "71"},
	{"ID" : "79", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.A_im_3_U", "Parent" : "71"},
	{"ID" : "80", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.B_re_U", "Parent" : "71"},
	{"ID" : "81", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.B_re_1_U", "Parent" : "71"},
	{"ID" : "82", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.B_re_2_U", "Parent" : "71"},
	{"ID" : "83", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.B_re_3_U", "Parent" : "71"},
	{"ID" : "84", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.B_im_U", "Parent" : "71"},
	{"ID" : "85", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.B_im_1_U", "Parent" : "71"},
	{"ID" : "86", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.B_im_2_U", "Parent" : "71"},
	{"ID" : "87", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.B_im_3_U", "Parent" : "71"},
	{"ID" : "88", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.C_re_U", "Parent" : "71"},
	{"ID" : "89", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.C_im_U", "Parent" : "71"},
	{"ID" : "90", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "71", "Child" : ["91"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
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
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "91", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "90"},
	{"ID" : "92", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "71", "Child" : ["93"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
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
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm2_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "93", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "92"},
	{"ID" : "94", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "71", "Child" : ["95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125"],
		"CDFG" : "matrixMultiplyAddTree",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "33", "EstimateLatencyMax" : "33",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter16", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter16", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "95", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U413", "Parent" : "94"},
	{"ID" : "96", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U414", "Parent" : "94"},
	{"ID" : "97", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U415", "Parent" : "94"},
	{"ID" : "98", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U416", "Parent" : "94"},
	{"ID" : "99", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U417", "Parent" : "94"},
	{"ID" : "100", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U418", "Parent" : "94"},
	{"ID" : "101", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U419", "Parent" : "94"},
	{"ID" : "102", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U420", "Parent" : "94"},
	{"ID" : "103", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U421", "Parent" : "94"},
	{"ID" : "104", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U422", "Parent" : "94"},
	{"ID" : "105", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U423", "Parent" : "94"},
	{"ID" : "106", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U424", "Parent" : "94"},
	{"ID" : "107", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U425", "Parent" : "94"},
	{"ID" : "108", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U426", "Parent" : "94"},
	{"ID" : "109", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U427", "Parent" : "94"},
	{"ID" : "110", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U428", "Parent" : "94"},
	{"ID" : "111", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U429", "Parent" : "94"},
	{"ID" : "112", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U430", "Parent" : "94"},
	{"ID" : "113", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U431", "Parent" : "94"},
	{"ID" : "114", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U432", "Parent" : "94"},
	{"ID" : "115", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U433", "Parent" : "94"},
	{"ID" : "116", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U434", "Parent" : "94"},
	{"ID" : "117", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U435", "Parent" : "94"},
	{"ID" : "118", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U436", "Parent" : "94"},
	{"ID" : "119", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U437", "Parent" : "94"},
	{"ID" : "120", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U438", "Parent" : "94"},
	{"ID" : "121", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U439", "Parent" : "94"},
	{"ID" : "122", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U440", "Parent" : "94"},
	{"ID" : "123", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U441", "Parent" : "94"},
	{"ID" : "124", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U442", "Parent" : "94"},
	{"ID" : "125", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "94"},
	{"ID" : "126", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "71", "Child" : ["127"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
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
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "127", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "126"},
	{"ID" : "128", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0", "Parent" : "0", "Child" : ["129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "149", "151", "183"],
		"CDFG" : "matrixMultiply_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "95", "EstimateLatencyMax" : "95",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "69",
		"StartFifo" : "start_for_matrixMultiply_1_U0_U",
		"Port" : [
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "147", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixUinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["69"], "DependentChan" : "188", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "149", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm3", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "183", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixUoutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "129", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_re_U", "Parent" : "128"},
	{"ID" : "130", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_re_1_U", "Parent" : "128"},
	{"ID" : "131", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_re_2_U", "Parent" : "128"},
	{"ID" : "132", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_re_3_U", "Parent" : "128"},
	{"ID" : "133", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_im_U", "Parent" : "128"},
	{"ID" : "134", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_im_1_U", "Parent" : "128"},
	{"ID" : "135", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_im_2_U", "Parent" : "128"},
	{"ID" : "136", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_im_3_U", "Parent" : "128"},
	{"ID" : "137", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_re_U", "Parent" : "128"},
	{"ID" : "138", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_re_1_U", "Parent" : "128"},
	{"ID" : "139", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_re_2_U", "Parent" : "128"},
	{"ID" : "140", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_re_3_U", "Parent" : "128"},
	{"ID" : "141", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_im_U", "Parent" : "128"},
	{"ID" : "142", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_im_1_U", "Parent" : "128"},
	{"ID" : "143", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_im_2_U", "Parent" : "128"},
	{"ID" : "144", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_im_3_U", "Parent" : "128"},
	{"ID" : "145", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.C_re_U", "Parent" : "128"},
	{"ID" : "146", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.C_im_U", "Parent" : "128"},
	{"ID" : "147", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "128", "Child" : ["148"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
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
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "148", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "147"},
	{"ID" : "149", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "128", "Child" : ["150"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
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
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm3_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "150", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "149"},
	{"ID" : "151", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "128", "Child" : ["152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182"],
		"CDFG" : "matrixMultiplyAddTree",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "33", "EstimateLatencyMax" : "33",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter16", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter16", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "152", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U413", "Parent" : "151"},
	{"ID" : "153", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U414", "Parent" : "151"},
	{"ID" : "154", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U415", "Parent" : "151"},
	{"ID" : "155", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U416", "Parent" : "151"},
	{"ID" : "156", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U417", "Parent" : "151"},
	{"ID" : "157", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U418", "Parent" : "151"},
	{"ID" : "158", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U419", "Parent" : "151"},
	{"ID" : "159", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U420", "Parent" : "151"},
	{"ID" : "160", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U421", "Parent" : "151"},
	{"ID" : "161", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U422", "Parent" : "151"},
	{"ID" : "162", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U423", "Parent" : "151"},
	{"ID" : "163", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U424", "Parent" : "151"},
	{"ID" : "164", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U425", "Parent" : "151"},
	{"ID" : "165", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U426", "Parent" : "151"},
	{"ID" : "166", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U427", "Parent" : "151"},
	{"ID" : "167", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U428", "Parent" : "151"},
	{"ID" : "168", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U429", "Parent" : "151"},
	{"ID" : "169", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U430", "Parent" : "151"},
	{"ID" : "170", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U431", "Parent" : "151"},
	{"ID" : "171", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U432", "Parent" : "151"},
	{"ID" : "172", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U433", "Parent" : "151"},
	{"ID" : "173", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U434", "Parent" : "151"},
	{"ID" : "174", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U435", "Parent" : "151"},
	{"ID" : "175", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U436", "Parent" : "151"},
	{"ID" : "176", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U437", "Parent" : "151"},
	{"ID" : "177", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U438", "Parent" : "151"},
	{"ID" : "178", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U439", "Parent" : "151"},
	{"ID" : "179", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U440", "Parent" : "151"},
	{"ID" : "180", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U441", "Parent" : "151"},
	{"ID" : "181", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U442", "Parent" : "151"},
	{"ID" : "182", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "151"},
	{"ID" : "183", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "128", "Child" : ["184"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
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
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUoutStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "184", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "183"},
	{"ID" : "185", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixQStrm1_U", "Parent" : "0"},
	{"ID" : "186", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixRStrm_U", "Parent" : "0"},
	{"ID" : "187", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixQStrm2_U", "Parent" : "0"},
	{"ID" : "188", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixQStrm3_U", "Parent" : "0"},
	{"ID" : "189", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_copy_matrxStrm_4_U0_U", "Parent" : "0"},
	{"ID" : "190", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_matrixMultiply_U0_U", "Parent" : "0"},
	{"ID" : "191", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_matrixMultiply_1_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	qr_single_iteration_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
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
		q_i_re {Type IO LastRead 1 FirstWrite 14}
		zext_ln842_1 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 14}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_10 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_10 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_11 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_11 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_12 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_12 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 0}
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
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	copy_matrxStrm_4_s {
		matrixQStrm1 {Type I LastRead 1 FirstWrite -1}
		matrixQStrm2 {Type O LastRead -1 FirstWrite 1}
		matrixQStrm3 {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm2 {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_3 {Type O LastRead -1 FirstWrite 1}
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_3 {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm2 {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAddTree {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 0 FirstWrite -1}
		A_re_3 {Type I LastRead 0 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 0 FirstWrite -1}
		A_im_3 {Type I LastRead 0 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 0 FirstWrite -1}
		B_re_3 {Type I LastRead 0 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 0 FirstWrite -1}
		B_im_3 {Type I LastRead 0 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 16}
		C_im {Type O LastRead -1 FirstWrite 16}}
	matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1 {
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm3 {Type I LastRead 1 FirstWrite -1}
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_3 {Type O LastRead -1 FirstWrite 1}
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_3 {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm3 {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAddTree {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 0 FirstWrite -1}
		A_re_3 {Type I LastRead 0 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 0 FirstWrite -1}
		A_im_3 {Type I LastRead 0 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 0 FirstWrite -1}
		B_re_3 {Type I LastRead 0 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 0 FirstWrite -1}
		B_im_3 {Type I LastRead 0 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 16}
		C_im {Type O LastRead -1 FirstWrite 16}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "328", "Max" : "663"}
	, {"Name" : "Interval", "Min" : "329", "Max" : "664"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixTinStrm { ap_fifo {  { matrixTinStrm_dout fifo_data_in 0 64 }  { matrixTinStrm_empty_n fifo_status 0 1 }  { matrixTinStrm_read fifo_port_we 1 1 } } }
	matrixToutStrm { ap_fifo {  { matrixToutStrm_din fifo_data_in 1 64 }  { matrixToutStrm_full_n fifo_status 0 1 }  { matrixToutStrm_write fifo_port_we 1 1 } } }
	matrixUinStrm { ap_fifo {  { matrixUinStrm_dout fifo_data_in 0 64 }  { matrixUinStrm_empty_n fifo_status 0 1 }  { matrixUinStrm_read fifo_port_we 1 1 } } }
	matrixUoutStrm { ap_fifo {  { matrixUoutStrm_din fifo_data_in 1 64 }  { matrixUoutStrm_full_n fifo_status 0 1 }  { matrixUoutStrm_write fifo_port_we 1 1 } } }
}
