set moduleName welford_covariance_4_Pipeline_read_data_vector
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
set C_modelName {welford_covariance<4>_Pipeline_read_data_vector}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ mux_case_3175392 float 32 regular  }
	{ mux_case_2174386 float 32 regular  }
	{ mux_case_1173380 float 32 regular  }
	{ mux_case_0172376 float 32 regular  }
	{ mux_case_3370 float 32 regular  }
	{ mux_case_2364 float 32 regular  }
	{ mux_case_1358 float 32 regular  }
	{ mux_case_0354 float 32 regular  }
	{ vectorXStrm int 64 regular {fifo 0 volatile }  }
	{ mux_case_3175390_out float 32 regular {pointer 1}  }
	{ mux_case_2174384_out float 32 regular {pointer 1}  }
	{ mux_case_1173378_out float 32 regular {pointer 1}  }
	{ mux_case_0172374_out float 32 regular {pointer 1}  }
	{ mux_case_3368_out float 32 regular {pointer 1}  }
	{ mux_case_2362_out float 32 regular {pointer 1}  }
	{ mux_case_1356_out float 32 regular {pointer 1}  }
	{ mux_case_0352_out float 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "mux_case_3175392", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2174386", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1173380", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0172376", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3370", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2364", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1358", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0354", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "vectorXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3175390_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_2174384_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_1173378_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_0172374_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_3368_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_2362_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_1356_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_0352_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 33
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ vectorXStrm_dout sc_in sc_lv 64 signal 8 } 
	{ vectorXStrm_empty_n sc_in sc_logic 1 signal 8 } 
	{ vectorXStrm_read sc_out sc_logic 1 signal 8 } 
	{ mux_case_3175392 sc_in sc_lv 32 signal 0 } 
	{ mux_case_2174386 sc_in sc_lv 32 signal 1 } 
	{ mux_case_1173380 sc_in sc_lv 32 signal 2 } 
	{ mux_case_0172376 sc_in sc_lv 32 signal 3 } 
	{ mux_case_3370 sc_in sc_lv 32 signal 4 } 
	{ mux_case_2364 sc_in sc_lv 32 signal 5 } 
	{ mux_case_1358 sc_in sc_lv 32 signal 6 } 
	{ mux_case_0354 sc_in sc_lv 32 signal 7 } 
	{ mux_case_3175390_out sc_out sc_lv 32 signal 9 } 
	{ mux_case_3175390_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ mux_case_2174384_out sc_out sc_lv 32 signal 10 } 
	{ mux_case_2174384_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ mux_case_1173378_out sc_out sc_lv 32 signal 11 } 
	{ mux_case_1173378_out_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ mux_case_0172374_out sc_out sc_lv 32 signal 12 } 
	{ mux_case_0172374_out_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ mux_case_3368_out sc_out sc_lv 32 signal 13 } 
	{ mux_case_3368_out_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ mux_case_2362_out sc_out sc_lv 32 signal 14 } 
	{ mux_case_2362_out_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ mux_case_1356_out sc_out sc_lv 32 signal 15 } 
	{ mux_case_1356_out_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ mux_case_0352_out sc_out sc_lv 32 signal 16 } 
	{ mux_case_0352_out_ap_vld sc_out sc_logic 1 outvld 16 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "vectorXStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "dout" }} , 
 	{ "name": "vectorXStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "empty_n" }} , 
 	{ "name": "vectorXStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "read" }} , 
 	{ "name": "mux_case_3175392", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3175392", "role": "default" }} , 
 	{ "name": "mux_case_2174386", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2174386", "role": "default" }} , 
 	{ "name": "mux_case_1173380", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1173380", "role": "default" }} , 
 	{ "name": "mux_case_0172376", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0172376", "role": "default" }} , 
 	{ "name": "mux_case_3370", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3370", "role": "default" }} , 
 	{ "name": "mux_case_2364", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2364", "role": "default" }} , 
 	{ "name": "mux_case_1358", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1358", "role": "default" }} , 
 	{ "name": "mux_case_0354", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0354", "role": "default" }} , 
 	{ "name": "mux_case_3175390_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3175390_out", "role": "default" }} , 
 	{ "name": "mux_case_3175390_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_3175390_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_2174384_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2174384_out", "role": "default" }} , 
 	{ "name": "mux_case_2174384_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_2174384_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_1173378_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1173378_out", "role": "default" }} , 
 	{ "name": "mux_case_1173378_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_1173378_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_0172374_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0172374_out", "role": "default" }} , 
 	{ "name": "mux_case_0172374_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_0172374_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_3368_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3368_out", "role": "default" }} , 
 	{ "name": "mux_case_3368_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_3368_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_2362_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2362_out", "role": "default" }} , 
 	{ "name": "mux_case_2362_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_2362_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_1356_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1356_out", "role": "default" }} , 
 	{ "name": "mux_case_1356_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_1356_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_0352_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0352_out", "role": "default" }} , 
 	{ "name": "mux_case_0352_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_0352_out", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "welford_covariance_4_Pipeline_read_data_vector",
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
			{"Name" : "mux_case_3175392", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2174386", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1173380", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0172376", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3370", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2364", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1358", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0354", "Type" : "None", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorXStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "mux_case_3175390_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2174384_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1173378_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0172374_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3368_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2362_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1356_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0352_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "read_data_vector", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	welford_covariance_4_Pipeline_read_data_vector {
		mux_case_3175392 {Type I LastRead 0 FirstWrite -1}
		mux_case_2174386 {Type I LastRead 0 FirstWrite -1}
		mux_case_1173380 {Type I LastRead 0 FirstWrite -1}
		mux_case_0172376 {Type I LastRead 0 FirstWrite -1}
		mux_case_3370 {Type I LastRead 0 FirstWrite -1}
		mux_case_2364 {Type I LastRead 0 FirstWrite -1}
		mux_case_1358 {Type I LastRead 0 FirstWrite -1}
		mux_case_0354 {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		mux_case_3175390_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2174384_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1173378_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0172374_out {Type O LastRead -1 FirstWrite 0}
		mux_case_3368_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2362_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1356_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0352_out {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "6", "Max" : "6"}
	, {"Name" : "Interval", "Min" : "6", "Max" : "6"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	mux_case_3175392 { ap_none {  { mux_case_3175392 in_data 0 32 } } }
	mux_case_2174386 { ap_none {  { mux_case_2174386 in_data 0 32 } } }
	mux_case_1173380 { ap_none {  { mux_case_1173380 in_data 0 32 } } }
	mux_case_0172376 { ap_none {  { mux_case_0172376 in_data 0 32 } } }
	mux_case_3370 { ap_none {  { mux_case_3370 in_data 0 32 } } }
	mux_case_2364 { ap_none {  { mux_case_2364 in_data 0 32 } } }
	mux_case_1358 { ap_none {  { mux_case_1358 in_data 0 32 } } }
	mux_case_0354 { ap_none {  { mux_case_0354 in_data 0 32 } } }
	vectorXStrm { ap_fifo {  { vectorXStrm_dout fifo_data_in 0 64 }  { vectorXStrm_empty_n fifo_status 0 1 }  { vectorXStrm_read fifo_port_we 1 1 } } }
	mux_case_3175390_out { ap_vld {  { mux_case_3175390_out out_data 1 32 }  { mux_case_3175390_out_ap_vld out_vld 1 1 } } }
	mux_case_2174384_out { ap_vld {  { mux_case_2174384_out out_data 1 32 }  { mux_case_2174384_out_ap_vld out_vld 1 1 } } }
	mux_case_1173378_out { ap_vld {  { mux_case_1173378_out out_data 1 32 }  { mux_case_1173378_out_ap_vld out_vld 1 1 } } }
	mux_case_0172374_out { ap_vld {  { mux_case_0172374_out out_data 1 32 }  { mux_case_0172374_out_ap_vld out_vld 1 1 } } }
	mux_case_3368_out { ap_vld {  { mux_case_3368_out out_data 1 32 }  { mux_case_3368_out_ap_vld out_vld 1 1 } } }
	mux_case_2362_out { ap_vld {  { mux_case_2362_out out_data 1 32 }  { mux_case_2362_out_ap_vld out_vld 1 1 } } }
	mux_case_1356_out { ap_vld {  { mux_case_1356_out out_data 1 32 }  { mux_case_1356_out_ap_vld out_vld 1 1 } } }
	mux_case_0352_out { ap_vld {  { mux_case_0352_out out_data 1 32 }  { mux_case_0352_out_ap_vld out_vld 1 1 } } }
}
