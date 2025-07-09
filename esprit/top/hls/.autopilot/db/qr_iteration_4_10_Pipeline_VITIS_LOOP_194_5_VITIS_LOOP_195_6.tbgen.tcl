set moduleName qr_iteration_4_10_Pipeline_VITIS_LOOP_194_5_VITIS_LOOP_195_6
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
set C_modelName {qr_iteration<4, 10>_Pipeline_VITIS_LOOP_194_5_VITIS_LOOP_195_6}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixToutStrm int 64 regular {fifo 0 volatile }  }
	{ matrixTinStrm int 64 regular {fifo 1 volatile }  }
	{ matrixUoutStrm int 64 regular {fifo 0 volatile }  }
	{ matrixUinStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixToutStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixTinStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixUoutStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixUinStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 18
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixToutStrm_dout sc_in sc_lv 64 signal 0 } 
	{ matrixToutStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixToutStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixTinStrm_din sc_out sc_lv 64 signal 1 } 
	{ matrixTinStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ matrixTinStrm_write sc_out sc_logic 1 signal 1 } 
	{ matrixUoutStrm_dout sc_in sc_lv 64 signal 2 } 
	{ matrixUoutStrm_empty_n sc_in sc_logic 1 signal 2 } 
	{ matrixUoutStrm_read sc_out sc_logic 1 signal 2 } 
	{ matrixUinStrm_din sc_out sc_lv 64 signal 3 } 
	{ matrixUinStrm_full_n sc_in sc_logic 1 signal 3 } 
	{ matrixUinStrm_write sc_out sc_logic 1 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixToutStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "dout" }} , 
 	{ "name": "matrixToutStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "empty_n" }} , 
 	{ "name": "matrixToutStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixToutStrm", "role": "read" }} , 
 	{ "name": "matrixTinStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "din" }} , 
 	{ "name": "matrixTinStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "full_n" }} , 
 	{ "name": "matrixTinStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixTinStrm", "role": "write" }} , 
 	{ "name": "matrixUoutStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixUoutStrm", "role": "dout" }} , 
 	{ "name": "matrixUoutStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixUoutStrm", "role": "empty_n" }} , 
 	{ "name": "matrixUoutStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixUoutStrm", "role": "read" }} , 
 	{ "name": "matrixUinStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixUinStrm", "role": "din" }} , 
 	{ "name": "matrixUinStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixUinStrm", "role": "full_n" }} , 
 	{ "name": "matrixUinStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixUinStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "qr_iteration_4_10_Pipeline_VITIS_LOOP_194_5_VITIS_LOOP_195_6",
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
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUoutStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_194_5_VITIS_LOOP_195_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	qr_iteration_4_10_Pipeline_VITIS_LOOP_194_5_VITIS_LOOP_195_6 {
		matrixToutStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}
		matrixUoutStrm {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "18", "Max" : "18"}
	, {"Name" : "Interval", "Min" : "18", "Max" : "18"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	matrixToutStrm { ap_fifo {  { matrixToutStrm_dout fifo_data_in 0 64 }  { matrixToutStrm_empty_n fifo_status 0 1 }  { matrixToutStrm_read fifo_port_we 1 1 } } }
	matrixTinStrm { ap_fifo {  { matrixTinStrm_din fifo_data_in 1 64 }  { matrixTinStrm_full_n fifo_status 0 1 }  { matrixTinStrm_write fifo_port_we 1 1 } } }
	matrixUoutStrm { ap_fifo {  { matrixUoutStrm_dout fifo_data_in 0 64 }  { matrixUoutStrm_empty_n fifo_status 0 1 }  { matrixUoutStrm_read fifo_port_we 1 1 } } }
	matrixUinStrm { ap_fifo {  { matrixUinStrm_din fifo_data_in 1 64 }  { matrixUinStrm_full_n fifo_status 0 1 }  { matrixUinStrm_write fifo_port_we 1 1 } } }
}
