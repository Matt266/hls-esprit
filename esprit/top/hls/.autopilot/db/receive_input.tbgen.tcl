set moduleName receive_input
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
set C_modelName {receive_input}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ p_read int 8 regular  }
	{ p_read1 int 32 regular  }
	{ in1_real int 16 regular {axi_s 0 volatile  { in1_real Data } }  }
	{ in1_imag int 16 regular {axi_s 0 volatile  { in1_imag Data } }  }
	{ in2_real int 16 regular {axi_s 0 volatile  { in2_real Data } }  }
	{ in2_imag int 16 regular {axi_s 0 volatile  { in2_imag Data } }  }
	{ in3_real int 16 regular {axi_s 0 volatile  { in3_real Data } }  }
	{ in3_imag int 16 regular {axi_s 0 volatile  { in3_imag Data } }  }
	{ in4_real int 16 regular {axi_s 0 volatile  { in4_real Data } }  }
	{ in4_imag int 16 regular {axi_s 0 volatile  { in4_imag Data } }  }
	{ vectorXStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "p_read", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "p_read1", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "in1_real", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in1_imag", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in2_real", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in2_imag", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in3_real", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in3_imag", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in4_real", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in4_imag", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "vectorXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 38
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ p_read sc_in sc_lv 8 signal 0 } 
	{ p_read1 sc_in sc_lv 32 signal 1 } 
	{ in1_real_TDATA sc_in sc_lv 16 signal 2 } 
	{ in1_real_TVALID sc_in sc_logic 1 invld 2 } 
	{ in1_real_TREADY sc_out sc_logic 1 inacc 2 } 
	{ in1_imag_TDATA sc_in sc_lv 16 signal 3 } 
	{ in1_imag_TVALID sc_in sc_logic 1 invld 3 } 
	{ in1_imag_TREADY sc_out sc_logic 1 inacc 3 } 
	{ in2_real_TDATA sc_in sc_lv 16 signal 4 } 
	{ in2_real_TVALID sc_in sc_logic 1 invld 4 } 
	{ in2_real_TREADY sc_out sc_logic 1 inacc 4 } 
	{ in2_imag_TDATA sc_in sc_lv 16 signal 5 } 
	{ in2_imag_TVALID sc_in sc_logic 1 invld 5 } 
	{ in2_imag_TREADY sc_out sc_logic 1 inacc 5 } 
	{ in3_real_TDATA sc_in sc_lv 16 signal 6 } 
	{ in3_real_TVALID sc_in sc_logic 1 invld 6 } 
	{ in3_real_TREADY sc_out sc_logic 1 inacc 6 } 
	{ in3_imag_TDATA sc_in sc_lv 16 signal 7 } 
	{ in3_imag_TVALID sc_in sc_logic 1 invld 7 } 
	{ in3_imag_TREADY sc_out sc_logic 1 inacc 7 } 
	{ in4_real_TDATA sc_in sc_lv 16 signal 8 } 
	{ in4_real_TVALID sc_in sc_logic 1 invld 8 } 
	{ in4_real_TREADY sc_out sc_logic 1 inacc 8 } 
	{ in4_imag_TDATA sc_in sc_lv 16 signal 9 } 
	{ in4_imag_TVALID sc_in sc_logic 1 invld 9 } 
	{ in4_imag_TREADY sc_out sc_logic 1 inacc 9 } 
	{ vectorXStrm_din sc_out sc_lv 64 signal 10 } 
	{ vectorXStrm_num_data_valid sc_in sc_lv 3 signal 10 } 
	{ vectorXStrm_fifo_cap sc_in sc_lv 3 signal 10 } 
	{ vectorXStrm_full_n sc_in sc_logic 1 signal 10 } 
	{ vectorXStrm_write sc_out sc_logic 1 signal 10 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "p_read", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_read", "role": "default" }} , 
 	{ "name": "p_read1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read1", "role": "default" }} , 
 	{ "name": "in1_real_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in1_real", "role": "TDATA" }} , 
 	{ "name": "in1_real_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in1_real", "role": "TVALID" }} , 
 	{ "name": "in1_real_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in1_real", "role": "TREADY" }} , 
 	{ "name": "in1_imag_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in1_imag", "role": "TDATA" }} , 
 	{ "name": "in1_imag_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in1_imag", "role": "TVALID" }} , 
 	{ "name": "in1_imag_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in1_imag", "role": "TREADY" }} , 
 	{ "name": "in2_real_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in2_real", "role": "TDATA" }} , 
 	{ "name": "in2_real_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in2_real", "role": "TVALID" }} , 
 	{ "name": "in2_real_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in2_real", "role": "TREADY" }} , 
 	{ "name": "in2_imag_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in2_imag", "role": "TDATA" }} , 
 	{ "name": "in2_imag_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in2_imag", "role": "TVALID" }} , 
 	{ "name": "in2_imag_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in2_imag", "role": "TREADY" }} , 
 	{ "name": "in3_real_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in3_real", "role": "TDATA" }} , 
 	{ "name": "in3_real_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in3_real", "role": "TVALID" }} , 
 	{ "name": "in3_real_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in3_real", "role": "TREADY" }} , 
 	{ "name": "in3_imag_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in3_imag", "role": "TDATA" }} , 
 	{ "name": "in3_imag_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in3_imag", "role": "TVALID" }} , 
 	{ "name": "in3_imag_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in3_imag", "role": "TREADY" }} , 
 	{ "name": "in4_real_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in4_real", "role": "TDATA" }} , 
 	{ "name": "in4_real_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in4_real", "role": "TVALID" }} , 
 	{ "name": "in4_real_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in4_real", "role": "TREADY" }} , 
 	{ "name": "in4_imag_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in4_imag", "role": "TDATA" }} , 
 	{ "name": "in4_imag_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in4_imag", "role": "TVALID" }} , 
 	{ "name": "in4_imag_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in4_imag", "role": "TREADY" }} , 
 	{ "name": "vectorXStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "din" }} , 
 	{ "name": "vectorXStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "num_data_valid" }} , 
 	{ "name": "vectorXStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "fifo_cap" }} , 
 	{ "name": "vectorXStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "full_n" }} , 
 	{ "name": "vectorXStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "5", "6", "7", "8", "9", "10", "11", "12"],
		"CDFG" : "receive_input",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "in1_real", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in1_real_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in1_imag", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in1_imag_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in2_real", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in2_real_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in2_imag", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in2_imag_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in3_real", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in3_real_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in3_imag", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in3_imag_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in4_real", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in4_real_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in4_imag", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in4_imag_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0","0"], "DependentChan" : "0", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396", "Port" : "vectorXStrm", "Inst_start_state" : "11", "Inst_end_state" : "12"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_73_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state12"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.in_real_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.in_imag_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396", "Parent" : "0", "Child" : ["4"],
		"CDFG" : "receive_input_Pipeline_VITIS_LOOP_84_2",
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
			{"Name" : "in_real", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "in_imag", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorXStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_84_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_in1_real_U", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_in1_imag_U", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_in2_real_U", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_in2_imag_U", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_in3_real_U", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_in3_imag_U", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_in4_real_U", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_in4_imag_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	receive_input {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		in1_real {Type I LastRead 1 FirstWrite -1}
		in1_imag {Type I LastRead 2 FirstWrite -1}
		in2_real {Type I LastRead 3 FirstWrite -1}
		in2_imag {Type I LastRead 4 FirstWrite -1}
		in3_real {Type I LastRead 5 FirstWrite -1}
		in3_imag {Type I LastRead 6 FirstWrite -1}
		in4_real {Type I LastRead 7 FirstWrite -1}
		in4_imag {Type I LastRead 8 FirstWrite -1}
		vectorXStrm {Type O LastRead -1 FirstWrite 1}}
	receive_input_Pipeline_VITIS_LOOP_84_2 {
		in_real {Type I LastRead 0 FirstWrite -1}
		in_imag {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	p_read { ap_none {  { p_read in_data 0 8 } } }
	p_read1 { ap_none {  { p_read1 in_data 0 32 } } }
	in1_real { axis {  { in1_real_TDATA in_data 0 16 }  { in1_real_TVALID in_vld 0 1 }  { in1_real_TREADY in_acc 1 1 } } }
	in1_imag { axis {  { in1_imag_TDATA in_data 0 16 }  { in1_imag_TVALID in_vld 0 1 }  { in1_imag_TREADY in_acc 1 1 } } }
	in2_real { axis {  { in2_real_TDATA in_data 0 16 }  { in2_real_TVALID in_vld 0 1 }  { in2_real_TREADY in_acc 1 1 } } }
	in2_imag { axis {  { in2_imag_TDATA in_data 0 16 }  { in2_imag_TVALID in_vld 0 1 }  { in2_imag_TREADY in_acc 1 1 } } }
	in3_real { axis {  { in3_real_TDATA in_data 0 16 }  { in3_real_TVALID in_vld 0 1 }  { in3_real_TREADY in_acc 1 1 } } }
	in3_imag { axis {  { in3_imag_TDATA in_data 0 16 }  { in3_imag_TVALID in_vld 0 1 }  { in3_imag_TREADY in_acc 1 1 } } }
	in4_real { axis {  { in4_real_TDATA in_data 0 16 }  { in4_real_TVALID in_vld 0 1 }  { in4_real_TREADY in_acc 1 1 } } }
	in4_imag { axis {  { in4_imag_TDATA in_data 0 16 }  { in4_imag_TVALID in_vld 0 1 }  { in4_imag_TREADY in_acc 1 1 } } }
	vectorXStrm { ap_fifo {  { vectorXStrm_din fifo_data_in 1 64 }  { vectorXStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { vectorXStrm_fifo_cap fifo_update 0 3 }  { vectorXStrm_full_n fifo_status 0 1 }  { vectorXStrm_write fifo_port_we 1 1 } } }
}
