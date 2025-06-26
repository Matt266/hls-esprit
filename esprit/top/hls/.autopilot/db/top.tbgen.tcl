set moduleName top
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type dataflow
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set C_modelName {top}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ args int 64 unused {axi_slave 0}  }
	{ vectorXStrm int 64 regular {fifo 0 volatile }  }
	{ vectorEigvalsStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "args", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":20}, "offset_end" : {"in":31}} , 
 	{ "Name" : "vectorXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "vectorEigvalsStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 26
set portList { 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 5 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 5 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
	{ vectorXStrm_dout sc_in sc_lv 64 signal 1 } 
	{ vectorXStrm_empty_n sc_in sc_logic 1 signal 1 } 
	{ vectorXStrm_read sc_out sc_logic 1 signal 1 } 
	{ vectorEigvalsStrm_din sc_out sc_lv 64 signal 2 } 
	{ vectorEigvalsStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ vectorEigvalsStrm_write sc_out sc_logic 1 signal 2 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"top","role":"start","value":"0","valid_bit":"0"},{"name":"top","role":"continue","value":"0","valid_bit":"4"},{"name":"top","role":"auto_start","value":"0","valid_bit":"7"},{"name":"args","role":"data","value":"20"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"top","role":"start","value":"0","valid_bit":"0"},{"name":"top","role":"done","value":"0","valid_bit":"1"},{"name":"top","role":"idle","value":"0","valid_bit":"2"},{"name":"top","role":"ready","value":"0","valid_bit":"3"},{"name":"top","role":"auto_start","value":"0","valid_bit":"7"}] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "vectorXStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "dout" }} , 
 	{ "name": "vectorXStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "empty_n" }} , 
 	{ "name": "vectorXStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "read" }} , 
 	{ "name": "vectorEigvalsStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorEigvalsStrm", "role": "din" }} , 
 	{ "name": "vectorEigvalsStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorEigvalsStrm", "role": "full_n" }} , 
 	{ "name": "vectorEigvalsStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorEigvalsStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "46", "297", "298"],
		"CDFG" : "top",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "45955", "EstimateLatencyMax" : "45955",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "2", "Name" : "welford_covariance_U0"}],
		"OutputProcess" : [
			{"ID" : "46", "Name" : "qr_iteration_U0"}],
		"Port" : [
			{"Name" : "args", "Type" : "None", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "welford_covariance_U0", "Port" : "vectorXStrm"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "46", "SubInstance" : "qr_iteration_U0", "Port" : "vectorEigvalsStrm"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.control_s_axi_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0", "Parent" : "0", "Child" : ["3", "4", "5", "6", "7", "8", "9", "10", "11", "13", "15", "17", "19", "21", "23", "25", "27", "37", "39", "40", "41", "42", "43", "44", "45"],
		"CDFG" : "welford_covariance",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "28057", "EstimateLatencyMax" : "28057",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "21", "SubInstance" : "grp_welford_covariance_Pipeline_read_data_vector_fu_251", "Port" : "vectorXStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["46"], "DependentChan" : "297", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_welford_covariance_Pipeline_output_row_output_col_fu_259", "Port" : "matrixRStrm", "Inst_start_state" : "8", "Inst_end_state" : "16"}]}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "16", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state5"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state6"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "accumulate_variance", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "16", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state15"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state16"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.X_re_U", "Parent" : "2"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.X_im_U", "Parent" : "2"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.R_re_U", "Parent" : "2"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.R_im_U", "Parent" : "2"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.mean_re_U", "Parent" : "2"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.mean_im_U", "Parent" : "2"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.mean_next_re_U", "Parent" : "2"},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.mean_next_im_U", "Parent" : "2"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_1_fu_220", "Parent" : "2", "Child" : ["12"],
		"CDFG" : "welford_covariance_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4", "EstimateLatencyMax" : "4",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "X_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "X_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_1_fu_220.flow_control_loop_pipe_sequential_init_U", "Parent" : "11"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_2_fu_226", "Parent" : "2", "Child" : ["14"],
		"CDFG" : "welford_covariance_Pipeline_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4", "EstimateLatencyMax" : "4",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "R_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "R_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_2_fu_226.flow_control_loop_pipe_sequential_init_U", "Parent" : "13"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_3_fu_232", "Parent" : "2", "Child" : ["16"],
		"CDFG" : "welford_covariance_Pipeline_3",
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
			{"Name" : "arrayinit_curidx11", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "R_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "16", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_3_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "15"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_4_fu_239", "Parent" : "2", "Child" : ["18"],
		"CDFG" : "welford_covariance_Pipeline_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4", "EstimateLatencyMax" : "4",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mean_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "mean_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_4_fu_239.flow_control_loop_pipe_sequential_init_U", "Parent" : "17"},
	{"ID" : "19", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_5_fu_245", "Parent" : "2", "Child" : ["20"],
		"CDFG" : "welford_covariance_Pipeline_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4", "EstimateLatencyMax" : "4",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mean_next_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "mean_next_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_5_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "19"},
	{"ID" : "21", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_read_data_vector_fu_251", "Parent" : "2", "Child" : ["22"],
		"CDFG" : "welford_covariance_Pipeline_read_data_vector",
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
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorXStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "X_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "X_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "read_data_vector", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "22", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_read_data_vector_fu_251.flow_control_loop_pipe_sequential_init_U", "Parent" : "21"},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_output_row_output_col_fu_259", "Parent" : "2", "Child" : ["24"],
		"CDFG" : "welford_covariance_Pipeline_output_row_output_col",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "22", "EstimateLatencyMax" : "22",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "R_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "R_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "output_row_output_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_output_row_output_col_fu_259.flow_control_loop_pipe_sequential_init_U", "Parent" : "23"},
	{"ID" : "25", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_calc_mean_next_fu_267", "Parent" : "2", "Child" : ["26"],
		"CDFG" : "welford_covariance_Pipeline_calc_mean_next",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "14", "EstimateLatencyMax" : "14",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mean_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mean_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "X_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "X_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "conv", "Type" : "None", "Direction" : "I"},
			{"Name" : "mean_next_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "mean_next_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "calc_mean_next", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter9", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter9", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_calc_mean_next_fu_267.flow_control_loop_pipe_sequential_init_U", "Parent" : "25"},
	{"ID" : "27", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278", "Parent" : "2", "Child" : ["28", "29", "30", "31", "32", "33", "34", "35", "36"],
		"CDFG" : "welford_covariance_Pipeline_update_variance_row_update_variance_col",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "22", "EstimateLatencyMax" : "22",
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
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.fsub_32ns_32ns_32_2_full_dsp_1_U32", "Parent" : "27"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.fadd_32ns_32ns_32_2_full_dsp_1_U33", "Parent" : "27"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.fadd_32ns_32ns_32_2_full_dsp_1_U34", "Parent" : "27"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.fadd_32ns_32ns_32_2_full_dsp_1_U35", "Parent" : "27"},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.fmul_32ns_32ns_32_2_max_dsp_1_U36", "Parent" : "27"},
	{"ID" : "33", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.fmul_32ns_32ns_32_2_max_dsp_1_U37", "Parent" : "27"},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.fmul_32ns_32ns_32_2_max_dsp_1_U38", "Parent" : "27"},
	{"ID" : "35", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.fmul_32ns_32ns_32_2_max_dsp_1_U39", "Parent" : "27"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278.flow_control_loop_pipe_sequential_init_U", "Parent" : "27"},
	{"ID" : "37", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_mean_fu_290", "Parent" : "2", "Child" : ["38"],
		"CDFG" : "welford_covariance_Pipeline_update_mean",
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
			{"Name" : "mean_next_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mean_next_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mean_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "mean_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "update_mean", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "38", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.grp_welford_covariance_Pipeline_update_mean_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "37"},
	{"ID" : "39", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.sitofp_32ns_32_2_no_dsp_1_U59", "Parent" : "2"},
	{"ID" : "40", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.fsub_32ns_32ns_32_2_full_dsp_1_U60", "Parent" : "2"},
	{"ID" : "41", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.fsub_32ns_32ns_32_2_full_dsp_1_U61", "Parent" : "2"},
	{"ID" : "42", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U62", "Parent" : "2"},
	{"ID" : "43", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U63", "Parent" : "2"},
	{"ID" : "44", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U64", "Parent" : "2"},
	{"ID" : "45", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U65", "Parent" : "2"},
	{"ID" : "46", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0", "Parent" : "0", "Child" : ["47", "49", "294", "296"],
		"CDFG" : "qr_iteration",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "45943", "EstimateLatencyMax" : "45943",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "2",
		"StartFifo" : "start_for_qr_iteration_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "297", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "47", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2_fu_38", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "294", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5_fu_50", "Port" : "vectorEigvalsStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "47", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2_fu_38", "Parent" : "46", "Child" : ["48"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2",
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
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_24_1_VITIS_LOOP_25_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2_fu_38.flow_control_loop_pipe_sequential_init_U", "Parent" : "47"},
	{"ID" : "49", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45", "Parent" : "46", "Child" : ["50", "264", "291", "292", "293"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_31_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "45902", "EstimateLatencyMax" : "45902",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "IO",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_i_blk_n", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "50", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "Port" : "matrixTStrm", "Inst_start_state" : "2", "Inst_end_state" : "186"},
					{"ID" : "264", "SubInstance" : "grp_matrixMultiply_fu_66", "Port" : "matrixTStrm", "Inst_start_state" : "187", "Inst_end_state" : "256"}]}],
		"SubInstanceBlock" : [
			{"SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "SubBlockPort" : ["matrixTStrm_blk_n", "matrixQStrm_blk_n", "matrixRStrm_blk_n"]},
			{"SubInstance" : "grp_matrixMultiply_fu_66", "SubBlockPort" : ["matrixRStrm_blk_n", "matrixQStrm_blk_n", "matrixTStrm_blk_n"]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_31_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "255", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58", "Parent" : "49", "Child" : ["51", "52", "53", "54", "55", "82", "111", "140", "169", "198", "227", "256", "257", "258", "259", "260", "261", "262", "263"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "165",
		"VariableLatency" : "0", "ExactLatency" : "184", "EstimateLatencyMin" : "184", "EstimateLatencyMax" : "184",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_blk_n", "Type" : "RtlPort"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlPort"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlPort"}]}]},
	{"ID" : "51", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.q_i_re_U", "Parent" : "50"},
	{"ID" : "52", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.q_i_im_U", "Parent" : "50"},
	{"ID" : "53", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.r_i_re_U", "Parent" : "50"},
	{"ID" : "54", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.r_i_im_U", "Parent" : "50"},
	{"ID" : "55", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316", "Parent" : "50", "Child" : ["56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81"],
		"CDFG" : "qrf_givens_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "18", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "extra_pass", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "56", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U80", "Parent" : "55"},
	{"ID" : "57", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U81", "Parent" : "55"},
	{"ID" : "58", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fadd_32ns_32ns_32_2_full_dsp_1_U82", "Parent" : "55"},
	{"ID" : "59", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U83", "Parent" : "55"},
	{"ID" : "60", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U84", "Parent" : "55"},
	{"ID" : "61", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U85", "Parent" : "55"},
	{"ID" : "62", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fmul_32ns_32ns_32_2_max_dsp_1_U86", "Parent" : "55"},
	{"ID" : "63", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U87", "Parent" : "55"},
	{"ID" : "64", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U88", "Parent" : "55"},
	{"ID" : "65", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U89", "Parent" : "55"},
	{"ID" : "66", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U90", "Parent" : "55"},
	{"ID" : "67", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U91", "Parent" : "55"},
	{"ID" : "68", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U92", "Parent" : "55"},
	{"ID" : "69", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fdiv_32ns_32ns_32_5_no_dsp_1_U93", "Parent" : "55"},
	{"ID" : "70", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U94", "Parent" : "55"},
	{"ID" : "71", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U95", "Parent" : "55"},
	{"ID" : "72", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U96", "Parent" : "55"},
	{"ID" : "73", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U97", "Parent" : "55"},
	{"ID" : "74", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U98", "Parent" : "55"},
	{"ID" : "75", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U99", "Parent" : "55"},
	{"ID" : "76", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U100", "Parent" : "55"},
	{"ID" : "77", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U101", "Parent" : "55"},
	{"ID" : "78", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U102", "Parent" : "55"},
	{"ID" : "79", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fcmp_32ns_32ns_1_1_no_dsp_0_U103", "Parent" : "55"},
	{"ID" : "80", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.fsqrt_32ns_32ns_32_4_no_dsp_0_U104", "Parent" : "55"},
	{"ID" : "81", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_givens_float_s_fu_2316.sparsemux_7_2_32_1_0_U105", "Parent" : "55"},
	{"ID" : "82", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333", "Parent" : "50", "Child" : ["83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110"],
		"CDFG" : "qrf_mm_or_mag_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read8", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read19", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "mag_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "use_mag", "Type" : "None", "Direction" : "I"},
			{"Name" : "extra_pass", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "83", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U114", "Parent" : "82"},
	{"ID" : "84", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U115", "Parent" : "82"},
	{"ID" : "85", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U116", "Parent" : "82"},
	{"ID" : "86", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U117", "Parent" : "82"},
	{"ID" : "87", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U118", "Parent" : "82"},
	{"ID" : "88", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U119", "Parent" : "82"},
	{"ID" : "89", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fsub_32ns_32ns_32_2_full_dsp_1_U120", "Parent" : "82"},
	{"ID" : "90", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U121", "Parent" : "82"},
	{"ID" : "91", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U122", "Parent" : "82"},
	{"ID" : "92", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U123", "Parent" : "82"},
	{"ID" : "93", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U124", "Parent" : "82"},
	{"ID" : "94", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fadd_32ns_32ns_32_2_full_dsp_1_U125", "Parent" : "82"},
	{"ID" : "95", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U126", "Parent" : "82"},
	{"ID" : "96", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U127", "Parent" : "82"},
	{"ID" : "97", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U128", "Parent" : "82"},
	{"ID" : "98", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U129", "Parent" : "82"},
	{"ID" : "99", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U130", "Parent" : "82"},
	{"ID" : "100", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U131", "Parent" : "82"},
	{"ID" : "101", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U132", "Parent" : "82"},
	{"ID" : "102", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U133", "Parent" : "82"},
	{"ID" : "103", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U134", "Parent" : "82"},
	{"ID" : "104", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "82"},
	{"ID" : "105", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "82"},
	{"ID" : "106", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "82"},
	{"ID" : "107", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "82"},
	{"ID" : "108", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U139", "Parent" : "82"},
	{"ID" : "109", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U140", "Parent" : "82"},
	{"ID" : "110", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2333.fmul_32ns_32ns_32_2_max_dsp_1_U141", "Parent" : "82"},
	{"ID" : "111", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355", "Parent" : "50", "Child" : ["112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139"],
		"CDFG" : "qrf_mm_or_mag_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read8", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read19", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "mag_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "use_mag", "Type" : "None", "Direction" : "I"},
			{"Name" : "extra_pass", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "112", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U114", "Parent" : "111"},
	{"ID" : "113", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U115", "Parent" : "111"},
	{"ID" : "114", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U116", "Parent" : "111"},
	{"ID" : "115", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U117", "Parent" : "111"},
	{"ID" : "116", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U118", "Parent" : "111"},
	{"ID" : "117", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U119", "Parent" : "111"},
	{"ID" : "118", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fsub_32ns_32ns_32_2_full_dsp_1_U120", "Parent" : "111"},
	{"ID" : "119", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U121", "Parent" : "111"},
	{"ID" : "120", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U122", "Parent" : "111"},
	{"ID" : "121", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U123", "Parent" : "111"},
	{"ID" : "122", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U124", "Parent" : "111"},
	{"ID" : "123", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fadd_32ns_32ns_32_2_full_dsp_1_U125", "Parent" : "111"},
	{"ID" : "124", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U126", "Parent" : "111"},
	{"ID" : "125", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U127", "Parent" : "111"},
	{"ID" : "126", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U128", "Parent" : "111"},
	{"ID" : "127", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U129", "Parent" : "111"},
	{"ID" : "128", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U130", "Parent" : "111"},
	{"ID" : "129", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U131", "Parent" : "111"},
	{"ID" : "130", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U132", "Parent" : "111"},
	{"ID" : "131", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U133", "Parent" : "111"},
	{"ID" : "132", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U134", "Parent" : "111"},
	{"ID" : "133", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "111"},
	{"ID" : "134", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "111"},
	{"ID" : "135", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "111"},
	{"ID" : "136", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "111"},
	{"ID" : "137", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U139", "Parent" : "111"},
	{"ID" : "138", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U140", "Parent" : "111"},
	{"ID" : "139", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_or_mag_x_complex_float_s_fu_2355.fmul_32ns_32ns_32_2_max_dsp_1_U141", "Parent" : "111"},
	{"ID" : "140", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387", "Parent" : "50", "Child" : ["141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168"],
		"CDFG" : "qrf_mm_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "141", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "140"},
	{"ID" : "142", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "140"},
	{"ID" : "143", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "140"},
	{"ID" : "144", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "140"},
	{"ID" : "145", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "140"},
	{"ID" : "146", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "140"},
	{"ID" : "147", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "140"},
	{"ID" : "148", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "140"},
	{"ID" : "149", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "140"},
	{"ID" : "150", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "140"},
	{"ID" : "151", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "140"},
	{"ID" : "152", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "140"},
	{"ID" : "153", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "140"},
	{"ID" : "154", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "140"},
	{"ID" : "155", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "140"},
	{"ID" : "156", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "140"},
	{"ID" : "157", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "140"},
	{"ID" : "158", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "140"},
	{"ID" : "159", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "140"},
	{"ID" : "160", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "140"},
	{"ID" : "161", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "140"},
	{"ID" : "162", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "140"},
	{"ID" : "163", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "140"},
	{"ID" : "164", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "140"},
	{"ID" : "165", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "140"},
	{"ID" : "166", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "140"},
	{"ID" : "167", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "140"},
	{"ID" : "168", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2387.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "140"},
	{"ID" : "169", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403", "Parent" : "50", "Child" : ["170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197"],
		"CDFG" : "qrf_mm_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "170", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "169"},
	{"ID" : "171", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "169"},
	{"ID" : "172", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "169"},
	{"ID" : "173", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "169"},
	{"ID" : "174", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "169"},
	{"ID" : "175", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "169"},
	{"ID" : "176", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "169"},
	{"ID" : "177", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "169"},
	{"ID" : "178", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "169"},
	{"ID" : "179", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "169"},
	{"ID" : "180", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "169"},
	{"ID" : "181", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "169"},
	{"ID" : "182", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "169"},
	{"ID" : "183", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "169"},
	{"ID" : "184", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "169"},
	{"ID" : "185", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "169"},
	{"ID" : "186", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "169"},
	{"ID" : "187", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "169"},
	{"ID" : "188", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "169"},
	{"ID" : "189", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "169"},
	{"ID" : "190", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "169"},
	{"ID" : "191", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "169"},
	{"ID" : "192", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "169"},
	{"ID" : "193", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "169"},
	{"ID" : "194", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "169"},
	{"ID" : "195", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "169"},
	{"ID" : "196", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "169"},
	{"ID" : "197", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2403.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "169"},
	{"ID" : "198", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419", "Parent" : "50", "Child" : ["199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225", "226"],
		"CDFG" : "qrf_mm_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "199", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "198"},
	{"ID" : "200", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "198"},
	{"ID" : "201", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "198"},
	{"ID" : "202", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "198"},
	{"ID" : "203", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "198"},
	{"ID" : "204", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "198"},
	{"ID" : "205", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "198"},
	{"ID" : "206", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "198"},
	{"ID" : "207", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "198"},
	{"ID" : "208", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "198"},
	{"ID" : "209", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "198"},
	{"ID" : "210", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "198"},
	{"ID" : "211", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "198"},
	{"ID" : "212", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "198"},
	{"ID" : "213", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "198"},
	{"ID" : "214", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "198"},
	{"ID" : "215", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "198"},
	{"ID" : "216", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "198"},
	{"ID" : "217", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "198"},
	{"ID" : "218", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "198"},
	{"ID" : "219", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "198"},
	{"ID" : "220", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "198"},
	{"ID" : "221", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "198"},
	{"ID" : "222", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "198"},
	{"ID" : "223", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "198"},
	{"ID" : "224", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "198"},
	{"ID" : "225", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "198"},
	{"ID" : "226", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2419.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "198"},
	{"ID" : "227", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435", "Parent" : "50", "Child" : ["228", "229", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "252", "253", "254", "255"],
		"CDFG" : "qrf_mm_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "3", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read6", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "a_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_im_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "228", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U159", "Parent" : "227"},
	{"ID" : "229", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U160", "Parent" : "227"},
	{"ID" : "230", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U161", "Parent" : "227"},
	{"ID" : "231", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U162", "Parent" : "227"},
	{"ID" : "232", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U163", "Parent" : "227"},
	{"ID" : "233", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U164", "Parent" : "227"},
	{"ID" : "234", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fsub_32ns_32ns_32_2_full_dsp_1_U165", "Parent" : "227"},
	{"ID" : "235", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U166", "Parent" : "227"},
	{"ID" : "236", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U167", "Parent" : "227"},
	{"ID" : "237", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U168", "Parent" : "227"},
	{"ID" : "238", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U169", "Parent" : "227"},
	{"ID" : "239", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fadd_32ns_32ns_32_2_full_dsp_1_U170", "Parent" : "227"},
	{"ID" : "240", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U171", "Parent" : "227"},
	{"ID" : "241", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U172", "Parent" : "227"},
	{"ID" : "242", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U173", "Parent" : "227"},
	{"ID" : "243", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U174", "Parent" : "227"},
	{"ID" : "244", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U175", "Parent" : "227"},
	{"ID" : "245", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "227"},
	{"ID" : "246", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "227"},
	{"ID" : "247", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "227"},
	{"ID" : "248", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "227"},
	{"ID" : "249", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U180", "Parent" : "227"},
	{"ID" : "250", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U181", "Parent" : "227"},
	{"ID" : "251", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U182", "Parent" : "227"},
	{"ID" : "252", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U183", "Parent" : "227"},
	{"ID" : "253", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U184", "Parent" : "227"},
	{"ID" : "254", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U185", "Parent" : "227"},
	{"ID" : "255", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.grp_qrf_mm_x_complex_float_s_fu_2435.fmul_32ns_32ns_32_2_max_dsp_1_U186", "Parent" : "227"},
	{"ID" : "256", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_fifo_U", "Parent" : "50"},
	{"ID" : "257", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_1_fifo_U", "Parent" : "50"},
	{"ID" : "258", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.to_rot_2_fifo_U", "Parent" : "50"},
	{"ID" : "259", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_0_fifo_U", "Parent" : "50"},
	{"ID" : "260", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_1_fifo_U", "Parent" : "50"},
	{"ID" : "261", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_2_fifo_U", "Parent" : "50"},
	{"ID" : "262", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_3_fifo_U", "Parent" : "50"},
	{"ID" : "263", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_58.rotations_4_fifo_U", "Parent" : "50"},
	{"ID" : "264", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66", "Parent" : "49", "Child" : ["265", "266", "267", "268", "269"],
		"CDFG" : "matrixMultiply",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "47",
		"VariableLatency" : "0", "ExactLatency" : "69", "EstimateLatencyMin" : "69", "EstimateLatencyMax" : "69",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlPort"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlPort"}]},
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_blk_n", "Type" : "RtlPort"}]}]},
	{"ID" : "265", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.A_re_U", "Parent" : "264"},
	{"ID" : "266", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.A_im_U", "Parent" : "264"},
	{"ID" : "267", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.B_re_U", "Parent" : "264"},
	{"ID" : "268", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.B_im_U", "Parent" : "264"},
	{"ID" : "269", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645", "Parent" : "264", "Child" : ["270", "271", "278", "285", "288"],
		"CDFG" : "matrixMultiplyAlt2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "32",
		"VariableLatency" : "0", "ExactLatency" : "38", "EstimateLatencyMin" : "38", "EstimateLatencyMax" : "38",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_re"}]},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_im"}]},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_re"}]},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Port" : "A_im"}]}]},
	{"ID" : "270", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_24", "Parent" : "269",
		"CDFG" : "GetMatrixElement_NoTranspose_4_4_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "Row", "Type" : "None", "Direction" : "I"},
			{"Name" : "Col", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "271", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44", "Parent" : "269", "Child" : ["272", "273", "274", "275", "276", "277"],
		"CDFG" : "operator_mul",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "2", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "2",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "272", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fsub_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "271"},
	{"ID" : "273", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fadd_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "271"},
	{"ID" : "274", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U217", "Parent" : "271"},
	{"ID" : "275", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U218", "Parent" : "271"},
	{"ID" : "276", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U219", "Parent" : "271"},
	{"ID" : "277", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_44.fmul_32ns_32ns_32_2_max_dsp_1_U220", "Parent" : "271"},
	{"ID" : "278", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52", "Parent" : "269", "Child" : ["279", "280", "281", "282", "283", "284"],
		"CDFG" : "operator_mul",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "2", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "2",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "279", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fsub_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "278"},
	{"ID" : "280", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fadd_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "278"},
	{"ID" : "281", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U217", "Parent" : "278"},
	{"ID" : "282", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U218", "Parent" : "278"},
	{"ID" : "283", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U219", "Parent" : "278"},
	{"ID" : "284", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_mul_fu_52.fmul_32ns_32ns_32_2_max_dsp_1_U220", "Parent" : "278"},
	{"ID" : "285", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60", "Parent" : "269", "Child" : ["286", "287"],
		"CDFG" : "operator_add",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "286", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60.fadd_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "285"},
	{"ID" : "287", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_60.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "285"},
	{"ID" : "288", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68", "Parent" : "269", "Child" : ["289", "290"],
		"CDFG" : "operator_add",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "289", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68.fadd_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "288"},
	{"ID" : "290", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.grp_matrixMultiply_fu_66.grp_matrixMultiplyAlt2_fu_645.grp_operator_add_fu_68.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "288"},
	{"ID" : "291", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.matrixQStrm_fifo_U", "Parent" : "49"},
	{"ID" : "292", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.matrixRStrm1_fifo_U", "Parent" : "49"},
	{"ID" : "293", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_31_3_fu_45.flow_control_loop_pipe_sequential_init_U", "Parent" : "49"},
	{"ID" : "294", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5_fu_50", "Parent" : "46", "Child" : ["295"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5",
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
			{"Name" : "matrixTStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorEigvalsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_42_4_VITIS_LOOP_43_5", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "295", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5_fu_50.flow_control_loop_pipe_sequential_init_U", "Parent" : "294"},
	{"ID" : "296", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.matrixTStrm_fifo_U", "Parent" : "46"},
	{"ID" : "297", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixRStrm_U", "Parent" : "0"},
	{"ID" : "298", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_qr_iteration_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	top {
		args {Type I LastRead -1 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	welford_covariance {
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		matrixRStrm {Type O LastRead -1 FirstWrite 5}}
	welford_covariance_Pipeline_1 {
		X_re {Type O LastRead -1 FirstWrite 0}
		X_im {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_Pipeline_2 {
		R_re {Type O LastRead -1 FirstWrite 0}
		R_im {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_Pipeline_3 {
		arrayinit_curidx11 {Type I LastRead 0 FirstWrite -1}
		R_re {Type O LastRead -1 FirstWrite 0}
		R_im {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_Pipeline_4 {
		mean_re {Type O LastRead -1 FirstWrite 0}
		mean_im {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_Pipeline_5 {
		mean_next_re {Type O LastRead -1 FirstWrite 0}
		mean_next_im {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_Pipeline_read_data_vector {
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		X_re {Type O LastRead -1 FirstWrite 1}
		X_im {Type O LastRead -1 FirstWrite 1}}
	welford_covariance_Pipeline_output_row_output_col {
		R_re {Type I LastRead 0 FirstWrite -1}
		R_im {Type I LastRead 0 FirstWrite -1}
		matrixRStrm {Type O LastRead -1 FirstWrite 5}}
	welford_covariance_Pipeline_calc_mean_next {
		mean_re {Type I LastRead 0 FirstWrite -1}
		mean_im {Type I LastRead 0 FirstWrite -1}
		X_re {Type I LastRead 0 FirstWrite -1}
		X_im {Type I LastRead 0 FirstWrite -1}
		conv {Type I LastRead 0 FirstWrite -1}
		mean_next_re {Type O LastRead -1 FirstWrite 9}
		mean_next_im {Type O LastRead -1 FirstWrite 9}}
	welford_covariance_Pipeline_update_variance_row_update_variance_col {
		X_re {Type I LastRead 1 FirstWrite -1}
		X_im {Type I LastRead 1 FirstWrite -1}
		mean_re {Type I LastRead 0 FirstWrite -1}
		mean_im {Type I LastRead 0 FirstWrite -1}
		R_re {Type IO LastRead 3 FirstWrite 5}
		R_im {Type IO LastRead 3 FirstWrite 5}
		mean_next_re {Type I LastRead 0 FirstWrite -1}
		mean_next_im {Type I LastRead 0 FirstWrite -1}}
	welford_covariance_Pipeline_update_mean {
		mean_next_re {Type I LastRead 0 FirstWrite -1}
		mean_next_im {Type I LastRead 0 FirstWrite -1}
		mean_re {Type O LastRead -1 FirstWrite 1}
		mean_im {Type O LastRead -1 FirstWrite 1}}
	qr_iteration {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_24_1_VITIS_LOOP_25_2 {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixTStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_31_3 {
		matrixTStrm {Type IO LastRead 15 FirstWrite -1}}
	qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s {
		matrixTStrm {Type I LastRead 15 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 169}
		matrixRStrm {Type O LastRead -1 FirstWrite 169}}
	qrf_givens_float_s {
		extra_pass {Type I LastRead 0 FirstWrite -1}
		a_re {Type I LastRead 0 FirstWrite -1}
		a_im {Type I LastRead 0 FirstWrite -1}
		b_re {Type I LastRead 0 FirstWrite -1}
		b_im {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_or_mag_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		p_read8 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		p_read19 {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}
		mag_re {Type I LastRead 0 FirstWrite -1}
		use_mag {Type I LastRead 0 FirstWrite -1}
		extra_pass {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_or_mag_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		p_read8 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		p_read19 {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}
		mag_re {Type I LastRead 0 FirstWrite -1}
		use_mag {Type I LastRead 0 FirstWrite -1}
		extra_pass {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}}
	qrf_mm_x_complex_float_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		a_re_read {Type I LastRead 0 FirstWrite -1}
		a_im_read {Type I LastRead 0 FirstWrite -1}
		b_re_read {Type I LastRead 0 FirstWrite -1}
		b_im_read {Type I LastRead 0 FirstWrite -1}}
	matrixMultiply {
		matrixRStrm {Type I LastRead 15 FirstWrite -1}
		matrixQStrm {Type I LastRead 15 FirstWrite -1}
		matrixTStrm {Type O LastRead -1 FirstWrite 54}}
	matrixMultiplyAlt2 {
		A_re {Type I LastRead 0 FirstWrite -1}
		A_im {Type I LastRead 0 FirstWrite -1}
		B_re {Type I LastRead 0 FirstWrite -1}
		B_im {Type I LastRead 0 FirstWrite -1}}
	GetMatrixElement_NoTranspose_4_4_x_complex_float_s {
		A_re {Type I LastRead 0 FirstWrite -1}
		A_im {Type I LastRead 0 FirstWrite -1}
		Row {Type I LastRead 0 FirstWrite -1}
		Col {Type I LastRead 0 FirstWrite -1}}
	operator_mul {
		this_re_val {Type I LastRead 0 FirstWrite -1}
		this_im_val {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	operator_mul {
		this_re_val {Type I LastRead 0 FirstWrite -1}
		this_im_val {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	operator_add {
		this_re_val {Type I LastRead 0 FirstWrite -1}
		this_im_val {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	operator_add {
		this_re_val {Type I LastRead 0 FirstWrite -1}
		this_im_val {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	qr_iteration_Pipeline_VITIS_LOOP_42_4_VITIS_LOOP_43_5 {
		matrixTStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "45955", "Max" : "45955"}
	, {"Name" : "Interval", "Min" : "45944", "Max" : "45944"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	vectorXStrm { ap_fifo {  { vectorXStrm_dout fifo_data_in 0 64 }  { vectorXStrm_empty_n fifo_status 0 1 }  { vectorXStrm_read fifo_port_we 1 1 } } }
	vectorEigvalsStrm { ap_fifo {  { vectorEigvalsStrm_din fifo_data_in 1 64 }  { vectorEigvalsStrm_full_n fifo_status 0 1 }  { vectorEigvalsStrm_write fifo_port_we 1 1 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
	vectorXStrm { fifo_read 1 no_conditional }
	vectorEigvalsStrm { fifo_write 1 no_conditional }
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
