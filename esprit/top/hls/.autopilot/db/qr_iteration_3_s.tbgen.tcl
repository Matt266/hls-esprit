set moduleName qr_iteration_3_s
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
set C_modelName {qr_iteration<3>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixPsiStrm int 64 regular {fifo 0 volatile }  }
	{ matrixTempPhiStrm int 64 regular {fifo 1 volatile }  }
	{ args_val_iters int 32 regular {fifo 0}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixPsiStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixTempPhiStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "args_val_iters", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 25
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
	{ matrixPsiStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixPsiStrm_num_data_valid sc_in sc_lv 5 signal 0 } 
	{ matrixPsiStrm_fifo_cap sc_in sc_lv 5 signal 0 } 
	{ matrixPsiStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixPsiStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixTempPhiStrm_din sc_out sc_lv 64 signal 1 } 
	{ matrixTempPhiStrm_num_data_valid sc_in sc_lv 5 signal 1 } 
	{ matrixTempPhiStrm_fifo_cap sc_in sc_lv 5 signal 1 } 
	{ matrixTempPhiStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ matrixTempPhiStrm_write sc_out sc_logic 1 signal 1 } 
	{ args_val_iters_dout sc_in sc_lv 32 signal 2 } 
	{ args_val_iters_num_data_valid sc_in sc_lv 4 signal 2 } 
	{ args_val_iters_fifo_cap sc_in sc_lv 4 signal 2 } 
	{ args_val_iters_empty_n sc_in sc_logic 1 signal 2 } 
	{ args_val_iters_read sc_out sc_logic 1 signal 2 } 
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
 	{ "name": "matrixPsiStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixPsiStrm", "role": "dout" }} , 
 	{ "name": "matrixPsiStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixPsiStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixPsiStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixPsiStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixPsiStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixPsiStrm", "role": "empty_n" }} , 
 	{ "name": "matrixPsiStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixPsiStrm", "role": "read" }} , 
 	{ "name": "matrixTempPhiStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTempPhiStrm", "role": "din" }} , 
 	{ "name": "matrixTempPhiStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixTempPhiStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixTempPhiStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixTempPhiStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixTempPhiStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTempPhiStrm", "role": "full_n" }} , 
 	{ "name": "matrixTempPhiStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTempPhiStrm", "role": "write" }} , 
 	{ "name": "args_val_iters_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "args_val_iters", "role": "dout" }} , 
 	{ "name": "args_val_iters_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "args_val_iters", "role": "num_data_valid" }} , 
 	{ "name": "args_val_iters_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "args_val_iters", "role": "fifo_cap" }} , 
 	{ "name": "args_val_iters_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_val_iters", "role": "empty_n" }} , 
 	{ "name": "args_val_iters_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_val_iters", "role": "read" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "134", "136", "138", "139"],
		"CDFG" : "qr_iteration_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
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
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0","-1"], "DependentChan" : "0", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80", "Port" : "matrixPsiStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "134", "SubInstance" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101", "Port" : "matrixTempPhiStrm", "Inst_start_state" : "5", "Inst_end_state" : "9"}]},
			{"Name" : "args_val_iters", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "8", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_val_iters_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_single_iteration_3_s_fu_87", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_single_iteration_3_s_fu_87", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_single_iteration_3_s_fu_87", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_qr_single_iteration_3_s_fu_87", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "9", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state9"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixPsiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_77_1_VITIS_LOOP_78_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87", "Parent" : "0", "Child" : ["4", "86", "131", "132", "133"],
		"CDFG" : "qr_single_iteration_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "254", "EstimateLatencyMax" : "346",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "4", "Name" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0"}],
		"OutputProcess" : [
			{"ID" : "86", "Name" : "matrixMultiply_3_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "86", "SubInstance" : "matrixMultiply_3_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Parent" : "3", "Child" : ["5"],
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
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["86"], "DependentChan" : "131", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["86"], "DependentChan" : "132", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "5", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "4", "Child" : ["6", "7", "8", "9", "10", "11", "13", "46", "69", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85"],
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
					{"ID" : "11", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "6", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_2_U", "Parent" : "5"},
	{"ID" : "7", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "5"},
	{"ID" : "8", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "5"},
	{"ID" : "9", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "5"},
	{"ID" : "10", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "5"},
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Parent" : "5", "Child" : ["12"],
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
	{"ID" : "12", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236.flow_control_loop_pipe_sequential_init_U", "Parent" : "11"},
	{"ID" : "13", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Parent" : "5", "Child" : ["14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45"],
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
	{"ID" : "14", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2_U", "Parent" : "13"},
	{"ID" : "15", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2_U", "Parent" : "13"},
	{"ID" : "16", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2_U", "Parent" : "13"},
	{"ID" : "17", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U946", "Parent" : "13"},
	{"ID" : "18", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U947", "Parent" : "13"},
	{"ID" : "19", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U948", "Parent" : "13"},
	{"ID" : "20", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U949", "Parent" : "13"},
	{"ID" : "21", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U950", "Parent" : "13"},
	{"ID" : "22", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U951", "Parent" : "13"},
	{"ID" : "23", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U952", "Parent" : "13"},
	{"ID" : "24", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U953", "Parent" : "13"},
	{"ID" : "25", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U954", "Parent" : "13"},
	{"ID" : "26", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U955", "Parent" : "13"},
	{"ID" : "27", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U956", "Parent" : "13"},
	{"ID" : "28", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U957", "Parent" : "13"},
	{"ID" : "29", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U958", "Parent" : "13"},
	{"ID" : "30", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U959", "Parent" : "13"},
	{"ID" : "31", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U960", "Parent" : "13"},
	{"ID" : "32", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U961", "Parent" : "13"},
	{"ID" : "33", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U962", "Parent" : "13"},
	{"ID" : "34", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fsqrt_32ns_32ns_32_8_no_dsp_1_U963", "Parent" : "13"},
	{"ID" : "35", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.sparsemux_7_2_32_1_1_U964", "Parent" : "13"},
	{"ID" : "36", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.flow_control_loop_pipe_sequential_init_U", "Parent" : "13"},
	{"ID" : "37", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.frp_pipeline_valid_U", "Parent" : "13"},
	{"ID" : "38", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_0_U", "Parent" : "13"},
	{"ID" : "39", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_1_U", "Parent" : "13"},
	{"ID" : "40", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_2_U", "Parent" : "13"},
	{"ID" : "41", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_3_U", "Parent" : "13"},
	{"ID" : "42", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_4_U", "Parent" : "13"},
	{"ID" : "43", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_1_U", "Parent" : "13"},
	{"ID" : "44", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_2_U", "Parent" : "13"},
	{"ID" : "45", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_U", "Parent" : "13"},
	{"ID" : "46", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273", "Parent" : "5", "Child" : ["47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68"],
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
	{"ID" : "47", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U982", "Parent" : "46"},
	{"ID" : "48", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.faddfsub_32ns_32ns_32_4_full_dsp_1_U983", "Parent" : "46"},
	{"ID" : "49", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U984", "Parent" : "46"},
	{"ID" : "50", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fsub_32ns_32ns_32_4_full_dsp_1_U985", "Parent" : "46"},
	{"ID" : "51", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U986", "Parent" : "46"},
	{"ID" : "52", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U987", "Parent" : "46"},
	{"ID" : "53", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U988", "Parent" : "46"},
	{"ID" : "54", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U989", "Parent" : "46"},
	{"ID" : "55", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U990", "Parent" : "46"},
	{"ID" : "56", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U995", "Parent" : "46"},
	{"ID" : "57", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U996", "Parent" : "46"},
	{"ID" : "58", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U997", "Parent" : "46"},
	{"ID" : "59", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U998", "Parent" : "46"},
	{"ID" : "60", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U999", "Parent" : "46"},
	{"ID" : "61", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1000", "Parent" : "46"},
	{"ID" : "62", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1001", "Parent" : "46"},
	{"ID" : "63", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1002", "Parent" : "46"},
	{"ID" : "64", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1003", "Parent" : "46"},
	{"ID" : "65", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1004", "Parent" : "46"},
	{"ID" : "66", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1005", "Parent" : "46"},
	{"ID" : "67", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1006", "Parent" : "46"},
	{"ID" : "68", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "46"},
	{"ID" : "69", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Parent" : "5", "Child" : ["70"],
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
	{"ID" : "70", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.flow_control_loop_pipe_sequential_init_U", "Parent" : "69"},
	{"ID" : "71", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1032", "Parent" : "5"},
	{"ID" : "72", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1033", "Parent" : "5"},
	{"ID" : "73", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1034", "Parent" : "5"},
	{"ID" : "74", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1035", "Parent" : "5"},
	{"ID" : "75", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1036", "Parent" : "5"},
	{"ID" : "76", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1037", "Parent" : "5"},
	{"ID" : "77", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1038", "Parent" : "5"},
	{"ID" : "78", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "5"},
	{"ID" : "79", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "5"},
	{"ID" : "80", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "5"},
	{"ID" : "81", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "5"},
	{"ID" : "82", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "5"},
	{"ID" : "83", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "5"},
	{"ID" : "84", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "5"},
	{"ID" : "85", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "5"},
	{"ID" : "86", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0", "Parent" : "3", "Child" : ["87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "103", "105", "129"],
		"CDFG" : "matrixMultiply_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "67", "EstimateLatencyMax" : "67",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "4",
		"StartFifo" : "start_for_matrixMultiply_3_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "132", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "101", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "131", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "103", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "129", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "87", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_re_U", "Parent" : "86"},
	{"ID" : "88", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_re_1_U", "Parent" : "86"},
	{"ID" : "89", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_re_2_U", "Parent" : "86"},
	{"ID" : "90", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_im_U", "Parent" : "86"},
	{"ID" : "91", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_im_1_U", "Parent" : "86"},
	{"ID" : "92", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_im_2_U", "Parent" : "86"},
	{"ID" : "93", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_re_U", "Parent" : "86"},
	{"ID" : "94", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_re_1_U", "Parent" : "86"},
	{"ID" : "95", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_re_2_U", "Parent" : "86"},
	{"ID" : "96", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_im_U", "Parent" : "86"},
	{"ID" : "97", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_im_1_U", "Parent" : "86"},
	{"ID" : "98", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_im_2_U", "Parent" : "86"},
	{"ID" : "99", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.C_re_U", "Parent" : "86"},
	{"ID" : "100", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.C_im_U", "Parent" : "86"},
	{"ID" : "101", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Parent" : "86", "Child" : ["102"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "102", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.flow_control_loop_pipe_sequential_init_U", "Parent" : "101"},
	{"ID" : "103", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Parent" : "86", "Child" : ["104"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "104", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.flow_control_loop_pipe_sequential_init_U", "Parent" : "103"},
	{"ID" : "105", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114", "Parent" : "86", "Child" : ["106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128"],
		"CDFG" : "matrixMultiplyAddTree_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "26", "EstimateLatencyMax" : "26",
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
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter16", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter16", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "106", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1068", "Parent" : "105"},
	{"ID" : "107", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1069", "Parent" : "105"},
	{"ID" : "108", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1070", "Parent" : "105"},
	{"ID" : "109", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1071", "Parent" : "105"},
	{"ID" : "110", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1072", "Parent" : "105"},
	{"ID" : "111", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1073", "Parent" : "105"},
	{"ID" : "112", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1074", "Parent" : "105"},
	{"ID" : "113", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1075", "Parent" : "105"},
	{"ID" : "114", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1076", "Parent" : "105"},
	{"ID" : "115", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1077", "Parent" : "105"},
	{"ID" : "116", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1078", "Parent" : "105"},
	{"ID" : "117", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1079", "Parent" : "105"},
	{"ID" : "118", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1080", "Parent" : "105"},
	{"ID" : "119", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1081", "Parent" : "105"},
	{"ID" : "120", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1082", "Parent" : "105"},
	{"ID" : "121", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1083", "Parent" : "105"},
	{"ID" : "122", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1084", "Parent" : "105"},
	{"ID" : "123", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1085", "Parent" : "105"},
	{"ID" : "124", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1086", "Parent" : "105"},
	{"ID" : "125", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1087", "Parent" : "105"},
	{"ID" : "126", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1088", "Parent" : "105"},
	{"ID" : "127", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1089", "Parent" : "105"},
	{"ID" : "128", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.flow_control_loop_pipe_sequential_init_U", "Parent" : "105"},
	{"ID" : "129", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Parent" : "86", "Child" : ["130"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "130", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "129"},
	{"ID" : "131", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U", "Parent" : "3"},
	{"ID" : "132", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U", "Parent" : "3"},
	{"ID" : "133", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U", "Parent" : "3"},
	{"ID" : "134", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101", "Parent" : "0", "Child" : ["135"],
		"CDFG" : "qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTempPhiStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_95_5_VITIS_LOOP_96_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "135", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101.flow_control_loop_pipe_sequential_init_U", "Parent" : "134"},
	{"ID" : "136", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_108", "Parent" : "0", "Child" : ["137"],
		"CDFG" : "qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_87_3_VITIS_LOOP_88_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "137", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_108.flow_control_loop_pipe_sequential_init_U", "Parent" : "136"},
	{"ID" : "138", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixTinStrm_i_fifo_U", "Parent" : "0"},
	{"ID" : "139", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixToutStrm_i_fifo_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	qr_iteration_3_s {
		matrixPsiStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempPhiStrm {Type O LastRead -1 FirstWrite 1}
		args_val_iters {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2 {
		matrixPsiStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm_i {Type O LastRead -1 FirstWrite 1}}
	qr_single_iteration_3_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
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
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_3 {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAddTree_1 {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 4 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 4 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 4 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 4 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 16}
		C_im {Type O LastRead -1 FirstWrite 16}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6 {
		matrixTinStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixTempPhiStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4 {
		matrixToutStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm_i {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixPsiStrm { ap_fifo {  { matrixPsiStrm_dout fifo_data_in 0 64 }  { matrixPsiStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixPsiStrm_fifo_cap fifo_update 0 5 }  { matrixPsiStrm_empty_n fifo_status 0 1 }  { matrixPsiStrm_read fifo_port_we 1 1 } } }
	matrixTempPhiStrm { ap_fifo {  { matrixTempPhiStrm_din fifo_data_in 1 64 }  { matrixTempPhiStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixTempPhiStrm_fifo_cap fifo_update 0 5 }  { matrixTempPhiStrm_full_n fifo_status 0 1 }  { matrixTempPhiStrm_write fifo_port_we 1 1 } } }
	args_val_iters { ap_fifo {  { args_val_iters_dout fifo_data_in 0 32 }  { args_val_iters_num_data_valid fifo_status_num_data_valid 0 4 }  { args_val_iters_fifo_cap fifo_update 0 4 }  { args_val_iters_empty_n fifo_status 0 1 }  { args_val_iters_read fifo_port_we 1 1 } } }
}
