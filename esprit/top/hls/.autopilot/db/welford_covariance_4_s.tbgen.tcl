set moduleName welford_covariance_4_s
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
set C_modelName {welford_covariance<4>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ p_read int 32 regular  }
	{ vectorXStrm int 64 regular {fifo 0 volatile }  }
	{ matrixCovarianceStrm int 64 regular {fifo 1 volatile }  }
	{ args_num_snapshots_c int 32 regular {fifo 1}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "p_read", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "vectorXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixCovarianceStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "args_num_snapshots_c", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 26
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
	{ p_read sc_in sc_lv 32 signal 0 } 
	{ vectorXStrm_dout sc_in sc_lv 64 signal 1 } 
	{ vectorXStrm_num_data_valid sc_in sc_lv 3 signal 1 } 
	{ vectorXStrm_fifo_cap sc_in sc_lv 3 signal 1 } 
	{ vectorXStrm_empty_n sc_in sc_logic 1 signal 1 } 
	{ vectorXStrm_read sc_out sc_logic 1 signal 1 } 
	{ matrixCovarianceStrm_din sc_out sc_lv 64 signal 2 } 
	{ matrixCovarianceStrm_num_data_valid sc_in sc_lv 5 signal 2 } 
	{ matrixCovarianceStrm_fifo_cap sc_in sc_lv 5 signal 2 } 
	{ matrixCovarianceStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ matrixCovarianceStrm_write sc_out sc_logic 1 signal 2 } 
	{ args_num_snapshots_c_din sc_out sc_lv 32 signal 3 } 
	{ args_num_snapshots_c_num_data_valid sc_in sc_lv 3 signal 3 } 
	{ args_num_snapshots_c_fifo_cap sc_in sc_lv 3 signal 3 } 
	{ args_num_snapshots_c_full_n sc_in sc_logic 1 signal 3 } 
	{ args_num_snapshots_c_write sc_out sc_logic 1 signal 3 } 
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
 	{ "name": "p_read", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read", "role": "default" }} , 
 	{ "name": "vectorXStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "dout" }} , 
 	{ "name": "vectorXStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "num_data_valid" }} , 
 	{ "name": "vectorXStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "fifo_cap" }} , 
 	{ "name": "vectorXStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "empty_n" }} , 
 	{ "name": "vectorXStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "read" }} , 
 	{ "name": "matrixCovarianceStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "din" }} , 
 	{ "name": "matrixCovarianceStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixCovarianceStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixCovarianceStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "full_n" }} , 
 	{ "name": "matrixCovarianceStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "write" }} , 
 	{ "name": "args_num_snapshots_c_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "args_num_snapshots_c", "role": "din" }} , 
 	{ "name": "args_num_snapshots_c_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "args_num_snapshots_c", "role": "num_data_valid" }} , 
 	{ "name": "args_num_snapshots_c_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "args_num_snapshots_c", "role": "fifo_cap" }} , 
 	{ "name": "args_num_snapshots_c_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_num_snapshots_c", "role": "full_n" }} , 
 	{ "name": "args_num_snapshots_c_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_num_snapshots_c", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "9", "37", "41", "53", "54", "55", "56", "57", "58", "59"],
		"CDFG" : "welford_covariance_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_364", "Port" : "vectorXStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503", "Port" : "matrixCovarianceStrm", "Inst_start_state" : "11", "Inst_end_state" : "12"}]},
			{"Name" : "args_num_snapshots_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_num_snapshots_c_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "accumulate_variance", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state9"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "welford_covariance_4_Pipeline_read_data_vector",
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
			{"Name" : "mux_case_3175392_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2174386_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1173380_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0172376_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3370_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2364_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1358_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0354_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorXStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "mux_case_3175390_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2174384_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1173378_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0172374_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3368_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2362_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1356_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0352_i_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "read_data_vector", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386", "Parent" : "0", "Child" : ["4", "5", "6", "7", "8"],
		"CDFG" : "welford_covariance_4_Pipeline_calc_mean_next",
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
			{"Name" : "mux_case_3215512_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214505_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213498_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212493_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211486_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210479_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209472_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0208467_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0352_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1356_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2362_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3368_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0172374_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1173378_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2174384_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3175390_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0176396_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1177400_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2178406_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3179412_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0180418_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1181422_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2182428_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3183434_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2214503_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1213496_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0212491_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3211484_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2210477_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1209470_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0208465_i_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "calc_mean_next", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter17", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter17", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.sparsemux_9_2_32_1_1_U65", "Parent" : "3"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.sparsemux_9_2_32_1_1_U66", "Parent" : "3"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.sparsemux_9_2_32_1_1_U67", "Parent" : "3"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.sparsemux_9_2_32_1_1_U68", "Parent" : "3"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423", "Parent" : "0", "Child" : ["10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36"],
		"CDFG" : "welford_covariance_4_Pipeline_update_variance_row_update_variance_col",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "32", "EstimateLatencyMax" : "32",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "R_re", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "mux_case_0352_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1356_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2362_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3368_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0172374_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1173378_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2174384_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3175390_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0176396_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1177400_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2178406_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3179412_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0180418_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1181422_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2182428_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3183434_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_15", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_14", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_13", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_12", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_11", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_10", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_9", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_8", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_7", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_6", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_5", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_4", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_3", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_2", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_1", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_15", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_14", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_13", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_12", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_11", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_10", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_9", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_8", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_7", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_6", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_5", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_4", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_3", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_2", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_1", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "mux_case_0208465_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209470_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210477_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211484_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212491_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213496_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214503_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_i_reload", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_variance_row_update_variance_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter15", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter15", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fsub_32ns_32ns_32_4_full_dsp_1_U107", "Parent" : "9"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fadd_32ns_32ns_32_4_full_dsp_1_U108", "Parent" : "9"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fadd_32ns_32ns_32_4_full_dsp_1_U109", "Parent" : "9"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fadd_32ns_32ns_32_4_full_dsp_1_U110", "Parent" : "9"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fmul_32ns_32ns_32_3_max_dsp_1_U111", "Parent" : "9"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fmul_32ns_32ns_32_3_max_dsp_1_U112", "Parent" : "9"},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fmul_32ns_32ns_32_3_max_dsp_1_U113", "Parent" : "9"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fmul_32ns_32ns_32_3_max_dsp_1_U114", "Parent" : "9"},
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U115", "Parent" : "9"},
	{"ID" : "19", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U116", "Parent" : "9"},
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U117", "Parent" : "9"},
	{"ID" : "21", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U118", "Parent" : "9"},
	{"ID" : "22", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U119", "Parent" : "9"},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U120", "Parent" : "9"},
	{"ID" : "24", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U121", "Parent" : "9"},
	{"ID" : "25", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U122", "Parent" : "9"},
	{"ID" : "26", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U123", "Parent" : "9"},
	{"ID" : "27", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U124", "Parent" : "9"},
	{"ID" : "28", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U125", "Parent" : "9"},
	{"ID" : "29", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U126", "Parent" : "9"},
	{"ID" : "30", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U127", "Parent" : "9"},
	{"ID" : "31", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U128", "Parent" : "9"},
	{"ID" : "32", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U129", "Parent" : "9"},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U130", "Parent" : "9"},
	{"ID" : "34", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U131", "Parent" : "9"},
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U132", "Parent" : "9"},
	{"ID" : "36", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.flow_control_loop_pipe_sequential_init_U", "Parent" : "9"},
	{"ID" : "37", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_mean_fu_483", "Parent" : "0", "Child" : ["38", "39", "40"],
		"CDFG" : "welford_covariance_4_Pipeline_update_mean",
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
			{"Name" : "mux_case_0208465_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209470_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210477_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211484_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212491_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213496_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214503_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3183435_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2182429_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1181423_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0180419_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3179413_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2178407_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1177401_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0176397_i_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "update_mean", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "38", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_mean_fu_483.sparsemux_9_2_32_1_1_U191", "Parent" : "37"},
	{"ID" : "39", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_mean_fu_483.sparsemux_9_2_32_1_1_U192", "Parent" : "37"},
	{"ID" : "40", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_mean_fu_483.flow_control_loop_pipe_sequential_init_U", "Parent" : "37"},
	{"ID" : "41", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503", "Parent" : "0", "Child" : ["42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52"],
		"CDFG" : "welford_covariance_4_Pipeline_output_row_output_col",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "27", "EstimateLatencyMax" : "27",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "R_re_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_1_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_2_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_3_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_4_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_5_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_6_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_7_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_8_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_9_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_10_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_11_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_12_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_13_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_14_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_15_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_1_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_2_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_3_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_4_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_5_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_6_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_7_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_8_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_9_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_10_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_11_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_12_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_13_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_14_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_15_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv1_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "output_row_output_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter10", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter10", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "42", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U211", "Parent" : "41"},
	{"ID" : "43", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U212", "Parent" : "41"},
	{"ID" : "44", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U213", "Parent" : "41"},
	{"ID" : "45", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U214", "Parent" : "41"},
	{"ID" : "46", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U215", "Parent" : "41"},
	{"ID" : "47", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U216", "Parent" : "41"},
	{"ID" : "48", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U217", "Parent" : "41"},
	{"ID" : "49", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U218", "Parent" : "41"},
	{"ID" : "50", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U219", "Parent" : "41"},
	{"ID" : "51", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U220", "Parent" : "41"},
	{"ID" : "52", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.flow_control_loop_pipe_sequential_init_U", "Parent" : "41"},
	{"ID" : "53", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sitofp_32ns_32_4_no_dsp_1_U255", "Parent" : "0"},
	{"ID" : "54", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U256", "Parent" : "0"},
	{"ID" : "55", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U257", "Parent" : "0"},
	{"ID" : "56", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.faddfsub_32ns_32ns_32_4_full_dsp_1_U258", "Parent" : "0"},
	{"ID" : "57", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.faddfsub_32ns_32ns_32_4_full_dsp_1_U259", "Parent" : "0"},
	{"ID" : "58", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_9_no_dsp_1_U260", "Parent" : "0"},
	{"ID" : "59", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_9_no_dsp_1_U261", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	welford_covariance_4_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		matrixCovarianceStrm {Type O LastRead -1 FirstWrite 10}
		args_num_snapshots_c {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_4_Pipeline_read_data_vector {
		mux_case_3175392_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2174386_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1173380_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0172376_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3370_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2364_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1358_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0354_i {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		mux_case_3175390_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2174384_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1173378_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0172374_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_3368_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2362_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1356_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0352_i_out {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_4_Pipeline_calc_mean_next {
		mux_case_3215512_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2214505_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1213498_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0212493_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3211486_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2210479_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1209472_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0208467_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0352_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1356_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2362_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3368_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0172374_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1173378_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2174384_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3175390_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0176396_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1177400_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2178406_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3179412_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0180418_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1181422_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2182428_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3183434_i {Type I LastRead 0 FirstWrite -1}
		conv_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_2214503_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_1213496_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_0212491_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_3211484_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_2210477_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_1209470_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_0208465_i_out {Type O LastRead -1 FirstWrite 16}}
	welford_covariance_4_Pipeline_update_variance_row_update_variance_col {
		R_re {Type IO LastRead 0 FirstWrite 15}
		R_im {Type IO LastRead 0 FirstWrite 15}
		mux_case_0352_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1356_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2362_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3368_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0172374_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1173378_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2174384_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3175390_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0176396_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1177400_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2178406_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3179412_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0180418_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1181422_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2182428_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3183434_i {Type I LastRead 0 FirstWrite -1}
		R_im_15 {Type IO LastRead 0 FirstWrite 15}
		R_im_14 {Type IO LastRead 0 FirstWrite 15}
		R_im_13 {Type IO LastRead 0 FirstWrite 15}
		R_im_12 {Type IO LastRead 0 FirstWrite 15}
		R_im_11 {Type IO LastRead 0 FirstWrite 15}
		R_im_10 {Type IO LastRead 0 FirstWrite 15}
		R_im_9 {Type IO LastRead 0 FirstWrite 15}
		R_im_8 {Type IO LastRead 0 FirstWrite 15}
		R_im_7 {Type IO LastRead 0 FirstWrite 15}
		R_im_6 {Type IO LastRead 0 FirstWrite 15}
		R_im_5 {Type IO LastRead 0 FirstWrite 15}
		R_im_4 {Type IO LastRead 0 FirstWrite 15}
		R_im_3 {Type IO LastRead 0 FirstWrite 15}
		R_im_2 {Type IO LastRead 0 FirstWrite 15}
		R_im_1 {Type IO LastRead 0 FirstWrite 15}
		R_re_15 {Type IO LastRead 0 FirstWrite 15}
		R_re_14 {Type IO LastRead 0 FirstWrite 15}
		R_re_13 {Type IO LastRead 0 FirstWrite 15}
		R_re_12 {Type IO LastRead 0 FirstWrite 15}
		R_re_11 {Type IO LastRead 0 FirstWrite 15}
		R_re_10 {Type IO LastRead 0 FirstWrite 15}
		R_re_9 {Type IO LastRead 0 FirstWrite 15}
		R_re_8 {Type IO LastRead 0 FirstWrite 15}
		R_re_7 {Type IO LastRead 0 FirstWrite 15}
		R_re_6 {Type IO LastRead 0 FirstWrite 15}
		R_re_5 {Type IO LastRead 0 FirstWrite 15}
		R_re_4 {Type IO LastRead 0 FirstWrite 15}
		R_re_3 {Type IO LastRead 0 FirstWrite 15}
		R_re_2 {Type IO LastRead 0 FirstWrite 15}
		R_re_1 {Type IO LastRead 0 FirstWrite 15}
		mux_case_0208465_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1209470_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2210477_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3211484_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0212491_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1213496_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2214503_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_i_reload {Type I LastRead 0 FirstWrite -1}}
	welford_covariance_4_Pipeline_update_mean {
		mux_case_0208465_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1209470_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2210477_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3211484_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0212491_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1213496_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2214503_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3183435_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2182429_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1181423_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0180419_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_3179413_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2178407_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1177401_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0176397_i_out {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_4_Pipeline_output_row_output_col {
		R_re_load {Type I LastRead 0 FirstWrite -1}
		R_re_1_load {Type I LastRead 0 FirstWrite -1}
		R_re_2_load {Type I LastRead 0 FirstWrite -1}
		R_re_3_load {Type I LastRead 0 FirstWrite -1}
		R_re_4_load {Type I LastRead 0 FirstWrite -1}
		R_re_5_load {Type I LastRead 0 FirstWrite -1}
		R_re_6_load {Type I LastRead 0 FirstWrite -1}
		R_re_7_load {Type I LastRead 0 FirstWrite -1}
		R_re_8_load {Type I LastRead 0 FirstWrite -1}
		R_re_9_load {Type I LastRead 0 FirstWrite -1}
		R_re_10_load {Type I LastRead 0 FirstWrite -1}
		R_re_11_load {Type I LastRead 0 FirstWrite -1}
		R_re_12_load {Type I LastRead 0 FirstWrite -1}
		R_re_13_load {Type I LastRead 0 FirstWrite -1}
		R_re_14_load {Type I LastRead 0 FirstWrite -1}
		R_re_15_load {Type I LastRead 0 FirstWrite -1}
		R_im_load {Type I LastRead 0 FirstWrite -1}
		R_im_1_load {Type I LastRead 0 FirstWrite -1}
		R_im_2_load {Type I LastRead 0 FirstWrite -1}
		R_im_3_load {Type I LastRead 0 FirstWrite -1}
		R_im_4_load {Type I LastRead 0 FirstWrite -1}
		R_im_5_load {Type I LastRead 0 FirstWrite -1}
		R_im_6_load {Type I LastRead 0 FirstWrite -1}
		R_im_7_load {Type I LastRead 0 FirstWrite -1}
		R_im_8_load {Type I LastRead 0 FirstWrite -1}
		R_im_9_load {Type I LastRead 0 FirstWrite -1}
		R_im_10_load {Type I LastRead 0 FirstWrite -1}
		R_im_11_load {Type I LastRead 0 FirstWrite -1}
		R_im_12_load {Type I LastRead 0 FirstWrite -1}
		R_im_13_load {Type I LastRead 0 FirstWrite -1}
		R_im_14_load {Type I LastRead 0 FirstWrite -1}
		R_im_15_load {Type I LastRead 0 FirstWrite -1}
		conv1_i {Type I LastRead 0 FirstWrite -1}
		matrixCovarianceStrm {Type O LastRead -1 FirstWrite 10}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	p_read { ap_none {  { p_read in_data 0 32 } } }
	vectorXStrm { ap_fifo {  { vectorXStrm_dout fifo_data_in 0 64 }  { vectorXStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { vectorXStrm_fifo_cap fifo_update 0 3 }  { vectorXStrm_empty_n fifo_status 0 1 }  { vectorXStrm_read fifo_port_we 1 1 } } }
	matrixCovarianceStrm { ap_fifo {  { matrixCovarianceStrm_din fifo_data_in 1 64 }  { matrixCovarianceStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixCovarianceStrm_fifo_cap fifo_update 0 5 }  { matrixCovarianceStrm_full_n fifo_status 0 1 }  { matrixCovarianceStrm_write fifo_port_we 1 1 } } }
	args_num_snapshots_c { ap_fifo {  { args_num_snapshots_c_din fifo_data_in 1 32 }  { args_num_snapshots_c_num_data_valid fifo_status_num_data_valid 0 3 }  { args_num_snapshots_c_fifo_cap fifo_update 0 3 }  { args_num_snapshots_c_full_n fifo_status 0 1 }  { args_num_snapshots_c_write fifo_port_we 1 1 } } }
}
