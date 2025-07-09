set moduleName partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set C_modelName {partition_least_squares<4>_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict matrixA_re { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict matrixA_im { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict matrixB_re { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict matrixB_im { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ matrixA_re float 32 regular {array 9 { 1 3 } 1 1 }  }
	{ matrixA_im float 32 regular {array 9 { 1 3 } 1 1 }  }
	{ matrixB_re float 32 regular {array 9 { 1 3 } 1 1 }  }
	{ matrixB_im float 32 regular {array 9 { 1 3 } 1 1 }  }
	{ matrixTempLeastSquaresAStrm int 64 regular {fifo 1 volatile }  }
	{ matrixLeastSquaresBStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixA_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "matrixA_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "matrixB_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "matrixB_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "matrixTempLeastSquaresAStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixLeastSquaresBStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 28
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixTempLeastSquaresAStrm_din sc_out sc_lv 64 signal 4 } 
	{ matrixTempLeastSquaresAStrm_num_data_valid sc_in sc_lv 5 signal 4 } 
	{ matrixTempLeastSquaresAStrm_fifo_cap sc_in sc_lv 5 signal 4 } 
	{ matrixTempLeastSquaresAStrm_full_n sc_in sc_logic 1 signal 4 } 
	{ matrixTempLeastSquaresAStrm_write sc_out sc_logic 1 signal 4 } 
	{ matrixLeastSquaresBStrm_din sc_out sc_lv 64 signal 5 } 
	{ matrixLeastSquaresBStrm_num_data_valid sc_in sc_lv 5 signal 5 } 
	{ matrixLeastSquaresBStrm_fifo_cap sc_in sc_lv 5 signal 5 } 
	{ matrixLeastSquaresBStrm_full_n sc_in sc_logic 1 signal 5 } 
	{ matrixLeastSquaresBStrm_write sc_out sc_logic 1 signal 5 } 
	{ matrixA_re_address0 sc_out sc_lv 4 signal 0 } 
	{ matrixA_re_ce0 sc_out sc_logic 1 signal 0 } 
	{ matrixA_re_q0 sc_in sc_lv 32 signal 0 } 
	{ matrixA_im_address0 sc_out sc_lv 4 signal 1 } 
	{ matrixA_im_ce0 sc_out sc_logic 1 signal 1 } 
	{ matrixA_im_q0 sc_in sc_lv 32 signal 1 } 
	{ matrixB_re_address0 sc_out sc_lv 4 signal 2 } 
	{ matrixB_re_ce0 sc_out sc_logic 1 signal 2 } 
	{ matrixB_re_q0 sc_in sc_lv 32 signal 2 } 
	{ matrixB_im_address0 sc_out sc_lv 4 signal 3 } 
	{ matrixB_im_ce0 sc_out sc_logic 1 signal 3 } 
	{ matrixB_im_q0 sc_in sc_lv 32 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "din" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "full_n" }} , 
 	{ "name": "matrixTempLeastSquaresAStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTempLeastSquaresAStrm", "role": "write" }} , 
 	{ "name": "matrixLeastSquaresBStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "din" }} , 
 	{ "name": "matrixLeastSquaresBStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixLeastSquaresBStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixLeastSquaresBStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "full_n" }} , 
 	{ "name": "matrixLeastSquaresBStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLeastSquaresBStrm", "role": "write" }} , 
 	{ "name": "matrixA_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "matrixA_re", "role": "address0" }} , 
 	{ "name": "matrixA_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixA_re", "role": "ce0" }} , 
 	{ "name": "matrixA_re_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "matrixA_re", "role": "q0" }} , 
 	{ "name": "matrixA_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "matrixA_im", "role": "address0" }} , 
 	{ "name": "matrixA_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixA_im", "role": "ce0" }} , 
 	{ "name": "matrixA_im_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "matrixA_im", "role": "q0" }} , 
 	{ "name": "matrixB_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "matrixB_re", "role": "address0" }} , 
 	{ "name": "matrixB_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixB_re", "role": "ce0" }} , 
 	{ "name": "matrixB_re_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "matrixB_re", "role": "q0" }} , 
 	{ "name": "matrixB_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "matrixB_im", "role": "address0" }} , 
 	{ "name": "matrixB_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixB_im", "role": "ce0" }} , 
 	{ "name": "matrixB_im_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "matrixB_im", "role": "q0" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6 {
		matrixA_re {Type I LastRead 0 FirstWrite -1}
		matrixA_im {Type I LastRead 0 FirstWrite -1}
		matrixB_re {Type I LastRead 0 FirstWrite -1}
		matrixB_im {Type I LastRead 0 FirstWrite -1}
		matrixTempLeastSquaresAStrm {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "11", "Max" : "11"}
	, {"Name" : "Interval", "Min" : "11", "Max" : "11"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	matrixA_re { ap_memory {  { matrixA_re_address0 mem_address 1 4 }  { matrixA_re_ce0 mem_ce 1 1 }  { matrixA_re_q0 mem_dout 0 32 } } }
	matrixA_im { ap_memory {  { matrixA_im_address0 mem_address 1 4 }  { matrixA_im_ce0 mem_ce 1 1 }  { matrixA_im_q0 mem_dout 0 32 } } }
	matrixB_re { ap_memory {  { matrixB_re_address0 mem_address 1 4 }  { matrixB_re_ce0 mem_ce 1 1 }  { matrixB_re_q0 mem_dout 0 32 } } }
	matrixB_im { ap_memory {  { matrixB_im_address0 mem_address 1 4 }  { matrixB_im_ce0 mem_ce 1 1 }  { matrixB_im_q0 mem_dout 0 32 } } }
	matrixTempLeastSquaresAStrm { ap_fifo {  { matrixTempLeastSquaresAStrm_din fifo_data_in 1 64 }  { matrixTempLeastSquaresAStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixTempLeastSquaresAStrm_fifo_cap fifo_update 0 5 }  { matrixTempLeastSquaresAStrm_full_n fifo_status 0 1 }  { matrixTempLeastSquaresAStrm_write fifo_port_we 1 1 } } }
	matrixLeastSquaresBStrm { ap_fifo {  { matrixLeastSquaresBStrm_din fifo_data_in 1 64 }  { matrixLeastSquaresBStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixLeastSquaresBStrm_fifo_cap fifo_update 0 5 }  { matrixLeastSquaresBStrm_full_n fifo_status 0 1 }  { matrixLeastSquaresBStrm_write fifo_port_we 1 1 } } }
}
