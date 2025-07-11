set moduleName package_output_4_Pipeline_VITIS_LOOP_47_2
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
set C_modelName {package_output<4>_Pipeline_VITIS_LOOP_47_2}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict packet_data { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict packet_last { MEM_WIDTH 1 MEM_SIZE 4 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ packet_data int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ packet_last int 1 regular {array 4 { 1 3 } 1 1 }  }
	{ outStrm_V_data_V int 32 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "packet_data", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "packet_last", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 16
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 2 } 
	{ packet_data_address0 sc_out sc_lv 2 signal 0 } 
	{ packet_data_ce0 sc_out sc_logic 1 signal 0 } 
	{ packet_data_q0 sc_in sc_lv 32 signal 0 } 
	{ packet_last_address0 sc_out sc_lv 2 signal 1 } 
	{ packet_last_ce0 sc_out sc_logic 1 signal 1 } 
	{ packet_last_q0 sc_in sc_lv 1 signal 1 } 
	{ outStrm_TDATA sc_out sc_lv 32 signal 2 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 3 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "packet_data_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "packet_data", "role": "address0" }} , 
 	{ "name": "packet_data_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "packet_data", "role": "ce0" }} , 
 	{ "name": "packet_data_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "packet_data", "role": "q0" }} , 
 	{ "name": "packet_last_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "packet_last", "role": "address0" }} , 
 	{ "name": "packet_last_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "packet_last", "role": "ce0" }} , 
 	{ "name": "packet_last_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "packet_last", "role": "q0" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "package_output_4_Pipeline_VITIS_LOOP_47_2",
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
			{"Name" : "packet_data", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "packet_last", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm",
				"BlockSignal" : [
					{"Name" : "outStrm_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_47_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	package_output_4_Pipeline_VITIS_LOOP_47_2 {
		packet_data {Type I LastRead 0 FirstWrite -1}
		packet_last {Type I LastRead 0 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "6", "Max" : "6"}
	, {"Name" : "Interval", "Min" : "6", "Max" : "6"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	packet_data { ap_memory {  { packet_data_address0 mem_address 1 2 }  { packet_data_ce0 mem_ce 1 1 }  { packet_data_q0 mem_dout 0 32 } } }
	packet_last { ap_memory {  { packet_last_address0 mem_address 1 2 }  { packet_last_ce0 mem_ce 1 1 }  { packet_last_q0 mem_dout 0 1 } } }
	outStrm_V_data_V { axis {  { outStrm_TREADY out_acc 0 1 }  { outStrm_TDATA out_data 1 32 } } }
	outStrm_V_last_V { axis {  { outStrm_TVALID out_vld 1 1 }  { outStrm_TLAST out_data 1 1 } } }
}
