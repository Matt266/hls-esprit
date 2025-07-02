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
	{ vectorXStrm int 64 regular {fifo 0 volatile }  }
	{ matrixRStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "vectorXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixRStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 18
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
	{ vectorXStrm_dout sc_in sc_lv 64 signal 0 } 
	{ vectorXStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ vectorXStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixRStrm_din sc_out sc_lv 64 signal 1 } 
	{ matrixRStrm_num_data_valid sc_in sc_lv 5 signal 1 } 
	{ matrixRStrm_fifo_cap sc_in sc_lv 5 signal 1 } 
	{ matrixRStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ matrixRStrm_write sc_out sc_logic 1 signal 1 } 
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
 	{ "name": "vectorXStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "dout" }} , 
 	{ "name": "vectorXStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "empty_n" }} , 
 	{ "name": "vectorXStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "read" }} , 
 	{ "name": "matrixRStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "din" }} , 
 	{ "name": "matrixRStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixRStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixRStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "full_n" }} , 
 	{ "name": "matrixRStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixRStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "15", "21", "49", "53", "54", "55", "56", "57", "58", "59"],
		"CDFG" : "welford_covariance_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "23023", "EstimateLatencyMax" : "23023",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_338", "Port" : "vectorXStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360", "Port" : "matrixRStrm", "Inst_start_state" : "2", "Inst_end_state" : "8"}]}],
		"Loop" : [
			{"Name" : "accumulate_variance", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "8", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_read_data_vector_fu_338", "Parent" : "0", "Child" : ["2"],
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
			{"Name" : "mux_case_338255", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_237249", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_136243", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_035239", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3233", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2227", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1221", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0217", "Type" : "None", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorXStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "mux_case_338253_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_237247_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_136241_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_035237_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3231_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2225_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1219_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0215_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "read_data_vector", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_read_data_vector_fu_338.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360", "Parent" : "0", "Child" : ["4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14"],
		"CDFG" : "welford_covariance_4_Pipeline_output_row_output_col",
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
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "output_row_output_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U170", "Parent" : "3"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U171", "Parent" : "3"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U172", "Parent" : "3"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U173", "Parent" : "3"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U174", "Parent" : "3"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U175", "Parent" : "3"},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U176", "Parent" : "3"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U177", "Parent" : "3"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U178", "Parent" : "3"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U179", "Parent" : "3"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398", "Parent" : "0", "Child" : ["16", "17", "18", "19", "20"],
		"CDFG" : "welford_covariance_4_Pipeline_calc_mean_next",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "13", "EstimateLatencyMax" : "13",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mux_case_378375", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_277368", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_176361", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_075356", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_374349", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_273342", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_172335", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_071330", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0215_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1219_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2225_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3231_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_035237_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_136241_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_237247_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_338253_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_039259", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_140263", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_241269", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_342275", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_043281", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_144285", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_245291", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_346297", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_378373_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_277366_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_176359_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_075354_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_374347_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_273340_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_172333_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_071328_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "calc_mean_next", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter8", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter8", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U24", "Parent" : "15"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U25", "Parent" : "15"},
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U26", "Parent" : "15"},
	{"ID" : "19", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U27", "Parent" : "15"},
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.flow_control_loop_pipe_sequential_init_U", "Parent" : "15"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435", "Parent" : "0", "Child" : ["22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48"],
		"CDFG" : "welford_covariance_4_Pipeline_update_variance_row_update_variance_col",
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
			{"Name" : "R_re", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "mux_case_0215_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1219_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2225_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3231_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_035237_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_136241_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_237247_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_338253_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_039259", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_140263", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_241269", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_342275", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_043281", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_144285", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_245291", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_346297", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "mux_case_071328_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_172333_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_273340_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_374347_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_075354_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_176359_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_277366_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_378373_reload", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_variance_row_update_variance_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "22", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fsub_32ns_32ns_32_2_full_dsp_1_U66", "Parent" : "21"},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U67", "Parent" : "21"},
	{"ID" : "24", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U68", "Parent" : "21"},
	{"ID" : "25", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U69", "Parent" : "21"},
	{"ID" : "26", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U70", "Parent" : "21"},
	{"ID" : "27", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U71", "Parent" : "21"},
	{"ID" : "28", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U72", "Parent" : "21"},
	{"ID" : "29", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U73", "Parent" : "21"},
	{"ID" : "30", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U74", "Parent" : "21"},
	{"ID" : "31", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U75", "Parent" : "21"},
	{"ID" : "32", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U76", "Parent" : "21"},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U77", "Parent" : "21"},
	{"ID" : "34", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U78", "Parent" : "21"},
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U79", "Parent" : "21"},
	{"ID" : "36", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U80", "Parent" : "21"},
	{"ID" : "37", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U81", "Parent" : "21"},
	{"ID" : "38", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U82", "Parent" : "21"},
	{"ID" : "39", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U83", "Parent" : "21"},
	{"ID" : "40", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U84", "Parent" : "21"},
	{"ID" : "41", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U85", "Parent" : "21"},
	{"ID" : "42", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U86", "Parent" : "21"},
	{"ID" : "43", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U87", "Parent" : "21"},
	{"ID" : "44", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U88", "Parent" : "21"},
	{"ID" : "45", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U89", "Parent" : "21"},
	{"ID" : "46", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U90", "Parent" : "21"},
	{"ID" : "47", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U91", "Parent" : "21"},
	{"ID" : "48", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.flow_control_loop_pipe_sequential_init_U", "Parent" : "21"},
	{"ID" : "49", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_mean_fu_495", "Parent" : "0", "Child" : ["50", "51", "52"],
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
			{"Name" : "mux_case_071328_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_172333_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_273340_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_374347_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_075354_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_176359_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_277366_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_378373_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_346298_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_245292_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_144286_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_043282_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_342276_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_241270_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_140264_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_039260_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "update_mean", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "50", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_mean_fu_495.sparsemux_9_2_32_1_1_U150", "Parent" : "49"},
	{"ID" : "51", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_mean_fu_495.sparsemux_9_2_32_1_1_U151", "Parent" : "49"},
	{"ID" : "52", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_welford_covariance_4_Pipeline_update_mean_fu_495.flow_control_loop_pipe_sequential_init_U", "Parent" : "49"},
	{"ID" : "53", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sitofp_32ns_32_2_no_dsp_1_U213", "Parent" : "0"},
	{"ID" : "54", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_2_full_dsp_1_U214", "Parent" : "0"},
	{"ID" : "55", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "0"},
	{"ID" : "56", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.faddfsub_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "0"},
	{"ID" : "57", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.faddfsub_32ns_32ns_32_2_full_dsp_1_U217", "Parent" : "0"},
	{"ID" : "58", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U218", "Parent" : "0"},
	{"ID" : "59", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U219", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	welford_covariance_4_s {
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		matrixRStrm {Type O LastRead -1 FirstWrite 4}}
	welford_covariance_4_Pipeline_read_data_vector {
		mux_case_338255 {Type I LastRead 0 FirstWrite -1}
		mux_case_237249 {Type I LastRead 0 FirstWrite -1}
		mux_case_136243 {Type I LastRead 0 FirstWrite -1}
		mux_case_035239 {Type I LastRead 0 FirstWrite -1}
		mux_case_3233 {Type I LastRead 0 FirstWrite -1}
		mux_case_2227 {Type I LastRead 0 FirstWrite -1}
		mux_case_1221 {Type I LastRead 0 FirstWrite -1}
		mux_case_0217 {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		mux_case_338253_out {Type O LastRead -1 FirstWrite 0}
		mux_case_237247_out {Type O LastRead -1 FirstWrite 0}
		mux_case_136241_out {Type O LastRead -1 FirstWrite 0}
		mux_case_035237_out {Type O LastRead -1 FirstWrite 0}
		mux_case_3231_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2225_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1219_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0215_out {Type O LastRead -1 FirstWrite 0}}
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
		matrixRStrm {Type O LastRead -1 FirstWrite 4}}
	welford_covariance_4_Pipeline_calc_mean_next {
		mux_case_378375 {Type I LastRead 0 FirstWrite -1}
		mux_case_277368 {Type I LastRead 0 FirstWrite -1}
		mux_case_176361 {Type I LastRead 0 FirstWrite -1}
		mux_case_075356 {Type I LastRead 0 FirstWrite -1}
		mux_case_374349 {Type I LastRead 0 FirstWrite -1}
		mux_case_273342 {Type I LastRead 0 FirstWrite -1}
		mux_case_172335 {Type I LastRead 0 FirstWrite -1}
		mux_case_071330 {Type I LastRead 0 FirstWrite -1}
		mux_case_0215_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1219_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2225_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3231_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_035237_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_136241_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_237247_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_338253_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_039259 {Type I LastRead 0 FirstWrite -1}
		mux_case_140263 {Type I LastRead 0 FirstWrite -1}
		mux_case_241269 {Type I LastRead 0 FirstWrite -1}
		mux_case_342275 {Type I LastRead 0 FirstWrite -1}
		mux_case_043281 {Type I LastRead 0 FirstWrite -1}
		mux_case_144285 {Type I LastRead 0 FirstWrite -1}
		mux_case_245291 {Type I LastRead 0 FirstWrite -1}
		mux_case_346297 {Type I LastRead 0 FirstWrite -1}
		conv {Type I LastRead 0 FirstWrite -1}
		mux_case_378373_out {Type O LastRead -1 FirstWrite 7}
		mux_case_277366_out {Type O LastRead -1 FirstWrite 7}
		mux_case_176359_out {Type O LastRead -1 FirstWrite 7}
		mux_case_075354_out {Type O LastRead -1 FirstWrite 7}
		mux_case_374347_out {Type O LastRead -1 FirstWrite 7}
		mux_case_273340_out {Type O LastRead -1 FirstWrite 7}
		mux_case_172333_out {Type O LastRead -1 FirstWrite 7}
		mux_case_071328_out {Type O LastRead -1 FirstWrite 7}}
	welford_covariance_4_Pipeline_update_variance_row_update_variance_col {
		R_re {Type IO LastRead 0 FirstWrite 4}
		R_im {Type IO LastRead 0 FirstWrite 4}
		mux_case_0215_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1219_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2225_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3231_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_035237_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_136241_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_237247_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_338253_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_039259 {Type I LastRead 0 FirstWrite -1}
		mux_case_140263 {Type I LastRead 0 FirstWrite -1}
		mux_case_241269 {Type I LastRead 0 FirstWrite -1}
		mux_case_342275 {Type I LastRead 0 FirstWrite -1}
		mux_case_043281 {Type I LastRead 0 FirstWrite -1}
		mux_case_144285 {Type I LastRead 0 FirstWrite -1}
		mux_case_245291 {Type I LastRead 0 FirstWrite -1}
		mux_case_346297 {Type I LastRead 0 FirstWrite -1}
		R_im_15 {Type IO LastRead 0 FirstWrite 4}
		R_im_14 {Type IO LastRead 0 FirstWrite 4}
		R_im_13 {Type IO LastRead 0 FirstWrite 4}
		R_im_12 {Type IO LastRead 0 FirstWrite 4}
		R_im_11 {Type IO LastRead 0 FirstWrite 4}
		R_im_10 {Type IO LastRead 0 FirstWrite 4}
		R_im_9 {Type IO LastRead 0 FirstWrite 4}
		R_im_8 {Type IO LastRead 0 FirstWrite 4}
		R_im_7 {Type IO LastRead 0 FirstWrite 4}
		R_im_6 {Type IO LastRead 0 FirstWrite 4}
		R_im_5 {Type IO LastRead 0 FirstWrite 4}
		R_im_4 {Type IO LastRead 0 FirstWrite 4}
		R_im_3 {Type IO LastRead 0 FirstWrite 4}
		R_im_2 {Type IO LastRead 0 FirstWrite 4}
		R_im_1 {Type IO LastRead 0 FirstWrite 4}
		R_re_15 {Type IO LastRead 0 FirstWrite 4}
		R_re_14 {Type IO LastRead 0 FirstWrite 4}
		R_re_13 {Type IO LastRead 0 FirstWrite 4}
		R_re_12 {Type IO LastRead 0 FirstWrite 4}
		R_re_11 {Type IO LastRead 0 FirstWrite 4}
		R_re_10 {Type IO LastRead 0 FirstWrite 4}
		R_re_9 {Type IO LastRead 0 FirstWrite 4}
		R_re_8 {Type IO LastRead 0 FirstWrite 4}
		R_re_7 {Type IO LastRead 0 FirstWrite 4}
		R_re_6 {Type IO LastRead 0 FirstWrite 4}
		R_re_5 {Type IO LastRead 0 FirstWrite 4}
		R_re_4 {Type IO LastRead 0 FirstWrite 4}
		R_re_3 {Type IO LastRead 0 FirstWrite 4}
		R_re_2 {Type IO LastRead 0 FirstWrite 4}
		R_re_1 {Type IO LastRead 0 FirstWrite 4}
		mux_case_071328_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_172333_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_273340_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_374347_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_075354_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_176359_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_277366_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_378373_reload {Type I LastRead 0 FirstWrite -1}}
	welford_covariance_4_Pipeline_update_mean {
		mux_case_071328_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_172333_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_273340_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_374347_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_075354_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_176359_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_277366_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_378373_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_346298_out {Type O LastRead -1 FirstWrite 0}
		mux_case_245292_out {Type O LastRead -1 FirstWrite 0}
		mux_case_144286_out {Type O LastRead -1 FirstWrite 0}
		mux_case_043282_out {Type O LastRead -1 FirstWrite 0}
		mux_case_342276_out {Type O LastRead -1 FirstWrite 0}
		mux_case_241270_out {Type O LastRead -1 FirstWrite 0}
		mux_case_140264_out {Type O LastRead -1 FirstWrite 0}
		mux_case_039260_out {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "23023", "Max" : "23023"}
	, {"Name" : "Interval", "Min" : "23023", "Max" : "23023"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	vectorXStrm { ap_fifo {  { vectorXStrm_dout fifo_data_in 0 64 }  { vectorXStrm_empty_n fifo_status 0 1 }  { vectorXStrm_read fifo_port_we 1 1 } } }
	matrixRStrm { ap_fifo {  { matrixRStrm_din fifo_data_in 1 64 }  { matrixRStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixRStrm_fifo_cap fifo_update 0 5 }  { matrixRStrm_full_n fifo_status 0 1 }  { matrixRStrm_write fifo_port_we 1 1 } } }
}
