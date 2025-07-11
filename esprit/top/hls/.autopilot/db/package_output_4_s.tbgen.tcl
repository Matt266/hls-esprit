set moduleName package_output_4_s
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
set C_modelName {package_output<4>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ args_axis_packet_size int 32 regular {fifo 0}  }
	{ numberSources int 32 regular {pointer 0}  }
	{ vectorDoAsStrm int 32 regular {fifo 0 volatile }  }
	{ outStrm_V_data_V int 32 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "args_axis_packet_size", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "numberSources", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "vectorDoAsStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 22
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ args_axis_packet_size_dout sc_in sc_lv 32 signal 0 } 
	{ args_axis_packet_size_num_data_valid sc_in sc_lv 4 signal 0 } 
	{ args_axis_packet_size_fifo_cap sc_in sc_lv 4 signal 0 } 
	{ args_axis_packet_size_empty_n sc_in sc_logic 1 signal 0 } 
	{ args_axis_packet_size_read sc_out sc_logic 1 signal 0 } 
	{ numberSources sc_in sc_lv 32 signal 1 } 
	{ vectorDoAsStrm_dout sc_in sc_lv 32 signal 2 } 
	{ vectorDoAsStrm_num_data_valid sc_in sc_lv 3 signal 2 } 
	{ vectorDoAsStrm_fifo_cap sc_in sc_lv 3 signal 2 } 
	{ vectorDoAsStrm_empty_n sc_in sc_logic 1 signal 2 } 
	{ vectorDoAsStrm_read sc_out sc_logic 1 signal 2 } 
	{ outStrm_TDATA sc_out sc_lv 32 signal 3 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 4 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 4 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 4 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "args_axis_packet_size_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "args_axis_packet_size", "role": "dout" }} , 
 	{ "name": "args_axis_packet_size_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "args_axis_packet_size", "role": "num_data_valid" }} , 
 	{ "name": "args_axis_packet_size_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "args_axis_packet_size", "role": "fifo_cap" }} , 
 	{ "name": "args_axis_packet_size_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_axis_packet_size", "role": "empty_n" }} , 
 	{ "name": "args_axis_packet_size_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_axis_packet_size", "role": "read" }} , 
 	{ "name": "numberSources", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "numberSources", "role": "default" }} , 
 	{ "name": "vectorDoAsStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "dout" }} , 
 	{ "name": "vectorDoAsStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "num_data_valid" }} , 
 	{ "name": "vectorDoAsStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "fifo_cap" }} , 
 	{ "name": "vectorDoAsStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "empty_n" }} , 
 	{ "name": "vectorDoAsStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "read" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "5", "7", "8"],
		"CDFG" : "package_output_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "17", "EstimateLatencyMax" : "17",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "args_axis_packet_size", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "5", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_axis_packet_size_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "numberSources", "Type" : "None", "Direction" : "I", "DependentProc" : ["0","-1"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0","-1"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_123", "Port" : "vectorDoAsStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_package_output_4_Pipeline_VITIS_LOOP_47_2_fu_131", "Port" : "outStrm_V_data_V", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_package_output_4_Pipeline_VITIS_LOOP_47_2_fu_131", "Port" : "outStrm_V_last_V", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "count", "Type" : "OVld", "Direction" : "IO"}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.packet_data_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.packet_last_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_123", "Parent" : "0", "Child" : ["4"],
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
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_123.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_package_output_4_Pipeline_VITIS_LOOP_47_2_fu_131", "Parent" : "0", "Child" : ["6"],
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
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_package_output_4_Pipeline_VITIS_LOOP_47_2_fu_131.flow_control_loop_pipe_sequential_init_U", "Parent" : "5"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_data_V_U", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_outStrm_V_last_V_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	package_output_4_s {
		args_axis_packet_size {Type I LastRead 0 FirstWrite -1}
		numberSources {Type I LastRead 0 FirstWrite -1}
		vectorDoAsStrm {Type I LastRead 1 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}
		count {Type IO LastRead -1 FirstWrite -1}}
	package_output_4_Pipeline_VITIS_LOOP_25_1 {
		vectorDoAsStrm {Type I LastRead 1 FirstWrite -1}
		packet_data {Type O LastRead -1 FirstWrite 1}
		packet_last {Type O LastRead -1 FirstWrite 0}}
	package_output_4_Pipeline_VITIS_LOOP_47_2 {
		packet_data {Type I LastRead 0 FirstWrite -1}
		packet_last {Type I LastRead 0 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "17", "Max" : "17"}
	, {"Name" : "Interval", "Min" : "17", "Max" : "17"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	args_axis_packet_size { ap_fifo {  { args_axis_packet_size_dout fifo_data_in 0 32 }  { args_axis_packet_size_num_data_valid fifo_status_num_data_valid 0 4 }  { args_axis_packet_size_fifo_cap fifo_update 0 4 }  { args_axis_packet_size_empty_n fifo_status 0 1 }  { args_axis_packet_size_read fifo_port_we 1 1 } } }
	numberSources { ap_none {  { numberSources in_data 0 32 } } }
	vectorDoAsStrm { ap_fifo {  { vectorDoAsStrm_dout fifo_data_in 0 32 }  { vectorDoAsStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { vectorDoAsStrm_fifo_cap fifo_update 0 3 }  { vectorDoAsStrm_empty_n fifo_status 0 1 }  { vectorDoAsStrm_read fifo_port_we 1 1 } } }
	outStrm_V_data_V { axis {  { outStrm_TDATA out_data 1 32 } } }
	outStrm_V_last_V { axis {  { outStrm_TVALID out_vld 1 1 }  { outStrm_TREADY out_acc 0 1 }  { outStrm_TLAST out_data 1 1 } } }
}
