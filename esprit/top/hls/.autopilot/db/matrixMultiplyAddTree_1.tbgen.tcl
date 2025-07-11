set moduleName matrixMultiplyAddTree_1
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
set C_modelName {matrixMultiplyAddTree.1}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict A_re_0 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_re_1 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_re_2 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_im_0 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_im_1 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_im_2 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_re_0 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_re_1 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_re_2 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_im_0 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_im_1 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_im_2 { MEM_WIDTH 32 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict C_re { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict C_im { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ A_re_0 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ A_re_1 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ A_re_2 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ A_im_0 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ A_im_1 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ A_im_2 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ B_re_0 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ B_re_1 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ B_re_2 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ B_im_0 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ B_im_1 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ B_im_2 float 32 regular {array 3 { 1 3 } 1 1 }  }
	{ C_re float 32 regular {array 9 { 0 3 } 0 1 }  }
	{ C_im float 32 regular {array 9 { 0 3 } 0 1 }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "A_re_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_re_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_re_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_re_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_im_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_im_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_im_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "C_re", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "C_im", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 50
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ A_re_0_address0 sc_out sc_lv 2 signal 0 } 
	{ A_re_0_ce0 sc_out sc_logic 1 signal 0 } 
	{ A_re_0_q0 sc_in sc_lv 32 signal 0 } 
	{ A_re_1_address0 sc_out sc_lv 2 signal 1 } 
	{ A_re_1_ce0 sc_out sc_logic 1 signal 1 } 
	{ A_re_1_q0 sc_in sc_lv 32 signal 1 } 
	{ A_re_2_address0 sc_out sc_lv 2 signal 2 } 
	{ A_re_2_ce0 sc_out sc_logic 1 signal 2 } 
	{ A_re_2_q0 sc_in sc_lv 32 signal 2 } 
	{ A_im_0_address0 sc_out sc_lv 2 signal 3 } 
	{ A_im_0_ce0 sc_out sc_logic 1 signal 3 } 
	{ A_im_0_q0 sc_in sc_lv 32 signal 3 } 
	{ A_im_1_address0 sc_out sc_lv 2 signal 4 } 
	{ A_im_1_ce0 sc_out sc_logic 1 signal 4 } 
	{ A_im_1_q0 sc_in sc_lv 32 signal 4 } 
	{ A_im_2_address0 sc_out sc_lv 2 signal 5 } 
	{ A_im_2_ce0 sc_out sc_logic 1 signal 5 } 
	{ A_im_2_q0 sc_in sc_lv 32 signal 5 } 
	{ B_re_0_address0 sc_out sc_lv 2 signal 6 } 
	{ B_re_0_ce0 sc_out sc_logic 1 signal 6 } 
	{ B_re_0_q0 sc_in sc_lv 32 signal 6 } 
	{ B_re_1_address0 sc_out sc_lv 2 signal 7 } 
	{ B_re_1_ce0 sc_out sc_logic 1 signal 7 } 
	{ B_re_1_q0 sc_in sc_lv 32 signal 7 } 
	{ B_re_2_address0 sc_out sc_lv 2 signal 8 } 
	{ B_re_2_ce0 sc_out sc_logic 1 signal 8 } 
	{ B_re_2_q0 sc_in sc_lv 32 signal 8 } 
	{ B_im_0_address0 sc_out sc_lv 2 signal 9 } 
	{ B_im_0_ce0 sc_out sc_logic 1 signal 9 } 
	{ B_im_0_q0 sc_in sc_lv 32 signal 9 } 
	{ B_im_1_address0 sc_out sc_lv 2 signal 10 } 
	{ B_im_1_ce0 sc_out sc_logic 1 signal 10 } 
	{ B_im_1_q0 sc_in sc_lv 32 signal 10 } 
	{ B_im_2_address0 sc_out sc_lv 2 signal 11 } 
	{ B_im_2_ce0 sc_out sc_logic 1 signal 11 } 
	{ B_im_2_q0 sc_in sc_lv 32 signal 11 } 
	{ C_re_address0 sc_out sc_lv 4 signal 12 } 
	{ C_re_ce0 sc_out sc_logic 1 signal 12 } 
	{ C_re_we0 sc_out sc_logic 1 signal 12 } 
	{ C_re_d0 sc_out sc_lv 32 signal 12 } 
	{ C_im_address0 sc_out sc_lv 4 signal 13 } 
	{ C_im_ce0 sc_out sc_logic 1 signal 13 } 
	{ C_im_we0 sc_out sc_logic 1 signal 13 } 
	{ C_im_d0 sc_out sc_lv 32 signal 13 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "A_re_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_0", "role": "address0" }} , 
 	{ "name": "A_re_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_0", "role": "ce0" }} , 
 	{ "name": "A_re_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_0", "role": "q0" }} , 
 	{ "name": "A_re_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_1", "role": "address0" }} , 
 	{ "name": "A_re_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_1", "role": "ce0" }} , 
 	{ "name": "A_re_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_1", "role": "q0" }} , 
 	{ "name": "A_re_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_2", "role": "address0" }} , 
 	{ "name": "A_re_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_2", "role": "ce0" }} , 
 	{ "name": "A_re_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_2", "role": "q0" }} , 
 	{ "name": "A_im_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_0", "role": "address0" }} , 
 	{ "name": "A_im_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_0", "role": "ce0" }} , 
 	{ "name": "A_im_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_0", "role": "q0" }} , 
 	{ "name": "A_im_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_1", "role": "address0" }} , 
 	{ "name": "A_im_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_1", "role": "ce0" }} , 
 	{ "name": "A_im_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_1", "role": "q0" }} , 
 	{ "name": "A_im_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_2", "role": "address0" }} , 
 	{ "name": "A_im_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_2", "role": "ce0" }} , 
 	{ "name": "A_im_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_2", "role": "q0" }} , 
 	{ "name": "B_re_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_re_0", "role": "address0" }} , 
 	{ "name": "B_re_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_re_0", "role": "ce0" }} , 
 	{ "name": "B_re_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_re_0", "role": "q0" }} , 
 	{ "name": "B_re_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_re_1", "role": "address0" }} , 
 	{ "name": "B_re_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_re_1", "role": "ce0" }} , 
 	{ "name": "B_re_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_re_1", "role": "q0" }} , 
 	{ "name": "B_re_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_re_2", "role": "address0" }} , 
 	{ "name": "B_re_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_re_2", "role": "ce0" }} , 
 	{ "name": "B_re_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_re_2", "role": "q0" }} , 
 	{ "name": "B_im_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_im_0", "role": "address0" }} , 
 	{ "name": "B_im_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_im_0", "role": "ce0" }} , 
 	{ "name": "B_im_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_im_0", "role": "q0" }} , 
 	{ "name": "B_im_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_im_1", "role": "address0" }} , 
 	{ "name": "B_im_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_im_1", "role": "ce0" }} , 
 	{ "name": "B_im_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_im_1", "role": "q0" }} , 
 	{ "name": "B_im_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_im_2", "role": "address0" }} , 
 	{ "name": "B_im_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_im_2", "role": "ce0" }} , 
 	{ "name": "B_im_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_im_2", "role": "q0" }} , 
 	{ "name": "C_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "C_re", "role": "address0" }} , 
 	{ "name": "C_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "C_re", "role": "ce0" }} , 
 	{ "name": "C_re_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "C_re", "role": "we0" }} , 
 	{ "name": "C_re_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "C_re", "role": "d0" }} , 
 	{ "name": "C_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "C_im", "role": "address0" }} , 
 	{ "name": "C_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "C_im", "role": "ce0" }} , 
 	{ "name": "C_im_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "C_im", "role": "we0" }} , 
 	{ "name": "C_im_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "C_im", "role": "d0" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U1047", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U1048", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U1049", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U1050", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U1051", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U1052", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U1053", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U1054", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U1055", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U1056", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1057", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1058", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1059", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1060", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1061", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1062", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1063", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1064", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1065", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1066", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1067", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U1068", "Parent" : "0"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		C_im {Type O LastRead -1 FirstWrite 16}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "26", "Max" : "26"}
	, {"Name" : "Interval", "Min" : "26", "Max" : "26"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	A_re_0 { ap_memory {  { A_re_0_address0 mem_address 1 2 }  { A_re_0_ce0 mem_ce 1 1 }  { A_re_0_q0 mem_dout 0 32 } } }
	A_re_1 { ap_memory {  { A_re_1_address0 mem_address 1 2 }  { A_re_1_ce0 mem_ce 1 1 }  { A_re_1_q0 mem_dout 0 32 } } }
	A_re_2 { ap_memory {  { A_re_2_address0 mem_address 1 2 }  { A_re_2_ce0 mem_ce 1 1 }  { A_re_2_q0 mem_dout 0 32 } } }
	A_im_0 { ap_memory {  { A_im_0_address0 mem_address 1 2 }  { A_im_0_ce0 mem_ce 1 1 }  { A_im_0_q0 mem_dout 0 32 } } }
	A_im_1 { ap_memory {  { A_im_1_address0 mem_address 1 2 }  { A_im_1_ce0 mem_ce 1 1 }  { A_im_1_q0 mem_dout 0 32 } } }
	A_im_2 { ap_memory {  { A_im_2_address0 mem_address 1 2 }  { A_im_2_ce0 mem_ce 1 1 }  { A_im_2_q0 mem_dout 0 32 } } }
	B_re_0 { ap_memory {  { B_re_0_address0 mem_address 1 2 }  { B_re_0_ce0 mem_ce 1 1 }  { B_re_0_q0 mem_dout 0 32 } } }
	B_re_1 { ap_memory {  { B_re_1_address0 mem_address 1 2 }  { B_re_1_ce0 mem_ce 1 1 }  { B_re_1_q0 mem_dout 0 32 } } }
	B_re_2 { ap_memory {  { B_re_2_address0 mem_address 1 2 }  { B_re_2_ce0 mem_ce 1 1 }  { B_re_2_q0 mem_dout 0 32 } } }
	B_im_0 { ap_memory {  { B_im_0_address0 mem_address 1 2 }  { B_im_0_ce0 mem_ce 1 1 }  { B_im_0_q0 mem_dout 0 32 } } }
	B_im_1 { ap_memory {  { B_im_1_address0 mem_address 1 2 }  { B_im_1_ce0 mem_ce 1 1 }  { B_im_1_q0 mem_dout 0 32 } } }
	B_im_2 { ap_memory {  { B_im_2_address0 mem_address 1 2 }  { B_im_2_ce0 mem_ce 1 1 }  { B_im_2_q0 mem_dout 0 32 } } }
	C_re { ap_memory {  { C_re_address0 mem_address 1 4 }  { C_re_ce0 mem_ce 1 1 }  { C_re_we0 mem_we 1 1 }  { C_re_d0 mem_din 1 32 } } }
	C_im { ap_memory {  { C_im_address0 mem_address 1 4 }  { C_im_ce0 mem_ce 1 1 }  { C_im_we0 mem_we 1 1 }  { C_im_d0 mem_din 1 32 } } }
}
