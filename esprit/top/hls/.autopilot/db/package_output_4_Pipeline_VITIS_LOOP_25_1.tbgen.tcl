set moduleName package_output_4_Pipeline_VITIS_LOOP_25_1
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
set C_modelName {package_output<4>_Pipeline_VITIS_LOOP_25_1}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict packet_data { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict packet_last { MEM_WIDTH 1 MEM_SIZE 4 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ vectorDoAsStrm int 32 regular {fifo 0 volatile }  }
	{ packet_data int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ packet_last int 1 regular {array 4 { 0 3 } 0 1 }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "vectorDoAsStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "packet_data", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "packet_last", "interface" : "memory", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 19
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ vectorDoAsStrm_dout sc_in sc_lv 32 signal 0 } 
	{ vectorDoAsStrm_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ vectorDoAsStrm_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ vectorDoAsStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ vectorDoAsStrm_read sc_out sc_logic 1 signal 0 } 
	{ packet_data_address0 sc_out sc_lv 2 signal 1 } 
	{ packet_data_ce0 sc_out sc_logic 1 signal 1 } 
	{ packet_data_we0 sc_out sc_logic 1 signal 1 } 
	{ packet_data_d0 sc_out sc_lv 32 signal 1 } 
	{ packet_last_address0 sc_out sc_lv 2 signal 2 } 
	{ packet_last_ce0 sc_out sc_logic 1 signal 2 } 
	{ packet_last_we0 sc_out sc_logic 1 signal 2 } 
	{ packet_last_d0 sc_out sc_lv 1 signal 2 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "vectorDoAsStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "dout" }} , 
 	{ "name": "vectorDoAsStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "num_data_valid" }} , 
 	{ "name": "vectorDoAsStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "fifo_cap" }} , 
 	{ "name": "vectorDoAsStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "empty_n" }} , 
 	{ "name": "vectorDoAsStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "read" }} , 
 	{ "name": "packet_data_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "packet_data", "role": "address0" }} , 
 	{ "name": "packet_data_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "packet_data", "role": "ce0" }} , 
 	{ "name": "packet_data_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "packet_data", "role": "we0" }} , 
 	{ "name": "packet_data_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "packet_data", "role": "d0" }} , 
 	{ "name": "packet_last_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "packet_last", "role": "address0" }} , 
 	{ "name": "packet_last_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "packet_last", "role": "ce0" }} , 
 	{ "name": "packet_last_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "packet_last", "role": "we0" }} , 
 	{ "name": "packet_last_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "packet_last", "role": "d0" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "package_output_4_Pipeline_VITIS_LOOP_25_1",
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
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorDoAsStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "packet_data", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "packet_last", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_25_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	package_output_4_Pipeline_VITIS_LOOP_25_1 {
		vectorDoAsStrm {Type I LastRead 1 FirstWrite -1}
		packet_data {Type O LastRead -1 FirstWrite 1}
		packet_last {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "5", "Max" : "5"}
	, {"Name" : "Interval", "Min" : "5", "Max" : "5"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	vectorDoAsStrm { ap_fifo {  { vectorDoAsStrm_dout fifo_data_in 0 32 }  { vectorDoAsStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { vectorDoAsStrm_fifo_cap fifo_update 0 3 }  { vectorDoAsStrm_empty_n fifo_status 0 1 }  { vectorDoAsStrm_read fifo_port_we 1 1 } } }
	packet_data { ap_memory {  { packet_data_address0 mem_address 1 2 }  { packet_data_ce0 mem_ce 1 1 }  { packet_data_we0 mem_we 1 1 }  { packet_data_d0 mem_din 1 32 } } }
	packet_last { ap_memory {  { packet_last_address0 mem_address 1 2 }  { packet_last_ce0 mem_ce 1 1 }  { packet_last_we0 mem_we 1 1 }  { packet_last_d0 mem_din 1 1 } } }
}
