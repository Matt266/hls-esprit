set moduleName qr_iteration_4_s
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
set C_modelName {qr_iteration<4>}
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
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "132", "134", "136", "137"],
		"CDFG" : "qr_iteration_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "40540", "EstimateLatencyMax" : "82840",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "132", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93", "Port" : "vectorEigvalsStrm", "Inst_start_state" : "4", "Inst_end_state" : "8"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_single_iteration_4_s_fu_79", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_single_iteration_4_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_single_iteration_4_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_single_iteration_4_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "8", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2",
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
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_77_1_VITIS_LOOP_78_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79", "Parent" : "0", "Child" : ["4", "72", "129", "130", "131"],
		"CDFG" : "qr_single_iteration_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "203", "EstimateLatencyMax" : "438",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "4", "Name" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0"}],
		"OutputProcess" : [
			{"ID" : "72", "Name" : "matrixMultiply_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Parent" : "3", "Child" : ["5"],
		"CDFG" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_s",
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
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["72"], "DependentChan" : "129", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["72"], "DependentChan" : "130", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "5", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Parent" : "4", "Child" : ["6", "7", "8", "9", "10", "11", "13", "46", "55", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s",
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
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "55", "SubInstance" : "grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "55", "SubInstance" : "grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "6", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_U", "Parent" : "5"},
	{"ID" : "7", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "5"},
	{"ID" : "8", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "5"},
	{"ID" : "9", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "5"},
	{"ID" : "10", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "5"},
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Parent" : "5", "Child" : ["12"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i",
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
			{"Name" : "empty_24", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "12", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "11"},
	{"ID" : "13", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Parent" : "5", "Child" : ["14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45"],
		"CDFG" : "qrf_alt_Pipeline_calc_rotations",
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
	{"ID" : "14", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_U", "Parent" : "13"},
	{"ID" : "15", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_U", "Parent" : "13"},
	{"ID" : "16", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_U", "Parent" : "13"},
	{"ID" : "17", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U246", "Parent" : "13"},
	{"ID" : "18", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U247", "Parent" : "13"},
	{"ID" : "19", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U248", "Parent" : "13"},
	{"ID" : "20", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U249", "Parent" : "13"},
	{"ID" : "21", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U250", "Parent" : "13"},
	{"ID" : "22", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U251", "Parent" : "13"},
	{"ID" : "23", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U252", "Parent" : "13"},
	{"ID" : "24", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U253", "Parent" : "13"},
	{"ID" : "25", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U254", "Parent" : "13"},
	{"ID" : "26", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U255", "Parent" : "13"},
	{"ID" : "27", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U256", "Parent" : "13"},
	{"ID" : "28", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U257", "Parent" : "13"},
	{"ID" : "29", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U258", "Parent" : "13"},
	{"ID" : "30", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U259", "Parent" : "13"},
	{"ID" : "31", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U260", "Parent" : "13"},
	{"ID" : "32", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U261", "Parent" : "13"},
	{"ID" : "33", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U262", "Parent" : "13"},
	{"ID" : "34", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fsqrt_32ns_32ns_32_4_no_dsp_1_U263", "Parent" : "13"},
	{"ID" : "35", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.sparsemux_7_2_32_1_1_U264", "Parent" : "13"},
	{"ID" : "36", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "13"},
	{"ID" : "37", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.frp_pipeline_valid_U", "Parent" : "13"},
	{"ID" : "38", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_0_U", "Parent" : "13"},
	{"ID" : "39", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_1_U", "Parent" : "13"},
	{"ID" : "40", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_2_U", "Parent" : "13"},
	{"ID" : "41", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_3_U", "Parent" : "13"},
	{"ID" : "42", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_4_U", "Parent" : "13"},
	{"ID" : "43", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_1_U", "Parent" : "13"},
	{"ID" : "44", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_2_U", "Parent" : "13"},
	{"ID" : "45", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_U", "Parent" : "13"},
	{"ID" : "46", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268", "Parent" : "5", "Child" : ["47", "48", "49", "50", "51", "52", "53", "54"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q",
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
	{"ID" : "47", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U288", "Parent" : "46"},
	{"ID" : "48", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.faddfsub_32ns_32ns_32_2_full_dsp_1_U289", "Parent" : "46"},
	{"ID" : "49", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U290", "Parent" : "46"},
	{"ID" : "50", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U295", "Parent" : "46"},
	{"ID" : "51", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U296", "Parent" : "46"},
	{"ID" : "52", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U297", "Parent" : "46"},
	{"ID" : "53", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U298", "Parent" : "46"},
	{"ID" : "54", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "46"},
	{"ID" : "55", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Parent" : "5", "Child" : ["56"],
		"CDFG" : "qrf_alt_Pipeline_col_assign_loop",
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
			{"Name" : "zext_ln826", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "zext_ln839", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "56", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_col_assign_loop_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "55"},
	{"ID" : "57", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U324", "Parent" : "5"},
	{"ID" : "58", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U325", "Parent" : "5"},
	{"ID" : "59", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U326", "Parent" : "5"},
	{"ID" : "60", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U327", "Parent" : "5"},
	{"ID" : "61", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U328", "Parent" : "5"},
	{"ID" : "62", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U329", "Parent" : "5"},
	{"ID" : "63", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U330", "Parent" : "5"},
	{"ID" : "64", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "5"},
	{"ID" : "65", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "5"},
	{"ID" : "66", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "5"},
	{"ID" : "67", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "5"},
	{"ID" : "68", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "5"},
	{"ID" : "69", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "5"},
	{"ID" : "70", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "5"},
	{"ID" : "71", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "5"},
	{"ID" : "72", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0", "Parent" : "3", "Child" : ["73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "93", "95", "127"],
		"CDFG" : "matrixMultiply",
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
		"StartSource" : "4",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "130", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "91", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "129", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "93", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "127", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "73", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_re_U", "Parent" : "72"},
	{"ID" : "74", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_re_1_U", "Parent" : "72"},
	{"ID" : "75", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_re_2_U", "Parent" : "72"},
	{"ID" : "76", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_re_3_U", "Parent" : "72"},
	{"ID" : "77", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_im_U", "Parent" : "72"},
	{"ID" : "78", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_im_1_U", "Parent" : "72"},
	{"ID" : "79", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_im_2_U", "Parent" : "72"},
	{"ID" : "80", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_im_3_U", "Parent" : "72"},
	{"ID" : "81", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_re_U", "Parent" : "72"},
	{"ID" : "82", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_re_1_U", "Parent" : "72"},
	{"ID" : "83", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_re_2_U", "Parent" : "72"},
	{"ID" : "84", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_re_3_U", "Parent" : "72"},
	{"ID" : "85", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_im_U", "Parent" : "72"},
	{"ID" : "86", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_im_1_U", "Parent" : "72"},
	{"ID" : "87", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_im_2_U", "Parent" : "72"},
	{"ID" : "88", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_im_3_U", "Parent" : "72"},
	{"ID" : "89", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.C_re_U", "Parent" : "72"},
	{"ID" : "90", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.C_im_U", "Parent" : "72"},
	{"ID" : "91", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "72", "Child" : ["92"],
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
	{"ID" : "92", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "91"},
	{"ID" : "93", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "72", "Child" : ["94"],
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
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "94", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "93"},
	{"ID" : "95", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "72", "Child" : ["96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126"],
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
	{"ID" : "96", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U365", "Parent" : "95"},
	{"ID" : "97", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U366", "Parent" : "95"},
	{"ID" : "98", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U367", "Parent" : "95"},
	{"ID" : "99", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U368", "Parent" : "95"},
	{"ID" : "100", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U369", "Parent" : "95"},
	{"ID" : "101", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U370", "Parent" : "95"},
	{"ID" : "102", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U371", "Parent" : "95"},
	{"ID" : "103", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U372", "Parent" : "95"},
	{"ID" : "104", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U373", "Parent" : "95"},
	{"ID" : "105", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U374", "Parent" : "95"},
	{"ID" : "106", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U375", "Parent" : "95"},
	{"ID" : "107", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U376", "Parent" : "95"},
	{"ID" : "108", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U377", "Parent" : "95"},
	{"ID" : "109", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U378", "Parent" : "95"},
	{"ID" : "110", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U379", "Parent" : "95"},
	{"ID" : "111", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U380", "Parent" : "95"},
	{"ID" : "112", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U381", "Parent" : "95"},
	{"ID" : "113", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U382", "Parent" : "95"},
	{"ID" : "114", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U383", "Parent" : "95"},
	{"ID" : "115", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U384", "Parent" : "95"},
	{"ID" : "116", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U385", "Parent" : "95"},
	{"ID" : "117", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U386", "Parent" : "95"},
	{"ID" : "118", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U387", "Parent" : "95"},
	{"ID" : "119", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U388", "Parent" : "95"},
	{"ID" : "120", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U389", "Parent" : "95"},
	{"ID" : "121", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U390", "Parent" : "95"},
	{"ID" : "122", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U391", "Parent" : "95"},
	{"ID" : "123", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U392", "Parent" : "95"},
	{"ID" : "124", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U393", "Parent" : "95"},
	{"ID" : "125", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U394", "Parent" : "95"},
	{"ID" : "126", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "95"},
	{"ID" : "127", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "72", "Child" : ["128"],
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
	{"ID" : "128", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "127"},
	{"ID" : "129", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixQStrm_U", "Parent" : "3"},
	{"ID" : "130", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.matrixRStrm_U", "Parent" : "3"},
	{"ID" : "131", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_79.start_for_matrixMultiply_U0_U", "Parent" : "3"},
	{"ID" : "132", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93", "Parent" : "0", "Child" : ["133"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6",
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
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorEigvalsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_95_5_VITIS_LOOP_96_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "133", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93.flow_control_loop_pipe_sequential_init_U", "Parent" : "132"},
	{"ID" : "134", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_100", "Parent" : "0", "Child" : ["135"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4",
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
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_87_3_VITIS_LOOP_88_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "135", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "134"},
	{"ID" : "136", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixTinStrm_fifo_U", "Parent" : "0"},
	{"ID" : "137", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixToutStrm_fifo_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	qr_iteration_4_s {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2 {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}
	qr_single_iteration_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i {
		empty_24 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_Pipeline_calc_rotations {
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
	qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q {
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
	qrf_alt_Pipeline_col_assign_loop {
		zext_ln826 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		zext_ln839 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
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
		matrixQStrm {Type I LastRead 1 FirstWrite -1}}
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
	matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6 {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4 {
		matrixToutStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "40540", "Max" : "82840"}
	, {"Name" : "Interval", "Min" : "40540", "Max" : "82840"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixRStrm { ap_fifo {  { matrixRStrm_dout fifo_data_in 0 64 }  { matrixRStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixRStrm_fifo_cap fifo_update 0 5 }  { matrixRStrm_empty_n fifo_status 0 1 }  { matrixRStrm_read fifo_port_we 1 1 } } }
	vectorEigvalsStrm { ap_fifo {  { vectorEigvalsStrm_din fifo_data_in 1 64 }  { vectorEigvalsStrm_full_n fifo_status 0 1 }  { vectorEigvalsStrm_write fifo_port_we 1 1 } } }
}
