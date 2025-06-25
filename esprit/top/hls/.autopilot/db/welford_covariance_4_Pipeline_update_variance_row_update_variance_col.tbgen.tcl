set moduleName welford_covariance_4_Pipeline_update_variance_row_update_variance_col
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
set C_modelName {welford_covariance<4>_Pipeline_update_variance_row_update_variance_col}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict X_re { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict X_im { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict mean_re { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict mean_im { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict R_re { MEM_WIDTH 32 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict R_im { MEM_WIDTH 32 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict mean_next_re { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict mean_next_im { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ X_re float 32 regular {array 4 { 1 1 } 1 1 }  }
	{ X_im float 32 regular {array 4 { 1 1 } 1 1 }  }
	{ mean_re float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ mean_im float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ R_re float 32 regular {array 16 { 0 1 } 1 1 }  }
	{ R_im float 32 regular {array 16 { 0 1 } 1 1 }  }
	{ mean_next_re float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ mean_next_im float 32 regular {array 4 { 1 3 } 1 1 }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "X_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "X_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mean_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mean_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "mean_next_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mean_next_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 64
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ X_re_address0 sc_out sc_lv 2 signal 0 } 
	{ X_re_ce0 sc_out sc_logic 1 signal 0 } 
	{ X_re_q0 sc_in sc_lv 32 signal 0 } 
	{ X_re_address1 sc_out sc_lv 2 signal 0 } 
	{ X_re_ce1 sc_out sc_logic 1 signal 0 } 
	{ X_re_q1 sc_in sc_lv 32 signal 0 } 
	{ X_im_address0 sc_out sc_lv 2 signal 1 } 
	{ X_im_ce0 sc_out sc_logic 1 signal 1 } 
	{ X_im_q0 sc_in sc_lv 32 signal 1 } 
	{ X_im_address1 sc_out sc_lv 2 signal 1 } 
	{ X_im_ce1 sc_out sc_logic 1 signal 1 } 
	{ X_im_q1 sc_in sc_lv 32 signal 1 } 
	{ mean_re_address0 sc_out sc_lv 2 signal 2 } 
	{ mean_re_ce0 sc_out sc_logic 1 signal 2 } 
	{ mean_re_q0 sc_in sc_lv 32 signal 2 } 
	{ mean_im_address0 sc_out sc_lv 2 signal 3 } 
	{ mean_im_ce0 sc_out sc_logic 1 signal 3 } 
	{ mean_im_q0 sc_in sc_lv 32 signal 3 } 
	{ R_re_address0 sc_out sc_lv 4 signal 4 } 
	{ R_re_ce0 sc_out sc_logic 1 signal 4 } 
	{ R_re_we0 sc_out sc_logic 1 signal 4 } 
	{ R_re_d0 sc_out sc_lv 32 signal 4 } 
	{ R_re_address1 sc_out sc_lv 4 signal 4 } 
	{ R_re_ce1 sc_out sc_logic 1 signal 4 } 
	{ R_re_q1 sc_in sc_lv 32 signal 4 } 
	{ R_im_address0 sc_out sc_lv 4 signal 5 } 
	{ R_im_ce0 sc_out sc_logic 1 signal 5 } 
	{ R_im_we0 sc_out sc_logic 1 signal 5 } 
	{ R_im_d0 sc_out sc_lv 32 signal 5 } 
	{ R_im_address1 sc_out sc_lv 4 signal 5 } 
	{ R_im_ce1 sc_out sc_logic 1 signal 5 } 
	{ R_im_q1 sc_in sc_lv 32 signal 5 } 
	{ mean_next_re_address0 sc_out sc_lv 2 signal 6 } 
	{ mean_next_re_ce0 sc_out sc_logic 1 signal 6 } 
	{ mean_next_re_q0 sc_in sc_lv 32 signal 6 } 
	{ mean_next_im_address0 sc_out sc_lv 2 signal 7 } 
	{ mean_next_im_ce0 sc_out sc_logic 1 signal 7 } 
	{ mean_next_im_q0 sc_in sc_lv 32 signal 7 } 
	{ grp_fu_416_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_416_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_416_p_opcode sc_out sc_lv 2 signal -1 } 
	{ grp_fu_416_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_416_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_420_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_420_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_420_p_opcode sc_out sc_lv 2 signal -1 } 
	{ grp_fu_420_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_420_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_424_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_424_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_424_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_424_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_424_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_428_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_428_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_428_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_428_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_428_p_ce sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "X_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "X_re", "role": "address0" }} , 
 	{ "name": "X_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "X_re", "role": "ce0" }} , 
 	{ "name": "X_re_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "X_re", "role": "q0" }} , 
 	{ "name": "X_re_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "X_re", "role": "address1" }} , 
 	{ "name": "X_re_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "X_re", "role": "ce1" }} , 
 	{ "name": "X_re_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "X_re", "role": "q1" }} , 
 	{ "name": "X_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "X_im", "role": "address0" }} , 
 	{ "name": "X_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "X_im", "role": "ce0" }} , 
 	{ "name": "X_im_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "X_im", "role": "q0" }} , 
 	{ "name": "X_im_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "X_im", "role": "address1" }} , 
 	{ "name": "X_im_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "X_im", "role": "ce1" }} , 
 	{ "name": "X_im_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "X_im", "role": "q1" }} , 
 	{ "name": "mean_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "mean_re", "role": "address0" }} , 
 	{ "name": "mean_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mean_re", "role": "ce0" }} , 
 	{ "name": "mean_re_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mean_re", "role": "q0" }} , 
 	{ "name": "mean_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "mean_im", "role": "address0" }} , 
 	{ "name": "mean_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mean_im", "role": "ce0" }} , 
 	{ "name": "mean_im_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mean_im", "role": "q0" }} , 
 	{ "name": "R_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "R_re", "role": "address0" }} , 
 	{ "name": "R_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "R_re", "role": "ce0" }} , 
 	{ "name": "R_re_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "R_re", "role": "we0" }} , 
 	{ "name": "R_re_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re", "role": "d0" }} , 
 	{ "name": "R_re_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "R_re", "role": "address1" }} , 
 	{ "name": "R_re_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "R_re", "role": "ce1" }} , 
 	{ "name": "R_re_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re", "role": "q1" }} , 
 	{ "name": "R_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "R_im", "role": "address0" }} , 
 	{ "name": "R_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "R_im", "role": "ce0" }} , 
 	{ "name": "R_im_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "R_im", "role": "we0" }} , 
 	{ "name": "R_im_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im", "role": "d0" }} , 
 	{ "name": "R_im_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "R_im", "role": "address1" }} , 
 	{ "name": "R_im_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "R_im", "role": "ce1" }} , 
 	{ "name": "R_im_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im", "role": "q1" }} , 
 	{ "name": "mean_next_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "mean_next_re", "role": "address0" }} , 
 	{ "name": "mean_next_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mean_next_re", "role": "ce0" }} , 
 	{ "name": "mean_next_re_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mean_next_re", "role": "q0" }} , 
 	{ "name": "mean_next_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "mean_next_im", "role": "address0" }} , 
 	{ "name": "mean_next_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mean_next_im", "role": "ce0" }} , 
 	{ "name": "mean_next_im_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mean_next_im", "role": "q0" }} , 
 	{ "name": "grp_fu_416_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_416_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_416_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_416_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_416_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "grp_fu_416_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_416_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_416_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_416_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_416_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_420_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_420_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_420_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_420_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_420_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "grp_fu_420_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_420_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_420_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_420_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_420_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_424_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_424_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_424_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_424_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_424_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_424_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_424_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_424_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_424_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_424_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_428_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_428_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_428_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_428_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_428_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_428_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_428_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_428_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_428_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_428_p_ce", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9"],
		"CDFG" : "welford_covariance_4_Pipeline_update_variance_row_update_variance_col",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "25", "EstimateLatencyMax" : "25",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "X_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "X_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mean_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mean_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "R_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "R_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "mean_next_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mean_next_im", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_variance_row_update_variance_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter8", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter8", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_2_full_dsp_1_U32", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_2_full_dsp_1_U33", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_2_full_dsp_1_U34", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_2_full_dsp_1_U35", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_2_max_dsp_1_U36", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_2_max_dsp_1_U37", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_2_max_dsp_1_U38", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_2_max_dsp_1_U39", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	welford_covariance_4_Pipeline_update_variance_row_update_variance_col {
		X_re {Type I LastRead 1 FirstWrite -1}
		X_im {Type I LastRead 1 FirstWrite -1}
		mean_re {Type I LastRead 0 FirstWrite -1}
		mean_im {Type I LastRead 0 FirstWrite -1}
		R_re {Type IO LastRead 6 FirstWrite 8}
		R_im {Type IO LastRead 6 FirstWrite 8}
		mean_next_re {Type I LastRead 0 FirstWrite -1}
		mean_next_im {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "25", "Max" : "25"}
	, {"Name" : "Interval", "Min" : "25", "Max" : "25"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	X_re { ap_memory {  { X_re_address0 mem_address 1 2 }  { X_re_ce0 mem_ce 1 1 }  { X_re_q0 mem_dout 0 32 }  { X_re_address1 MemPortADDR2 1 2 }  { X_re_ce1 MemPortCE2 1 1 }  { X_re_q1 MemPortDOUT2 0 32 } } }
	X_im { ap_memory {  { X_im_address0 mem_address 1 2 }  { X_im_ce0 mem_ce 1 1 }  { X_im_q0 mem_dout 0 32 }  { X_im_address1 MemPortADDR2 1 2 }  { X_im_ce1 MemPortCE2 1 1 }  { X_im_q1 MemPortDOUT2 0 32 } } }
	mean_re { ap_memory {  { mean_re_address0 mem_address 1 2 }  { mean_re_ce0 mem_ce 1 1 }  { mean_re_q0 mem_dout 0 32 } } }
	mean_im { ap_memory {  { mean_im_address0 mem_address 1 2 }  { mean_im_ce0 mem_ce 1 1 }  { mean_im_q0 mem_dout 0 32 } } }
	R_re { ap_memory {  { R_re_address0 mem_address 1 4 }  { R_re_ce0 mem_ce 1 1 }  { R_re_we0 mem_we 1 1 }  { R_re_d0 mem_din 1 32 }  { R_re_address1 MemPortADDR2 1 4 }  { R_re_ce1 MemPortCE2 1 1 }  { R_re_q1 MemPortDOUT2 0 32 } } }
	R_im { ap_memory {  { R_im_address0 mem_address 1 4 }  { R_im_ce0 mem_ce 1 1 }  { R_im_we0 mem_we 1 1 }  { R_im_d0 mem_din 1 32 }  { R_im_address1 MemPortADDR2 1 4 }  { R_im_ce1 MemPortCE2 1 1 }  { R_im_q1 MemPortDOUT2 0 32 } } }
	mean_next_re { ap_memory {  { mean_next_re_address0 mem_address 1 2 }  { mean_next_re_ce0 mem_ce 1 1 }  { mean_next_re_q0 mem_dout 0 32 } } }
	mean_next_im { ap_memory {  { mean_next_im_address0 mem_address 1 2 }  { mean_next_im_ce0 mem_ce 1 1 }  { mean_next_im_q0 mem_dout 0 32 } } }
}
