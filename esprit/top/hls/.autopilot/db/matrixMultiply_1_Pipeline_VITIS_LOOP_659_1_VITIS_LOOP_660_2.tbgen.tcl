set moduleName matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2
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
set C_modelName {matrixMultiply.1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict A_re { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict A_re_1 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict A_re_2 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict A_re_3 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict A_im { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict A_im_1 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict A_im_2 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict A_im_3 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ A_re float 32 regular {array 4 { 0 3 } 0 1 }  }
	{ A_re_1 float 32 regular {array 4 { 0 3 } 0 1 }  }
	{ A_re_2 float 32 regular {array 4 { 0 3 } 0 1 }  }
	{ A_re_3 float 32 regular {array 4 { 0 3 } 0 1 }  }
	{ A_im float 32 regular {array 4 { 0 3 } 0 1 }  }
	{ A_im_1 float 32 regular {array 4 { 0 3 } 0 1 }  }
	{ A_im_2 float 32 regular {array 4 { 0 3 } 0 1 }  }
	{ A_im_3 float 32 regular {array 4 { 0 3 } 0 1 }  }
	{ matrixInverseAStrm int 64 regular {fifo 0 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "A_re", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "A_re_1", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "A_re_2", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "A_re_3", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "A_im", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "A_im_1", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "A_im_2", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "A_im_3", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixInverseAStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 43
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixInverseAStrm_dout sc_in sc_lv 64 signal 8 } 
	{ matrixInverseAStrm_num_data_valid sc_in sc_lv 5 signal 8 } 
	{ matrixInverseAStrm_fifo_cap sc_in sc_lv 5 signal 8 } 
	{ matrixInverseAStrm_empty_n sc_in sc_logic 1 signal 8 } 
	{ matrixInverseAStrm_read sc_out sc_logic 1 signal 8 } 
	{ A_re_address0 sc_out sc_lv 2 signal 0 } 
	{ A_re_ce0 sc_out sc_logic 1 signal 0 } 
	{ A_re_we0 sc_out sc_logic 1 signal 0 } 
	{ A_re_d0 sc_out sc_lv 32 signal 0 } 
	{ A_re_1_address0 sc_out sc_lv 2 signal 1 } 
	{ A_re_1_ce0 sc_out sc_logic 1 signal 1 } 
	{ A_re_1_we0 sc_out sc_logic 1 signal 1 } 
	{ A_re_1_d0 sc_out sc_lv 32 signal 1 } 
	{ A_re_2_address0 sc_out sc_lv 2 signal 2 } 
	{ A_re_2_ce0 sc_out sc_logic 1 signal 2 } 
	{ A_re_2_we0 sc_out sc_logic 1 signal 2 } 
	{ A_re_2_d0 sc_out sc_lv 32 signal 2 } 
	{ A_re_3_address0 sc_out sc_lv 2 signal 3 } 
	{ A_re_3_ce0 sc_out sc_logic 1 signal 3 } 
	{ A_re_3_we0 sc_out sc_logic 1 signal 3 } 
	{ A_re_3_d0 sc_out sc_lv 32 signal 3 } 
	{ A_im_address0 sc_out sc_lv 2 signal 4 } 
	{ A_im_ce0 sc_out sc_logic 1 signal 4 } 
	{ A_im_we0 sc_out sc_logic 1 signal 4 } 
	{ A_im_d0 sc_out sc_lv 32 signal 4 } 
	{ A_im_1_address0 sc_out sc_lv 2 signal 5 } 
	{ A_im_1_ce0 sc_out sc_logic 1 signal 5 } 
	{ A_im_1_we0 sc_out sc_logic 1 signal 5 } 
	{ A_im_1_d0 sc_out sc_lv 32 signal 5 } 
	{ A_im_2_address0 sc_out sc_lv 2 signal 6 } 
	{ A_im_2_ce0 sc_out sc_logic 1 signal 6 } 
	{ A_im_2_we0 sc_out sc_logic 1 signal 6 } 
	{ A_im_2_d0 sc_out sc_lv 32 signal 6 } 
	{ A_im_3_address0 sc_out sc_lv 2 signal 7 } 
	{ A_im_3_ce0 sc_out sc_logic 1 signal 7 } 
	{ A_im_3_we0 sc_out sc_logic 1 signal 7 } 
	{ A_im_3_d0 sc_out sc_lv 32 signal 7 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixInverseAStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixInverseAStrm", "role": "dout" }} , 
 	{ "name": "matrixInverseAStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixInverseAStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixInverseAStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixInverseAStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixInverseAStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixInverseAStrm", "role": "empty_n" }} , 
 	{ "name": "matrixInverseAStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixInverseAStrm", "role": "read" }} , 
 	{ "name": "A_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re", "role": "address0" }} , 
 	{ "name": "A_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re", "role": "ce0" }} , 
 	{ "name": "A_re_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re", "role": "we0" }} , 
 	{ "name": "A_re_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re", "role": "d0" }} , 
 	{ "name": "A_re_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_1", "role": "address0" }} , 
 	{ "name": "A_re_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_1", "role": "ce0" }} , 
 	{ "name": "A_re_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_1", "role": "we0" }} , 
 	{ "name": "A_re_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_1", "role": "d0" }} , 
 	{ "name": "A_re_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_2", "role": "address0" }} , 
 	{ "name": "A_re_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_2", "role": "ce0" }} , 
 	{ "name": "A_re_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_2", "role": "we0" }} , 
 	{ "name": "A_re_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_2", "role": "d0" }} , 
 	{ "name": "A_re_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_3", "role": "address0" }} , 
 	{ "name": "A_re_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_3", "role": "ce0" }} , 
 	{ "name": "A_re_3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_3", "role": "we0" }} , 
 	{ "name": "A_re_3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_3", "role": "d0" }} , 
 	{ "name": "A_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im", "role": "address0" }} , 
 	{ "name": "A_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im", "role": "ce0" }} , 
 	{ "name": "A_im_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im", "role": "we0" }} , 
 	{ "name": "A_im_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im", "role": "d0" }} , 
 	{ "name": "A_im_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_1", "role": "address0" }} , 
 	{ "name": "A_im_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_1", "role": "ce0" }} , 
 	{ "name": "A_im_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_1", "role": "we0" }} , 
 	{ "name": "A_im_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_1", "role": "d0" }} , 
 	{ "name": "A_im_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_2", "role": "address0" }} , 
 	{ "name": "A_im_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_2", "role": "ce0" }} , 
 	{ "name": "A_im_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_2", "role": "we0" }} , 
 	{ "name": "A_im_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_2", "role": "d0" }} , 
 	{ "name": "A_im_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_3", "role": "address0" }} , 
 	{ "name": "A_im_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_3", "role": "ce0" }} , 
 	{ "name": "A_im_3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_3", "role": "we0" }} , 
 	{ "name": "A_im_3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_3", "role": "d0" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "18", "Max" : "18"}
	, {"Name" : "Interval", "Min" : "18", "Max" : "18"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	A_re { ap_memory {  { A_re_address0 mem_address 1 2 }  { A_re_ce0 mem_ce 1 1 }  { A_re_we0 mem_we 1 1 }  { A_re_d0 mem_din 1 32 } } }
	A_re_1 { ap_memory {  { A_re_1_address0 mem_address 1 2 }  { A_re_1_ce0 mem_ce 1 1 }  { A_re_1_we0 mem_we 1 1 }  { A_re_1_d0 mem_din 1 32 } } }
	A_re_2 { ap_memory {  { A_re_2_address0 mem_address 1 2 }  { A_re_2_ce0 mem_ce 1 1 }  { A_re_2_we0 mem_we 1 1 }  { A_re_2_d0 mem_din 1 32 } } }
	A_re_3 { ap_memory {  { A_re_3_address0 mem_address 1 2 }  { A_re_3_ce0 mem_ce 1 1 }  { A_re_3_we0 mem_we 1 1 }  { A_re_3_d0 mem_din 1 32 } } }
	A_im { ap_memory {  { A_im_address0 mem_address 1 2 }  { A_im_ce0 mem_ce 1 1 }  { A_im_we0 mem_we 1 1 }  { A_im_d0 mem_din 1 32 } } }
	A_im_1 { ap_memory {  { A_im_1_address0 mem_address 1 2 }  { A_im_1_ce0 mem_ce 1 1 }  { A_im_1_we0 mem_we 1 1 }  { A_im_1_d0 mem_din 1 32 } } }
	A_im_2 { ap_memory {  { A_im_2_address0 mem_address 1 2 }  { A_im_2_ce0 mem_ce 1 1 }  { A_im_2_we0 mem_we 1 1 }  { A_im_2_d0 mem_din 1 32 } } }
	A_im_3 { ap_memory {  { A_im_3_address0 mem_address 1 2 }  { A_im_3_ce0 mem_ce 1 1 }  { A_im_3_we0 mem_we 1 1 }  { A_im_3_d0 mem_din 1 32 } } }
	matrixInverseAStrm { ap_fifo {  { matrixInverseAStrm_dout fifo_data_in 0 64 }  { matrixInverseAStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixInverseAStrm_fifo_cap fifo_update 0 5 }  { matrixInverseAStrm_empty_n fifo_status 0 1 }  { matrixInverseAStrm_read fifo_port_we 1 1 } } }
}
