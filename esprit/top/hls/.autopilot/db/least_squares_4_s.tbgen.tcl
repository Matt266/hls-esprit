set moduleName least_squares_4_s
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
set C_modelName {least_squares<4>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixAStrm int 64 regular {fifo 0 volatile }  }
	{ matrixBStrm int 64 regular {fifo 0 volatile }  }
	{ matrixXStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixAStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixBStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 16
set portList { 
	{ matrixAStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixAStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixAStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixBStrm_dout sc_in sc_lv 64 signal 1 } 
	{ matrixBStrm_empty_n sc_in sc_logic 1 signal 1 } 
	{ matrixBStrm_read sc_out sc_logic 1 signal 1 } 
	{ matrixXStrm_din sc_out sc_lv 64 signal 2 } 
	{ matrixXStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ matrixXStrm_write sc_out sc_logic 1 signal 2 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
}
set NewPortList {[ 
	{ "name": "matrixAStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "dout" }} , 
 	{ "name": "matrixAStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "empty_n" }} , 
 	{ "name": "matrixAStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "read" }} , 
 	{ "name": "matrixBStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixBStrm", "role": "dout" }} , 
 	{ "name": "matrixBStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixBStrm", "role": "empty_n" }} , 
 	{ "name": "matrixBStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixBStrm", "role": "read" }} , 
 	{ "name": "matrixXStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixXStrm", "role": "din" }} , 
 	{ "name": "matrixXStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixXStrm", "role": "full_n" }} , 
 	{ "name": "matrixXStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixXStrm", "role": "write" }} , 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "129", "186", "187"],
		"CDFG" : "least_squares_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "203", "EstimateLatencyMax" : "438",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "1", "Name" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0"}],
		"OutputProcess" : [
			{"ID" : "129", "Name" : "matrixMultiply_1_U0"}],
		"Port" : [
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "matrixAStrm"}]},
			{"Name" : "matrixBStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "129", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixBStrm"}]},
			{"Name" : "matrixXStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "129", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixXStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Parent" : "0", "Child" : ["2", "70", "99", "124", "125", "126", "127", "128"],
		"CDFG" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "203", "EstimateLatencyMax" : "438",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "2", "Name" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0"}],
		"OutputProcess" : [
			{"ID" : "99", "Name" : "matrixMultiply_U0"}],
		"Port" : [
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "matrixAStrm"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["129"], "DependentChan" : "186", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "99", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixInverseAStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Parent" : "1", "Child" : ["3"],
		"CDFG" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "203", "EstimateLatencyMax" : "438",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["99"], "DependentChan" : "124", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["70"], "DependentChan" : "125", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "3", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Parent" : "2", "Child" : ["4", "5", "6", "7", "8", "9", "11", "44", "53", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "202", "EstimateLatencyMax" : "437",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "9", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Port" : "matrixAStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "53", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "53", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "4", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_U", "Parent" : "3"},
	{"ID" : "5", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "3"},
	{"ID" : "6", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "3"},
	{"ID" : "7", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "3"},
	{"ID" : "8", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "3"},
	{"ID" : "9", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Parent" : "3", "Child" : ["10"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i",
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
			{"Name" : "empty_23", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "col_copy_q_i", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "10", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "9"},
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245", "Parent" : "3", "Child" : ["12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "22", "EstimateLatencyMax" : "23",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "sext_ln762", "Type" : "None", "Direction" : "I"},
			{"Name" : "add_ln762", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "12", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_U", "Parent" : "11"},
	{"ID" : "13", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_U", "Parent" : "11"},
	{"ID" : "14", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_U", "Parent" : "11"},
	{"ID" : "15", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U16", "Parent" : "11"},
	{"ID" : "16", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U17", "Parent" : "11"},
	{"ID" : "17", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U18", "Parent" : "11"},
	{"ID" : "18", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U19", "Parent" : "11"},
	{"ID" : "19", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U20", "Parent" : "11"},
	{"ID" : "20", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U21", "Parent" : "11"},
	{"ID" : "21", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U22", "Parent" : "11"},
	{"ID" : "22", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U23", "Parent" : "11"},
	{"ID" : "23", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U24", "Parent" : "11"},
	{"ID" : "24", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U25", "Parent" : "11"},
	{"ID" : "25", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U26", "Parent" : "11"},
	{"ID" : "26", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U27", "Parent" : "11"},
	{"ID" : "27", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U28", "Parent" : "11"},
	{"ID" : "28", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U29", "Parent" : "11"},
	{"ID" : "29", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U30", "Parent" : "11"},
	{"ID" : "30", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U31", "Parent" : "11"},
	{"ID" : "31", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U32", "Parent" : "11"},
	{"ID" : "32", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fsqrt_32ns_32ns_32_4_no_dsp_1_U33", "Parent" : "11"},
	{"ID" : "33", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.sparsemux_7_2_32_1_1_U34", "Parent" : "11"},
	{"ID" : "34", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "11"},
	{"ID" : "35", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.frp_pipeline_valid_U", "Parent" : "11"},
	{"ID" : "36", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_0_U", "Parent" : "11"},
	{"ID" : "37", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_1_U", "Parent" : "11"},
	{"ID" : "38", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_2_U", "Parent" : "11"},
	{"ID" : "39", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_3_U", "Parent" : "11"},
	{"ID" : "40", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_4_U", "Parent" : "11"},
	{"ID" : "41", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_to_rot_1_U", "Parent" : "11"},
	{"ID" : "42", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_to_rot_2_U", "Parent" : "11"},
	{"ID" : "43", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_to_rot_U", "Parent" : "11"},
	{"ID" : "44", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268", "Parent" : "3", "Child" : ["45", "46", "47", "48", "49", "50", "51", "52"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q",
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
			{"Name" : "zext_ln819", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "zext_ln819_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "G_delay_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "rot_col", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_r", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage3", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage3_subdone", "QuitState" : "ap_ST_fsm_pp0_stage3", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage3_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "45", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U59", "Parent" : "44"},
	{"ID" : "46", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.faddfsub_32ns_32ns_32_2_full_dsp_1_U60", "Parent" : "44"},
	{"ID" : "47", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U61", "Parent" : "44"},
	{"ID" : "48", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U66", "Parent" : "44"},
	{"ID" : "49", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U67", "Parent" : "44"},
	{"ID" : "50", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U68", "Parent" : "44"},
	{"ID" : "51", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U69", "Parent" : "44"},
	{"ID" : "52", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "44"},
	{"ID" : "53", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290", "Parent" : "3", "Child" : ["54"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop",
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
			{"Name" : "zext_ln833", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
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
	{"ID" : "54", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "53"},
	{"ID" : "55", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U94", "Parent" : "3"},
	{"ID" : "56", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U95", "Parent" : "3"},
	{"ID" : "57", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U96", "Parent" : "3"},
	{"ID" : "58", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U97", "Parent" : "3"},
	{"ID" : "59", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U98", "Parent" : "3"},
	{"ID" : "60", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U99", "Parent" : "3"},
	{"ID" : "61", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U100", "Parent" : "3"},
	{"ID" : "62", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "3"},
	{"ID" : "63", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "3"},
	{"ID" : "64", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "3"},
	{"ID" : "65", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "3"},
	{"ID" : "66", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "3"},
	{"ID" : "67", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "3"},
	{"ID" : "68", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "3"},
	{"ID" : "69", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "3"},
	{"ID" : "70", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0", "Parent" : "1", "Child" : ["71", "72", "73", "74", "75", "77", "97"],
		"CDFG" : "backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "97", "EstimateLatencyMax" : "257",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "2",
		"StartFifo" : "start_for_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "125", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "75", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["99"], "DependentChan" : "126", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "97", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Port" : "matrixInverseRStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "71", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.A_re_U", "Parent" : "70"},
	{"ID" : "72", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.A_im_U", "Parent" : "70"},
	{"ID" : "73", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.B_re_U", "Parent" : "70"},
	{"ID" : "74", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.B_im_U", "Parent" : "70"},
	{"ID" : "75", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Parent" : "70", "Child" : ["76"],
		"CDFG" : "backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2",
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
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_381_1_VITIS_LOOP_382_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "76", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40.flow_control_loop_pipe_sequential_init_U", "Parent" : "75"},
	{"ID" : "77", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50", "Parent" : "70", "Child" : ["78", "79", "80", "83"],
		"CDFG" : "backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "56", "EstimateLatencyMax" : "216",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "80", "SubInstance" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111", "Port" : "A_re", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "83", "SubInstance" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121", "Port" : "B_re", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "83", "SubInstance" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121", "Port" : "B_im", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}],
		"Loop" : [
			{"Name" : "a_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state3"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "a_col_b_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state5"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "78", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_re_U", "Parent" : "77"},
	{"ID" : "79", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_im_U", "Parent" : "77"},
	{"ID" : "80", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111", "Parent" : "77", "Child" : ["81", "82"],
		"CDFG" : "backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "10", "EstimateLatencyMax" : "10",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "diag_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "diag_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "diag_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "81", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111.fdiv_32ns_32ns_32_5_no_dsp_1_U127", "Parent" : "80"},
	{"ID" : "82", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111.flow_control_loop_pipe_sequential_init_U", "Parent" : "80"},
	{"ID" : "83", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121", "Parent" : "77", "Child" : ["84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96"],
		"CDFG" : "backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "9", "EstimateLatencyMax" : "9",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_1_cast_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_0_cast_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "diag_recip_low_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "diag_recip_low_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "i_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp27", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln295", "Type" : "None", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "zext_ln299", "Type" : "None", "Direction" : "I"},
			{"Name" : "subst_prod_m1_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "subst_prod_m1_im", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "84", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.column_multiplier_im_U", "Parent" : "83"},
	{"ID" : "85", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.column_multiplier_re_U", "Parent" : "83"},
	{"ID" : "86", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.row_sum_im_U", "Parent" : "83"},
	{"ID" : "87", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.row_sum_re_U", "Parent" : "83"},
	{"ID" : "88", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fsub_32ns_32ns_32_2_full_dsp_1_U131", "Parent" : "83"},
	{"ID" : "89", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fadd_32ns_32ns_32_2_full_dsp_1_U132", "Parent" : "83"},
	{"ID" : "90", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fadd_32ns_32ns_32_2_full_dsp_1_U133", "Parent" : "83"},
	{"ID" : "91", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fadd_32ns_32ns_32_2_full_dsp_1_U134", "Parent" : "83"},
	{"ID" : "92", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "83"},
	{"ID" : "93", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "83"},
	{"ID" : "94", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "83"},
	{"ID" : "95", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "83"},
	{"ID" : "96", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.flow_control_loop_pipe_sequential_init_U", "Parent" : "83"},
	{"ID" : "97", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Parent" : "70", "Child" : ["98"],
		"CDFG" : "backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4",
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
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixInverseRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_390_3_VITIS_LOOP_391_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "98", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58.flow_control_loop_pipe_sequential_init_U", "Parent" : "97"},
	{"ID" : "99", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0", "Parent" : "1", "Child" : ["100", "101", "102", "103", "104", "105", "106", "108", "110", "122"],
		"CDFG" : "matrixMultiply",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "132", "EstimateLatencyMax" : "132",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "2",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["70"], "DependentChan" : "126", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "106", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Port" : "matrixInverseRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "124", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "108", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["129"], "DependentChan" : "186", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "122", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Port" : "matrixInverseAStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "100", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.A_re_U", "Parent" : "99"},
	{"ID" : "101", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.A_im_U", "Parent" : "99"},
	{"ID" : "102", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.B_re_U", "Parent" : "99"},
	{"ID" : "103", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.B_im_U", "Parent" : "99"},
	{"ID" : "104", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.C_re_U", "Parent" : "99"},
	{"ID" : "105", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.C_im_U", "Parent" : "99"},
	{"ID" : "106", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Parent" : "99", "Child" : ["107"],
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
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixInverseRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "107", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52.flow_control_loop_pipe_sequential_init_U", "Parent" : "106"},
	{"ID" : "108", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Parent" : "99", "Child" : ["109"],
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
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "109", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "108"},
	{"ID" : "110", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70", "Parent" : "99", "Child" : ["111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121"],
		"CDFG" : "matrixMultiplyAlt2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "70", "EstimateLatencyMax" : "70",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_col_loop_a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "111", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_re_U", "Parent" : "110"},
	{"ID" : "112", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_im_U", "Parent" : "110"},
	{"ID" : "113", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fsub_32ns_32ns_32_2_full_dsp_1_U172", "Parent" : "110"},
	{"ID" : "114", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U173", "Parent" : "110"},
	{"ID" : "115", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U174", "Parent" : "110"},
	{"ID" : "116", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U175", "Parent" : "110"},
	{"ID" : "117", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "110"},
	{"ID" : "118", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "110"},
	{"ID" : "119", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "110"},
	{"ID" : "120", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "110"},
	{"ID" : "121", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.flow_control_loop_pipe_sequential_init_U", "Parent" : "110"},
	{"ID" : "122", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Parent" : "99", "Child" : ["123"],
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
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixInverseAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "123", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.flow_control_loop_pipe_sequential_init_U", "Parent" : "122"},
	{"ID" : "124", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixQStrm_U", "Parent" : "1"},
	{"ID" : "125", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixRStrm_U", "Parent" : "1"},
	{"ID" : "126", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixInverseRStrm_U", "Parent" : "1"},
	{"ID" : "127", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.start_for_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0_U", "Parent" : "1"},
	{"ID" : "128", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.start_for_matrixMultiply_U0_U", "Parent" : "1"},
	{"ID" : "129", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0", "Parent" : "0", "Child" : ["130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "150", "152", "184"],
		"CDFG" : "matrixMultiply_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "84", "EstimateLatencyMax" : "84",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "1",
		"StartFifo" : "start_for_matrixMultiply_1_U0_U",
		"Port" : [
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["1","99"], "DependentChan" : "186", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "148", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixInverseAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixBStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "150", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixBStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixXStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "184", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixXStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "130", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_re_U", "Parent" : "129"},
	{"ID" : "131", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_re_1_U", "Parent" : "129"},
	{"ID" : "132", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_re_2_U", "Parent" : "129"},
	{"ID" : "133", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_re_3_U", "Parent" : "129"},
	{"ID" : "134", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_im_U", "Parent" : "129"},
	{"ID" : "135", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_im_1_U", "Parent" : "129"},
	{"ID" : "136", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_im_2_U", "Parent" : "129"},
	{"ID" : "137", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.A_im_3_U", "Parent" : "129"},
	{"ID" : "138", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_re_U", "Parent" : "129"},
	{"ID" : "139", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_re_1_U", "Parent" : "129"},
	{"ID" : "140", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_re_2_U", "Parent" : "129"},
	{"ID" : "141", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_re_3_U", "Parent" : "129"},
	{"ID" : "142", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_im_U", "Parent" : "129"},
	{"ID" : "143", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_im_1_U", "Parent" : "129"},
	{"ID" : "144", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_im_2_U", "Parent" : "129"},
	{"ID" : "145", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.B_im_3_U", "Parent" : "129"},
	{"ID" : "146", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.C_re_U", "Parent" : "129"},
	{"ID" : "147", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.C_im_U", "Parent" : "129"},
	{"ID" : "148", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "129", "Child" : ["149"],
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
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixInverseAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "149", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "148"},
	{"ID" : "150", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "129", "Child" : ["151"],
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
			{"Name" : "matrixBStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixBStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "151", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "150"},
	{"ID" : "152", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "129", "Child" : ["153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183"],
		"CDFG" : "matrixMultiplyAddTree",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "22", "EstimateLatencyMax" : "22",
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
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "153", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U219", "Parent" : "152"},
	{"ID" : "154", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U220", "Parent" : "152"},
	{"ID" : "155", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U221", "Parent" : "152"},
	{"ID" : "156", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U222", "Parent" : "152"},
	{"ID" : "157", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U223", "Parent" : "152"},
	{"ID" : "158", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U224", "Parent" : "152"},
	{"ID" : "159", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "152"},
	{"ID" : "160", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "152"},
	{"ID" : "161", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U227", "Parent" : "152"},
	{"ID" : "162", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U228", "Parent" : "152"},
	{"ID" : "163", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U229", "Parent" : "152"},
	{"ID" : "164", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U230", "Parent" : "152"},
	{"ID" : "165", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U231", "Parent" : "152"},
	{"ID" : "166", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U232", "Parent" : "152"},
	{"ID" : "167", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U233", "Parent" : "152"},
	{"ID" : "168", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U234", "Parent" : "152"},
	{"ID" : "169", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U235", "Parent" : "152"},
	{"ID" : "170", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U236", "Parent" : "152"},
	{"ID" : "171", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U237", "Parent" : "152"},
	{"ID" : "172", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U238", "Parent" : "152"},
	{"ID" : "173", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U239", "Parent" : "152"},
	{"ID" : "174", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U240", "Parent" : "152"},
	{"ID" : "175", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U241", "Parent" : "152"},
	{"ID" : "176", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U242", "Parent" : "152"},
	{"ID" : "177", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U243", "Parent" : "152"},
	{"ID" : "178", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U244", "Parent" : "152"},
	{"ID" : "179", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U245", "Parent" : "152"},
	{"ID" : "180", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U246", "Parent" : "152"},
	{"ID" : "181", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U247", "Parent" : "152"},
	{"ID" : "182", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U248", "Parent" : "152"},
	{"ID" : "183", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "152"},
	{"ID" : "184", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "129", "Child" : ["185"],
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
			{"Name" : "matrixXStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixXStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "185", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "184"},
	{"ID" : "186", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixInverseAStrm_U", "Parent" : "0"},
	{"ID" : "187", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_matrixMultiply_1_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	least_squares_4_s {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixBStrm {Type I LastRead 1 FirstWrite -1}
		matrixXStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_s {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_s {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i {
		empty_23 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations {
		sext_ln762 {Type I LastRead 0 FirstWrite -1}
		add_ln762 {Type I LastRead 0 FirstWrite -1}
		rotations_0 {Type O LastRead -1 FirstWrite 21}
		rotations_1 {Type O LastRead -1 FirstWrite 21}
		rotations_2 {Type O LastRead -1 FirstWrite 21}
		rotations_3 {Type O LastRead -1 FirstWrite 21}
		rotations_4 {Type O LastRead -1 FirstWrite 21}
		to_rot {Type O LastRead -1 FirstWrite 21}
		to_rot_1 {Type O LastRead -1 FirstWrite 21}
		to_rot_2 {Type O LastRead -1 FirstWrite 21}
		r_i_re {Type I LastRead 3 FirstWrite -1}
		r_i_im {Type I LastRead 3 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q {
		zext_ln819 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 5}
		zext_ln819_1 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 5}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_4 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_4 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_5 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_5 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_6 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_6 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 0}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop {
		zext_ln833 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseRStrm {Type O LastRead -1 FirstWrite 1}}
	backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s {
		A_re {Type I LastRead 4 FirstWrite -1}
		A_im {Type I LastRead 4 FirstWrite -1}
		B_re {Type O LastRead -1 FirstWrite 0}
		B_im {Type O LastRead -1 FirstWrite 0}}
	backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di {
		A_re {Type I LastRead 0 FirstWrite -1}
		diag_re {Type O LastRead -1 FirstWrite 5}
		diag_im {Type O LastRead -1 FirstWrite 0}}
	backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s {
		A_1_cast_i {Type I LastRead 0 FirstWrite -1}
		A_0_cast_i {Type I LastRead 0 FirstWrite -1}
		diag_recip_low_re {Type I LastRead 0 FirstWrite -1}
		diag_recip_low_im {Type I LastRead 0 FirstWrite -1}
		i_1 {Type I LastRead 0 FirstWrite -1}
		cmp27 {Type I LastRead 0 FirstWrite -1}
		zext_ln295 {Type I LastRead 0 FirstWrite -1}
		B_re {Type O LastRead -1 FirstWrite 0}
		B_im {Type O LastRead -1 FirstWrite 0}
		zext_ln299 {Type I LastRead 0 FirstWrite -1}
		subst_prod_m1_re {Type I LastRead 0 FirstWrite -1}
		subst_prod_m1_im {Type I LastRead 0 FirstWrite -1}}
	backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4 {
		B_re {Type I LastRead 0 FirstWrite -1}
		B_im {Type I LastRead 0 FirstWrite -1}
		matrixInverseRStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply {
		matrixInverseRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		matrixInverseRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_re {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAlt2 {
		A_re {Type I LastRead 0 FirstWrite -1}
		A_im {Type I LastRead 0 FirstWrite -1}
		B_re {Type I LastRead 0 FirstWrite -1}
		B_im {Type I LastRead 0 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 5}
		C_im {Type O LastRead -1 FirstWrite 5}}
	matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1 {
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}
		matrixBStrm {Type I LastRead 1 FirstWrite -1}
		matrixXStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_3 {Type O LastRead -1 FirstWrite 1}
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_3 {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixBStrm {Type I LastRead 1 FirstWrite -1}}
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
		C_re {Type O LastRead -1 FirstWrite 5}
		C_im {Type O LastRead -1 FirstWrite 5}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixXStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "203", "Max" : "438"}
	, {"Name" : "Interval", "Min" : "204", "Max" : "439"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixAStrm { ap_fifo {  { matrixAStrm_dout fifo_data_in 0 64 }  { matrixAStrm_empty_n fifo_status 0 1 }  { matrixAStrm_read fifo_port_we 1 1 } } }
	matrixBStrm { ap_fifo {  { matrixBStrm_dout fifo_data_in 0 64 }  { matrixBStrm_empty_n fifo_status 0 1 }  { matrixBStrm_read fifo_port_we 1 1 } } }
	matrixXStrm { ap_fifo {  { matrixXStrm_din fifo_data_in 1 64 }  { matrixXStrm_full_n fifo_status 0 1 }  { matrixXStrm_write fifo_port_we 1 1 } } }
}
