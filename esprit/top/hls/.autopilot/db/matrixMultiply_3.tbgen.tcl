set moduleName matrixMultiply_3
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
set C_modelName {matrixMultiply.3}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixRStrm int 64 regular {fifo 0 volatile }  }
	{ matrixQStrm int 64 regular {fifo 0 volatile }  }
	{ matrixToutStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixRStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixQStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixToutStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 20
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
	{ matrixQStrm_dout sc_in sc_lv 64 signal 1 } 
	{ matrixQStrm_num_data_valid sc_in sc_lv 5 signal 1 } 
	{ matrixQStrm_fifo_cap sc_in sc_lv 5 signal 1 } 
	{ matrixQStrm_empty_n sc_in sc_logic 1 signal 1 } 
	{ matrixQStrm_read sc_out sc_logic 1 signal 1 } 
	{ matrixToutStrm_din sc_out sc_lv 64 signal 2 } 
	{ matrixToutStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ matrixToutStrm_write sc_out sc_logic 1 signal 2 } 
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
 	{ "name": "matrixQStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "dout" }} , 
 	{ "name": "matrixQStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixQStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixQStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "empty_n" }} , 
 	{ "name": "matrixQStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixQStrm", "role": "read" }} , 
 	{ "name": "matrixToutStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "din" }} , 
 	{ "name": "matrixToutStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "full_n" }} , 
 	{ "name": "matrixToutStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "17", "19", "43"],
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
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.A_re_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.A_re_1_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.A_re_2_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.A_im_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.A_im_1_U", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.A_im_2_U", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.B_re_U", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.B_re_1_U", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.B_re_2_U", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.B_im_U", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.B_im_1_U", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.B_im_2_U", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.C_re_U", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.C_im_U", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Parent" : "0", "Child" : ["16"],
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
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.flow_control_loop_pipe_sequential_init_U", "Parent" : "15"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Parent" : "0", "Child" : ["18"],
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
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.flow_control_loop_pipe_sequential_init_U", "Parent" : "17"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114", "Parent" : "0", "Child" : ["20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42"],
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
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1068", "Parent" : "19"},
	{"ID" : "21", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1069", "Parent" : "19"},
	{"ID" : "22", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1070", "Parent" : "19"},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1071", "Parent" : "19"},
	{"ID" : "24", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1072", "Parent" : "19"},
	{"ID" : "25", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1073", "Parent" : "19"},
	{"ID" : "26", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1074", "Parent" : "19"},
	{"ID" : "27", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1075", "Parent" : "19"},
	{"ID" : "28", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1076", "Parent" : "19"},
	{"ID" : "29", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1077", "Parent" : "19"},
	{"ID" : "30", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1078", "Parent" : "19"},
	{"ID" : "31", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1079", "Parent" : "19"},
	{"ID" : "32", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1080", "Parent" : "19"},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1081", "Parent" : "19"},
	{"ID" : "34", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1082", "Parent" : "19"},
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1083", "Parent" : "19"},
	{"ID" : "36", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1084", "Parent" : "19"},
	{"ID" : "37", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1085", "Parent" : "19"},
	{"ID" : "38", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1086", "Parent" : "19"},
	{"ID" : "39", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1087", "Parent" : "19"},
	{"ID" : "40", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1088", "Parent" : "19"},
	{"ID" : "41", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1089", "Parent" : "19"},
	{"ID" : "42", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiplyAddTree_1_fu_114.flow_control_loop_pipe_sequential_init_U", "Parent" : "19"},
	{"ID" : "43", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Parent" : "0", "Child" : ["44"],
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
	{"ID" : "44", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "43"}]}


set ArgLastReadFirstWriteLatency {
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
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "67", "Max" : "67"}
	, {"Name" : "Interval", "Min" : "67", "Max" : "67"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixRStrm { ap_fifo {  { matrixRStrm_dout fifo_data_in 0 64 }  { matrixRStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixRStrm_fifo_cap fifo_update 0 5 }  { matrixRStrm_empty_n fifo_status 0 1 }  { matrixRStrm_read fifo_port_we 1 1 } } }
	matrixQStrm { ap_fifo {  { matrixQStrm_dout fifo_data_in 0 64 }  { matrixQStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixQStrm_fifo_cap fifo_update 0 5 }  { matrixQStrm_empty_n fifo_status 0 1 }  { matrixQStrm_read fifo_port_we 1 1 } } }
	matrixToutStrm { ap_fifo {  { matrixToutStrm_din fifo_data_in 1 64 }  { matrixToutStrm_full_n fifo_status 0 1 }  { matrixToutStrm_write fifo_port_we 1 1 } } }
}
