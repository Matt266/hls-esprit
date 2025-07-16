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
	{ matrixCovarianceStrm int 64 regular {fifo 0 volatile }  }
	{ vectorCovarianceEigvalsStrm int 64 regular {fifo 1 volatile }  }
	{ matrixCovarianceEigvecsStrm int 64 regular {fifo 1 volatile }  }
	{ args_vec_iters int 32 regular {fifo 0}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixCovarianceStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "vectorCovarianceEigvalsStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixCovarianceEigvecsStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "args_vec_iters", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 27
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixCovarianceStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixCovarianceStrm_num_data_valid sc_in sc_lv 5 signal 0 } 
	{ matrixCovarianceStrm_fifo_cap sc_in sc_lv 5 signal 0 } 
	{ matrixCovarianceStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixCovarianceStrm_read sc_out sc_logic 1 signal 0 } 
	{ vectorCovarianceEigvalsStrm_din sc_out sc_lv 64 signal 1 } 
	{ vectorCovarianceEigvalsStrm_num_data_valid sc_in sc_lv 3 signal 1 } 
	{ vectorCovarianceEigvalsStrm_fifo_cap sc_in sc_lv 3 signal 1 } 
	{ vectorCovarianceEigvalsStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ vectorCovarianceEigvalsStrm_write sc_out sc_logic 1 signal 1 } 
	{ matrixCovarianceEigvecsStrm_din sc_out sc_lv 64 signal 2 } 
	{ matrixCovarianceEigvecsStrm_num_data_valid sc_in sc_lv 5 signal 2 } 
	{ matrixCovarianceEigvecsStrm_fifo_cap sc_in sc_lv 5 signal 2 } 
	{ matrixCovarianceEigvecsStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ matrixCovarianceEigvecsStrm_write sc_out sc_logic 1 signal 2 } 
	{ args_vec_iters_dout sc_in sc_lv 32 signal 3 } 
	{ args_vec_iters_num_data_valid sc_in sc_lv 3 signal 3 } 
	{ args_vec_iters_fifo_cap sc_in sc_lv 3 signal 3 } 
	{ args_vec_iters_empty_n sc_in sc_logic 1 signal 3 } 
	{ args_vec_iters_read sc_out sc_logic 1 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixCovarianceStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "dout" }} , 
 	{ "name": "matrixCovarianceStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixCovarianceStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixCovarianceStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "empty_n" }} , 
 	{ "name": "matrixCovarianceStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "read" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "din" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "num_data_valid" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "fifo_cap" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "full_n" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "write" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "din" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "full_n" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "write" }} , 
 	{ "name": "args_vec_iters_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "args_vec_iters", "role": "dout" }} , 
 	{ "name": "args_vec_iters_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "args_vec_iters", "role": "num_data_valid" }} , 
 	{ "name": "args_vec_iters_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "args_vec_iters", "role": "fifo_cap" }} , 
 	{ "name": "args_vec_iters_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_vec_iters", "role": "empty_n" }} , 
 	{ "name": "args_vec_iters_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_vec_iters", "role": "read" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "5", "211", "213", "215", "216", "217", "218"],
		"CDFG" : "qr_iteration_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99", "Port" : "matrixCovarianceStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "211", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122", "Port" : "vectorCovarianceEigvalsStrm", "Inst_start_state" : "8", "Inst_end_state" : "12"}]},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "211", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122", "Port" : "matrixCovarianceEigvecsStrm", "Inst_start_state" : "8", "Inst_end_state" : "12"}]},
			{"Name" : "args_vec_iters", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_vec_iters_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qr_single_iteration_4_s_fu_106", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qr_single_iteration_4_s_fu_106", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qr_single_iteration_4_s_fu_106", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qr_single_iteration_4_s_fu_106", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state12"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_94", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2",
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
			{"Name" : "matrixUinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_173_1_VITIS_LOOP_174_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_94.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99", "Parent" : "0", "Child" : ["4"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4",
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
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_184_3_VITIS_LOOP_185_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106", "Parent" : "0", "Child" : ["6", "88", "90", "147", "204", "205", "206", "207", "208", "209", "210"],
		"CDFG" : "qr_single_iteration_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "328", "EstimateLatencyMax" : "583",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "6", "Name" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0"}],
		"OutputProcess" : [
			{"ID" : "90", "Name" : "matrixMultiply_U0"},
			{"ID" : "147", "Name" : "matrixMultiply_1_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "6", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "90", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "147", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUinStrm"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "147", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUoutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "6", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "6", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "6", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "6", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]}]},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Parent" : "5", "Child" : ["7"],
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
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["88"], "DependentChan" : "204", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["90"], "DependentChan" : "205", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "7", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "6", "Child" : ["8", "9", "10", "11", "12", "13", "15", "48", "71", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87"],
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
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixQStrm1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "8", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_1_U", "Parent" : "7"},
	{"ID" : "9", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "7"},
	{"ID" : "10", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "7"},
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "7"},
	{"ID" : "12", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "7"},
	{"ID" : "13", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Parent" : "7", "Child" : ["14"],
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
	{"ID" : "14", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "13"},
	{"ID" : "15", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Parent" : "7", "Child" : ["16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47"],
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
	{"ID" : "16", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1_U", "Parent" : "15"},
	{"ID" : "17", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1_U", "Parent" : "15"},
	{"ID" : "18", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1_U", "Parent" : "15"},
	{"ID" : "19", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U292", "Parent" : "15"},
	{"ID" : "20", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U293", "Parent" : "15"},
	{"ID" : "21", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U294", "Parent" : "15"},
	{"ID" : "22", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U295", "Parent" : "15"},
	{"ID" : "23", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U296", "Parent" : "15"},
	{"ID" : "24", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U297", "Parent" : "15"},
	{"ID" : "25", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U298", "Parent" : "15"},
	{"ID" : "26", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U299", "Parent" : "15"},
	{"ID" : "27", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U300", "Parent" : "15"},
	{"ID" : "28", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U301", "Parent" : "15"},
	{"ID" : "29", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U302", "Parent" : "15"},
	{"ID" : "30", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U303", "Parent" : "15"},
	{"ID" : "31", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U304", "Parent" : "15"},
	{"ID" : "32", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U305", "Parent" : "15"},
	{"ID" : "33", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U306", "Parent" : "15"},
	{"ID" : "34", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U307", "Parent" : "15"},
	{"ID" : "35", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U308", "Parent" : "15"},
	{"ID" : "36", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fsqrt_32ns_32ns_32_8_no_dsp_1_U309", "Parent" : "15"},
	{"ID" : "37", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.sparsemux_7_2_32_1_1_U310", "Parent" : "15"},
	{"ID" : "38", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "15"},
	{"ID" : "39", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.frp_pipeline_valid_U", "Parent" : "15"},
	{"ID" : "40", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_0_U", "Parent" : "15"},
	{"ID" : "41", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_1_U", "Parent" : "15"},
	{"ID" : "42", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_2_U", "Parent" : "15"},
	{"ID" : "43", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_3_U", "Parent" : "15"},
	{"ID" : "44", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_4_U", "Parent" : "15"},
	{"ID" : "45", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_1_U", "Parent" : "15"},
	{"ID" : "46", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_2_U", "Parent" : "15"},
	{"ID" : "47", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_U", "Parent" : "15"},
	{"ID" : "48", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268", "Parent" : "7", "Child" : ["49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70"],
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
	{"ID" : "49", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U334", "Parent" : "48"},
	{"ID" : "50", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.faddfsub_32ns_32ns_32_4_full_dsp_1_U335", "Parent" : "48"},
	{"ID" : "51", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U336", "Parent" : "48"},
	{"ID" : "52", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fsub_32ns_32ns_32_4_full_dsp_1_U337", "Parent" : "48"},
	{"ID" : "53", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U338", "Parent" : "48"},
	{"ID" : "54", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U339", "Parent" : "48"},
	{"ID" : "55", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U340", "Parent" : "48"},
	{"ID" : "56", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U341", "Parent" : "48"},
	{"ID" : "57", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U342", "Parent" : "48"},
	{"ID" : "58", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U347", "Parent" : "48"},
	{"ID" : "59", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U348", "Parent" : "48"},
	{"ID" : "60", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U349", "Parent" : "48"},
	{"ID" : "61", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U350", "Parent" : "48"},
	{"ID" : "62", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U351", "Parent" : "48"},
	{"ID" : "63", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U352", "Parent" : "48"},
	{"ID" : "64", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U353", "Parent" : "48"},
	{"ID" : "65", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U354", "Parent" : "48"},
	{"ID" : "66", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U355", "Parent" : "48"},
	{"ID" : "67", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U356", "Parent" : "48"},
	{"ID" : "68", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U357", "Parent" : "48"},
	{"ID" : "69", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U358", "Parent" : "48"},
	{"ID" : "70", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "48"},
	{"ID" : "71", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Parent" : "7", "Child" : ["72"],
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
	{"ID" : "72", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "71"},
	{"ID" : "73", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U384", "Parent" : "7"},
	{"ID" : "74", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U385", "Parent" : "7"},
	{"ID" : "75", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U386", "Parent" : "7"},
	{"ID" : "76", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U387", "Parent" : "7"},
	{"ID" : "77", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U388", "Parent" : "7"},
	{"ID" : "78", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U389", "Parent" : "7"},
	{"ID" : "79", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U390", "Parent" : "7"},
	{"ID" : "80", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "7"},
	{"ID" : "81", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "7"},
	{"ID" : "82", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "7"},
	{"ID" : "83", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "7"},
	{"ID" : "84", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "7"},
	{"ID" : "85", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "7"},
	{"ID" : "86", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "7"},
	{"ID" : "87", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "7"},
	{"ID" : "88", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0", "Parent" : "5", "Child" : ["89"],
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
		"StartSource" : "6",
		"StartFifo" : "start_for_copy_matrxStrm_4_U0_U",
		"Port" : [
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["6"], "DependentChan" : "204", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["90"], "DependentChan" : "206", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["147"], "DependentChan" : "207", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm3_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_109_1_VITIS_LOOP_110_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "89", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.flow_control_loop_pipe_U", "Parent" : "88"},
	{"ID" : "90", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0", "Parent" : "5", "Child" : ["91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "111", "113", "145"],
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
		"StartSource" : "6",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["6"], "DependentChan" : "205", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "109", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["88"], "DependentChan" : "206", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "111", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "145", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "91", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_re_U", "Parent" : "90"},
	{"ID" : "92", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_re_1_U", "Parent" : "90"},
	{"ID" : "93", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_re_2_U", "Parent" : "90"},
	{"ID" : "94", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_re_3_U", "Parent" : "90"},
	{"ID" : "95", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_im_U", "Parent" : "90"},
	{"ID" : "96", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_im_1_U", "Parent" : "90"},
	{"ID" : "97", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_im_2_U", "Parent" : "90"},
	{"ID" : "98", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_im_3_U", "Parent" : "90"},
	{"ID" : "99", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_re_U", "Parent" : "90"},
	{"ID" : "100", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_re_1_U", "Parent" : "90"},
	{"ID" : "101", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_re_2_U", "Parent" : "90"},
	{"ID" : "102", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_re_3_U", "Parent" : "90"},
	{"ID" : "103", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_im_U", "Parent" : "90"},
	{"ID" : "104", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_im_1_U", "Parent" : "90"},
	{"ID" : "105", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_im_2_U", "Parent" : "90"},
	{"ID" : "106", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_im_3_U", "Parent" : "90"},
	{"ID" : "107", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.C_re_U", "Parent" : "90"},
	{"ID" : "108", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.C_im_U", "Parent" : "90"},
	{"ID" : "109", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "90", "Child" : ["110"],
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
	{"ID" : "110", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "109"},
	{"ID" : "111", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "90", "Child" : ["112"],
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
	{"ID" : "112", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "111"},
	{"ID" : "113", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "90", "Child" : ["114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144"],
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
	{"ID" : "114", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U428", "Parent" : "113"},
	{"ID" : "115", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U429", "Parent" : "113"},
	{"ID" : "116", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U430", "Parent" : "113"},
	{"ID" : "117", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U431", "Parent" : "113"},
	{"ID" : "118", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U432", "Parent" : "113"},
	{"ID" : "119", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U433", "Parent" : "113"},
	{"ID" : "120", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U434", "Parent" : "113"},
	{"ID" : "121", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U435", "Parent" : "113"},
	{"ID" : "122", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U436", "Parent" : "113"},
	{"ID" : "123", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U437", "Parent" : "113"},
	{"ID" : "124", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U438", "Parent" : "113"},
	{"ID" : "125", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U439", "Parent" : "113"},
	{"ID" : "126", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U440", "Parent" : "113"},
	{"ID" : "127", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U441", "Parent" : "113"},
	{"ID" : "128", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U442", "Parent" : "113"},
	{"ID" : "129", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U443", "Parent" : "113"},
	{"ID" : "130", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U444", "Parent" : "113"},
	{"ID" : "131", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U445", "Parent" : "113"},
	{"ID" : "132", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U446", "Parent" : "113"},
	{"ID" : "133", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U447", "Parent" : "113"},
	{"ID" : "134", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U448", "Parent" : "113"},
	{"ID" : "135", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U449", "Parent" : "113"},
	{"ID" : "136", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U450", "Parent" : "113"},
	{"ID" : "137", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U451", "Parent" : "113"},
	{"ID" : "138", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U452", "Parent" : "113"},
	{"ID" : "139", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U453", "Parent" : "113"},
	{"ID" : "140", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U454", "Parent" : "113"},
	{"ID" : "141", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U455", "Parent" : "113"},
	{"ID" : "142", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U456", "Parent" : "113"},
	{"ID" : "143", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U457", "Parent" : "113"},
	{"ID" : "144", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "113"},
	{"ID" : "145", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "90", "Child" : ["146"],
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
	{"ID" : "146", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "145"},
	{"ID" : "147", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0", "Parent" : "5", "Child" : ["148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "168", "170", "202"],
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
		"StartSource" : "88",
		"StartFifo" : "start_for_matrixMultiply_1_U0_U",
		"Port" : [
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "166", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixUinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["88"], "DependentChan" : "207", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "168", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm3", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "202", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixUoutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "148", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_re_U", "Parent" : "147"},
	{"ID" : "149", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_re_1_U", "Parent" : "147"},
	{"ID" : "150", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_re_2_U", "Parent" : "147"},
	{"ID" : "151", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_re_3_U", "Parent" : "147"},
	{"ID" : "152", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_im_U", "Parent" : "147"},
	{"ID" : "153", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_im_1_U", "Parent" : "147"},
	{"ID" : "154", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_im_2_U", "Parent" : "147"},
	{"ID" : "155", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_im_3_U", "Parent" : "147"},
	{"ID" : "156", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_re_U", "Parent" : "147"},
	{"ID" : "157", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_re_1_U", "Parent" : "147"},
	{"ID" : "158", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_re_2_U", "Parent" : "147"},
	{"ID" : "159", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_re_3_U", "Parent" : "147"},
	{"ID" : "160", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_im_U", "Parent" : "147"},
	{"ID" : "161", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_im_1_U", "Parent" : "147"},
	{"ID" : "162", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_im_2_U", "Parent" : "147"},
	{"ID" : "163", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_im_3_U", "Parent" : "147"},
	{"ID" : "164", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.C_re_U", "Parent" : "147"},
	{"ID" : "165", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.C_im_U", "Parent" : "147"},
	{"ID" : "166", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "147", "Child" : ["167"],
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
	{"ID" : "167", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "166"},
	{"ID" : "168", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "147", "Child" : ["169"],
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
	{"ID" : "169", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "168"},
	{"ID" : "170", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "147", "Child" : ["171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201"],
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
	{"ID" : "171", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U428", "Parent" : "170"},
	{"ID" : "172", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U429", "Parent" : "170"},
	{"ID" : "173", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U430", "Parent" : "170"},
	{"ID" : "174", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U431", "Parent" : "170"},
	{"ID" : "175", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U432", "Parent" : "170"},
	{"ID" : "176", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U433", "Parent" : "170"},
	{"ID" : "177", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U434", "Parent" : "170"},
	{"ID" : "178", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U435", "Parent" : "170"},
	{"ID" : "179", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U436", "Parent" : "170"},
	{"ID" : "180", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U437", "Parent" : "170"},
	{"ID" : "181", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U438", "Parent" : "170"},
	{"ID" : "182", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U439", "Parent" : "170"},
	{"ID" : "183", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U440", "Parent" : "170"},
	{"ID" : "184", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U441", "Parent" : "170"},
	{"ID" : "185", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U442", "Parent" : "170"},
	{"ID" : "186", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U443", "Parent" : "170"},
	{"ID" : "187", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U444", "Parent" : "170"},
	{"ID" : "188", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U445", "Parent" : "170"},
	{"ID" : "189", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U446", "Parent" : "170"},
	{"ID" : "190", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U447", "Parent" : "170"},
	{"ID" : "191", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U448", "Parent" : "170"},
	{"ID" : "192", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U449", "Parent" : "170"},
	{"ID" : "193", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U450", "Parent" : "170"},
	{"ID" : "194", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U451", "Parent" : "170"},
	{"ID" : "195", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U452", "Parent" : "170"},
	{"ID" : "196", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U453", "Parent" : "170"},
	{"ID" : "197", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U454", "Parent" : "170"},
	{"ID" : "198", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U455", "Parent" : "170"},
	{"ID" : "199", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U456", "Parent" : "170"},
	{"ID" : "200", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U457", "Parent" : "170"},
	{"ID" : "201", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "170"},
	{"ID" : "202", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "147", "Child" : ["203"],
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
	{"ID" : "203", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "202"},
	{"ID" : "204", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U", "Parent" : "5"},
	{"ID" : "205", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U", "Parent" : "5"},
	{"ID" : "206", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U", "Parent" : "5"},
	{"ID" : "207", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U", "Parent" : "5"},
	{"ID" : "208", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U", "Parent" : "5"},
	{"ID" : "209", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U", "Parent" : "5"},
	{"ID" : "210", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U", "Parent" : "5"},
	{"ID" : "211", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122", "Parent" : "0", "Child" : ["212"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8",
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
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixUinStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceEigvecsStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorCovarianceEigvalsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_204_7_VITIS_LOOP_205_8", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "212", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "211"},
	{"ID" : "213", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6_fu_132", "Parent" : "0", "Child" : ["214"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6",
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
			{"Name" : "matrixToutStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixUoutStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUoutStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixUinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_195_5_VITIS_LOOP_196_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "214", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "213"},
	{"ID" : "215", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixTinStrm_i_fifo_U", "Parent" : "0"},
	{"ID" : "216", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixToutStrm_i_fifo_U", "Parent" : "0"},
	{"ID" : "217", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixUinStrm_i_fifo_U", "Parent" : "0"},
	{"ID" : "218", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixUoutStrm_i_fifo_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	qr_iteration_4_s {
		matrixCovarianceStrm {Type I LastRead 1 FirstWrite -1}
		vectorCovarianceEigvalsStrm {Type O LastRead -1 FirstWrite 1}
		matrixCovarianceEigvecsStrm {Type O LastRead -1 FirstWrite 1}
		args_vec_iters {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2 {
		matrixUinStrm_i {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4 {
		matrixCovarianceStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm_i {Type O LastRead -1 FirstWrite 1}}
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
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8 {
		matrixTinStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixCovarianceEigvecsStrm {Type O LastRead -1 FirstWrite 1}
		vectorCovarianceEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6 {
		matrixToutStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm_i {Type O LastRead -1 FirstWrite 1}
		matrixUoutStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm_i {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixCovarianceStrm { ap_fifo {  { matrixCovarianceStrm_dout fifo_data_in 0 64 }  { matrixCovarianceStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixCovarianceStrm_fifo_cap fifo_update 0 5 }  { matrixCovarianceStrm_empty_n fifo_status 0 1 }  { matrixCovarianceStrm_read fifo_port_we 1 1 } } }
	vectorCovarianceEigvalsStrm { ap_fifo {  { vectorCovarianceEigvalsStrm_din fifo_data_in 1 64 }  { vectorCovarianceEigvalsStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { vectorCovarianceEigvalsStrm_fifo_cap fifo_update 0 3 }  { vectorCovarianceEigvalsStrm_full_n fifo_status 0 1 }  { vectorCovarianceEigvalsStrm_write fifo_port_we 1 1 } } }
	matrixCovarianceEigvecsStrm { ap_fifo {  { matrixCovarianceEigvecsStrm_din fifo_data_in 1 64 }  { matrixCovarianceEigvecsStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixCovarianceEigvecsStrm_fifo_cap fifo_update 0 5 }  { matrixCovarianceEigvecsStrm_full_n fifo_status 0 1 }  { matrixCovarianceEigvecsStrm_write fifo_port_we 1 1 } } }
	args_vec_iters { ap_fifo {  { args_vec_iters_dout fifo_data_in 0 32 }  { args_vec_iters_num_data_valid fifo_status_num_data_valid 0 3 }  { args_vec_iters_fifo_cap fifo_update 0 3 }  { args_vec_iters_empty_n fifo_status 0 1 }  { args_vec_iters_read fifo_port_we 1 1 } } }
}
