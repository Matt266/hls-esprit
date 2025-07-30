set moduleName retrieve_doas_3_s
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
set C_modelName {retrieve_doas<3>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ args_Delta float 32 regular {fifo 0}  }
	{ args_frequency float 32 regular {fifo 0}  }
	{ args_c float 32 regular {fifo 0}  }
	{ matrixPhiStrm int 64 regular {fifo 0 volatile }  }
	{ vectorDoAsStrm int 32 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "args_Delta", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "args_frequency", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "args_c", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "matrixPhiStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "vectorDoAsStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 32
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ args_Delta_dout sc_in sc_lv 32 signal 0 } 
	{ args_Delta_num_data_valid sc_in sc_lv 5 signal 0 } 
	{ args_Delta_fifo_cap sc_in sc_lv 5 signal 0 } 
	{ args_Delta_empty_n sc_in sc_logic 1 signal 0 } 
	{ args_Delta_read sc_out sc_logic 1 signal 0 } 
	{ args_frequency_dout sc_in sc_lv 32 signal 1 } 
	{ args_frequency_num_data_valid sc_in sc_lv 5 signal 1 } 
	{ args_frequency_fifo_cap sc_in sc_lv 5 signal 1 } 
	{ args_frequency_empty_n sc_in sc_logic 1 signal 1 } 
	{ args_frequency_read sc_out sc_logic 1 signal 1 } 
	{ args_c_dout sc_in sc_lv 32 signal 2 } 
	{ args_c_num_data_valid sc_in sc_lv 5 signal 2 } 
	{ args_c_fifo_cap sc_in sc_lv 5 signal 2 } 
	{ args_c_empty_n sc_in sc_logic 1 signal 2 } 
	{ args_c_read sc_out sc_logic 1 signal 2 } 
	{ matrixPhiStrm_dout sc_in sc_lv 64 signal 3 } 
	{ matrixPhiStrm_num_data_valid sc_in sc_lv 5 signal 3 } 
	{ matrixPhiStrm_fifo_cap sc_in sc_lv 5 signal 3 } 
	{ matrixPhiStrm_empty_n sc_in sc_logic 1 signal 3 } 
	{ matrixPhiStrm_read sc_out sc_logic 1 signal 3 } 
	{ vectorDoAsStrm_din sc_out sc_lv 32 signal 4 } 
	{ vectorDoAsStrm_num_data_valid sc_in sc_lv 3 signal 4 } 
	{ vectorDoAsStrm_fifo_cap sc_in sc_lv 3 signal 4 } 
	{ vectorDoAsStrm_full_n sc_in sc_logic 1 signal 4 } 
	{ vectorDoAsStrm_write sc_out sc_logic 1 signal 4 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "args_Delta_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "args_Delta", "role": "dout" }} , 
 	{ "name": "args_Delta_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "args_Delta", "role": "num_data_valid" }} , 
 	{ "name": "args_Delta_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "args_Delta", "role": "fifo_cap" }} , 
 	{ "name": "args_Delta_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_Delta", "role": "empty_n" }} , 
 	{ "name": "args_Delta_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_Delta", "role": "read" }} , 
 	{ "name": "args_frequency_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "args_frequency", "role": "dout" }} , 
 	{ "name": "args_frequency_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "args_frequency", "role": "num_data_valid" }} , 
 	{ "name": "args_frequency_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "args_frequency", "role": "fifo_cap" }} , 
 	{ "name": "args_frequency_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_frequency", "role": "empty_n" }} , 
 	{ "name": "args_frequency_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_frequency", "role": "read" }} , 
 	{ "name": "args_c_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "args_c", "role": "dout" }} , 
 	{ "name": "args_c_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "args_c", "role": "num_data_valid" }} , 
 	{ "name": "args_c_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "args_c", "role": "fifo_cap" }} , 
 	{ "name": "args_c_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_c", "role": "empty_n" }} , 
 	{ "name": "args_c_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_c", "role": "read" }} , 
 	{ "name": "matrixPhiStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixPhiStrm", "role": "dout" }} , 
 	{ "name": "matrixPhiStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixPhiStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixPhiStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixPhiStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixPhiStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixPhiStrm", "role": "empty_n" }} , 
 	{ "name": "matrixPhiStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixPhiStrm", "role": "read" }} , 
 	{ "name": "vectorDoAsStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "din" }} , 
 	{ "name": "vectorDoAsStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "num_data_valid" }} , 
 	{ "name": "vectorDoAsStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "fifo_cap" }} , 
 	{ "name": "vectorDoAsStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "full_n" }} , 
 	{ "name": "vectorDoAsStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "6", "14", "22", "28", "34", "36", "37", "38", "39", "40", "41", "42", "43"],
		"CDFG" : "retrieve_doas_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "52", "EstimateLatencyMax" : "294",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "args_Delta", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_Delta_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "args_frequency", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_frequency_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "args_c", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_199", "Port" : "matrixPhiStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "34", "SubInstance" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_37_3_fu_243", "Port" : "vectorDoAsStrm", "Inst_start_state" : "34", "Inst_end_state" : "35"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "14", "SubInstance" : "grp_atan2_cordic_float_s_fu_217", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "6", "SubInstance" : "grp_atan2_cordic_float_s_fu_207", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "28", "SubInstance" : "grp_generic_asin_float_s_fu_236", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "27", "Inst_end_state" : "28"},
					{"ID" : "22", "SubInstance" : "grp_generic_asin_float_s_fu_229", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "28", "Inst_end_state" : "29"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.Phasors_re_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.Phasors_im_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.DoAs_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_199", "Parent" : "0", "Child" : ["5"],
		"CDFG" : "retrieve_doas_3_Pipeline_VITIS_LOOP_18_1",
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
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixPhiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "Phasors_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "Phasors_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_18_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_199.flow_control_loop_pipe_sequential_init_U", "Parent" : "4"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_207", "Parent" : "0", "Child" : ["7", "12", "13"],
		"CDFG" : "atan2_cordic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "65",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_atan2_generic_float_s_fu_158", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158", "Parent" : "6", "Child" : ["8", "11"],
		"CDFG" : "atan2_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "53",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "grp_atan2_generic_float_Pipeline_1_fu_120", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120", "Parent" : "7", "Child" : ["9", "10"],
		"CDFG" : "atan2_generic_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "44", "EstimateLatencyMax" : "44",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln681", "Type" : "None", "Direction" : "I"},
			{"Name" : "z_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "9", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.cordic_ctab_table_128_U", "Parent" : "8"},
	{"ID" : "10", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "8"},
	{"ID" : "11", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158.fdiv_32ns_32ns_32_9_no_dsp_1_U1136", "Parent" : "7"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_207.fsub_32ns_32ns_32_4_full_dsp_1_U1139", "Parent" : "6"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_207.fcmp_32ns_32ns_1_2_no_dsp_1_U1140", "Parent" : "6"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_217", "Parent" : "0", "Child" : ["15", "20", "21"],
		"CDFG" : "atan2_cordic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "65",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "grp_atan2_generic_float_s_fu_158", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158", "Parent" : "14", "Child" : ["16", "19"],
		"CDFG" : "atan2_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "53",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "16", "SubInstance" : "grp_atan2_generic_float_Pipeline_1_fu_120", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "16", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120", "Parent" : "15", "Child" : ["17", "18"],
		"CDFG" : "atan2_generic_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "44", "EstimateLatencyMax" : "44",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln681", "Type" : "None", "Direction" : "I"},
			{"Name" : "z_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "17", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.cordic_ctab_table_128_U", "Parent" : "16"},
	{"ID" : "18", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "16"},
	{"ID" : "19", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158.fdiv_32ns_32ns_32_9_no_dsp_1_U1136", "Parent" : "15"},
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_217.fsub_32ns_32ns_32_4_full_dsp_1_U1139", "Parent" : "14"},
	{"ID" : "21", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_atan2_cordic_float_s_fu_217.fcmp_32ns_32ns_1_2_no_dsp_1_U1140", "Parent" : "14"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_229", "Parent" : "0", "Child" : ["23", "26", "27"],
		"CDFG" : "generic_asin_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "60",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "in_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_generic_asin_float_Pipeline_1_fu_169", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}]},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_229.grp_generic_asin_float_Pipeline_1_fu_169", "Parent" : "22", "Child" : ["24", "25"],
		"CDFG" : "generic_asin_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "55", "EstimateLatencyMax" : "55",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "t_ph", "Type" : "None", "Direction" : "I"},
			{"Name" : "tz_0_0_0_08_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_229.grp_generic_asin_float_Pipeline_1_fu_169.cordic_apfixed_circ_table_arctan_128_U", "Parent" : "23"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_229.grp_generic_asin_float_Pipeline_1_fu_169.flow_control_loop_pipe_sequential_init_U", "Parent" : "23"},
	{"ID" : "26", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_229.fpext_32ns_64_2_no_dsp_1_U1145", "Parent" : "22"},
	{"ID" : "27", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_229.sparsemux_11_4_55_1_1_U1146", "Parent" : "22"},
	{"ID" : "28", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_236", "Parent" : "0", "Child" : ["29", "32", "33"],
		"CDFG" : "generic_asin_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "60",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "in_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "29", "SubInstance" : "grp_generic_asin_float_Pipeline_1_fu_169", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}]},
	{"ID" : "29", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_236.grp_generic_asin_float_Pipeline_1_fu_169", "Parent" : "28", "Child" : ["30", "31"],
		"CDFG" : "generic_asin_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "55", "EstimateLatencyMax" : "55",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "t_ph", "Type" : "None", "Direction" : "I"},
			{"Name" : "tz_0_0_0_08_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_236.grp_generic_asin_float_Pipeline_1_fu_169.cordic_apfixed_circ_table_arctan_128_U", "Parent" : "29"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_236.grp_generic_asin_float_Pipeline_1_fu_169.flow_control_loop_pipe_sequential_init_U", "Parent" : "29"},
	{"ID" : "32", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_236.fpext_32ns_64_2_no_dsp_1_U1145", "Parent" : "28"},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generic_asin_float_s_fu_236.sparsemux_11_4_55_1_1_U1146", "Parent" : "28"},
	{"ID" : "34", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_37_3_fu_243", "Parent" : "0", "Child" : ["35"],
		"CDFG" : "retrieve_doas_3_Pipeline_VITIS_LOOP_37_3",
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
			{"Name" : "DoAs", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorDoAsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_37_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_37_3_fu_243.flow_control_loop_pipe_sequential_init_U", "Parent" : "34"},
	{"ID" : "36", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1151", "Parent" : "0"},
	{"ID" : "37", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1152", "Parent" : "0"},
	{"ID" : "38", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_9_no_dsp_1_U1153", "Parent" : "0"},
	{"ID" : "39", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_9_no_dsp_1_U1154", "Parent" : "0"},
	{"ID" : "40", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_2_no_dsp_1_U1155", "Parent" : "0"},
	{"ID" : "41", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_2_no_dsp_1_U1156", "Parent" : "0"},
	{"ID" : "42", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_2_no_dsp_1_U1157", "Parent" : "0"},
	{"ID" : "43", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_2_no_dsp_1_U1158", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	retrieve_doas_3_s {
		args_Delta {Type I LastRead 0 FirstWrite -1}
		args_frequency {Type I LastRead 0 FirstWrite -1}
		args_c {Type I LastRead 0 FirstWrite -1}
		matrixPhiStrm {Type I LastRead 1 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	retrieve_doas_3_Pipeline_VITIS_LOOP_18_1 {
		matrixPhiStrm {Type I LastRead 1 FirstWrite -1}
		Phasors_re {Type O LastRead -1 FirstWrite 1}
		Phasors_im {Type O LastRead -1 FirstWrite 1}}
	atan2_cordic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_Pipeline_1 {
		y_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln681 {Type I LastRead 0 FirstWrite -1}
		z_out {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_cordic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_Pipeline_1 {
		y_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln681 {Type I LastRead 0 FirstWrite -1}
		z_out {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_s {
		in_r {Type I LastRead 0 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_Pipeline_1 {
		t_ph {Type I LastRead 0 FirstWrite -1}
		tz_0_0_0_08_i_out {Type O LastRead -1 FirstWrite 0}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_s {
		in_r {Type I LastRead 0 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_Pipeline_1 {
		t_ph {Type I LastRead 0 FirstWrite -1}
		tz_0_0_0_08_i_out {Type O LastRead -1 FirstWrite 0}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	retrieve_doas_3_Pipeline_VITIS_LOOP_37_3 {
		DoAs {Type I LastRead 0 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "52", "Max" : "294"}
	, {"Name" : "Interval", "Min" : "52", "Max" : "294"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	args_Delta { ap_fifo {  { args_Delta_dout fifo_data_in 0 32 }  { args_Delta_num_data_valid fifo_status_num_data_valid 0 5 }  { args_Delta_fifo_cap fifo_update 0 5 }  { args_Delta_empty_n fifo_status 0 1 }  { args_Delta_read fifo_port_we 1 1 } } }
	args_frequency { ap_fifo {  { args_frequency_dout fifo_data_in 0 32 }  { args_frequency_num_data_valid fifo_status_num_data_valid 0 5 }  { args_frequency_fifo_cap fifo_update 0 5 }  { args_frequency_empty_n fifo_status 0 1 }  { args_frequency_read fifo_port_we 1 1 } } }
	args_c { ap_fifo {  { args_c_dout fifo_data_in 0 32 }  { args_c_num_data_valid fifo_status_num_data_valid 0 5 }  { args_c_fifo_cap fifo_update 0 5 }  { args_c_empty_n fifo_status 0 1 }  { args_c_read fifo_port_we 1 1 } } }
	matrixPhiStrm { ap_fifo {  { matrixPhiStrm_dout fifo_data_in 0 64 }  { matrixPhiStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixPhiStrm_fifo_cap fifo_update 0 5 }  { matrixPhiStrm_empty_n fifo_status 0 1 }  { matrixPhiStrm_read fifo_port_we 1 1 } } }
	vectorDoAsStrm { ap_fifo {  { vectorDoAsStrm_din fifo_data_in 1 32 }  { vectorDoAsStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { vectorDoAsStrm_fifo_cap fifo_update 0 3 }  { vectorDoAsStrm_full_n fifo_status 0 1 }  { vectorDoAsStrm_write fifo_port_we 1 1 } } }
}
