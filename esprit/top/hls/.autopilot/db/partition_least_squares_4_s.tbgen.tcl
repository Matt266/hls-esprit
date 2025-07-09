set moduleName partition_least_squares_4_s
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
set C_modelName {partition_least_squares<4>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ p_read int 32 regular  }
	{ matrixCovarianceEigvecsStrm int 64 regular {fifo 0 volatile }  }
	{ matrixTempLeastSquaresAStrm int 64 regular {fifo 1 volatile }  }
	{ matrixLeastSquaresBStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "p_read", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "matrixCovarianceEigvecsStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixTempLeastSquaresAStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixLeastSquaresBStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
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
	{ matrixCovarianceEigvecsStrm_dout sc_in sc_lv 64 signal 1 } 
	{ matrixCovarianceEigvecsStrm_num_data_valid sc_in sc_lv 5 signal 1 } 
	{ matrixCovarianceEigvecsStrm_fifo_cap sc_in sc_lv 5 signal 1 } 
	{ matrixCovarianceEigvecsStrm_empty_n sc_in sc_logic 1 signal 1 } 
	{ matrixCovarianceEigvecsStrm_read sc_out sc_logic 1 signal 1 } 
	{ matrixTempLeastSquaresAStrm_din sc_out sc_lv 64 signal 2 } 
	{ matrixTempLeastSquaresAStrm_num_data_valid sc_in sc_lv 5 signal 2 } 
	{ matrixTempLeastSquaresAStrm_fifo_cap sc_in sc_lv 5 signal 2 } 
	{ matrixTempLeastSquaresAStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ matrixTempLeastSquaresAStrm_write sc_out sc_logic 1 signal 2 } 
	{ matrixLeastSquaresBStrm_din sc_out sc_lv 64 signal 3 } 
	{ matrixLeastSquaresBStrm_num_data_valid sc_in sc_lv 5 signal 3 } 
	{ matrixLeastSquaresBStrm_fifo_cap sc_in sc_lv 5 signal 3 } 
	{ matrixLeastSquaresBStrm_full_n sc_in sc_logic 1 signal 3 } 
	{ matrixLeastSquaresBStrm_write sc_out sc_logic 1 signal 3 } 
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
 	{ "name": "matrixCovarianceEigvecsStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "dout" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "empty_n" }} , 
 	{ "name": "matrixCovarianceEigvecsStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceEigvecsStrm", "role": "read" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "din" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "full_n" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "write" }} , 
 	{ "name": "matrixLeastSquaresBStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "din" }} , 
 	{ "name": "matrixLeastSquaresBStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixLeastSquaresBStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixLeastSquaresBStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "full_n" }} , 
 	{ "name": "matrixLeastSquaresBStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "9", "11"],
		"CDFG" : "partition_least_squares_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "46", "EstimateLatencyMax" : "46",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60", "Port" : "matrixCovarianceEigvecsStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Port" : "matrixTempLeastSquaresAStrm", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0","0"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Port" : "matrixLeastSquaresBStrm", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixEigvecs_re_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixEigvecs_im_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixA_re_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixA_im_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixB_re_U", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixB_im_U", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60", "Parent" : "0", "Child" : ["8"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2",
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
			{"Name" : "matrixEigvecs_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixEigvecs_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceEigvecsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_34_1_VITIS_LOOP_35_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60.flow_control_loop_pipe_sequential_init_U", "Parent" : "7"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68", "Parent" : "0", "Child" : ["10"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4",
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
			{"Name" : "matrixEigvecs_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixEigvecs_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixA_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixA_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixB_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixB_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_41_3_VITIS_LOOP_42_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68.flow_control_loop_pipe_sequential_init_U", "Parent" : "9"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Parent" : "0", "Child" : ["12"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6",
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
			{"Name" : "matrixA_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixA_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixB_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixB_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTempLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresBStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_61_5_VITIS_LOOP_62_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.flow_control_loop_pipe_sequential_init_U", "Parent" : "11"}]}


set ArgLastReadFirstWriteLatency {
	partition_least_squares_4_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		matrixCovarianceEigvecsStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempLeastSquaresAStrm {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type O LastRead -1 FirstWrite 1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2 {
		matrixEigvecs_re {Type O LastRead -1 FirstWrite 1}
		matrixEigvecs_im {Type O LastRead -1 FirstWrite 1}
		matrixCovarianceEigvecsStrm {Type I LastRead 1 FirstWrite -1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4 {
		matrixEigvecs_re {Type I LastRead 1 FirstWrite -1}
		matrixEigvecs_im {Type I LastRead 1 FirstWrite -1}
		matrixA_re {Type O LastRead -1 FirstWrite 1}
		matrixA_im {Type O LastRead -1 FirstWrite 1}
		matrixB_re {Type O LastRead -1 FirstWrite 1}
		matrixB_im {Type O LastRead -1 FirstWrite 1}
		p_read {Type I LastRead 0 FirstWrite -1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6 {
		matrixA_re {Type I LastRead 0 FirstWrite -1}
		matrixA_im {Type I LastRead 0 FirstWrite -1}
		matrixB_re {Type I LastRead 0 FirstWrite -1}
		matrixB_im {Type I LastRead 0 FirstWrite -1}
		matrixTempLeastSquaresAStrm {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "46", "Max" : "46"}
	, {"Name" : "Interval", "Min" : "46", "Max" : "46"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	p_read { ap_none {  { p_read in_data 0 32 } } }
	matrixCovarianceEigvecsStrm { ap_fifo {  { matrixCovarianceEigvecsStrm_dout fifo_data_in 0 64 }  { matrixCovarianceEigvecsStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixCovarianceEigvecsStrm_fifo_cap fifo_update 0 5 }  { matrixCovarianceEigvecsStrm_empty_n fifo_status 0 1 }  { matrixCovarianceEigvecsStrm_read fifo_port_we 1 1 } } }
	matrixTempLeastSquaresAStrm { ap_fifo {  { matrixTempLeastSquaresAStrm_din fifo_data_in 1 64 }  { matrixTempLeastSquaresAStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixTempLeastSquaresAStrm_fifo_cap fifo_update 0 5 }  { matrixTempLeastSquaresAStrm_full_n fifo_status 0 1 }  { matrixTempLeastSquaresAStrm_write fifo_port_we 1 1 } } }
	matrixLeastSquaresBStrm { ap_fifo {  { matrixLeastSquaresBStrm_din fifo_data_in 1 64 }  { matrixLeastSquaresBStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixLeastSquaresBStrm_fifo_cap fifo_update 0 5 }  { matrixLeastSquaresBStrm_full_n fifo_status 0 1 }  { matrixLeastSquaresBStrm_write fifo_port_we 1 1 } } }
}
