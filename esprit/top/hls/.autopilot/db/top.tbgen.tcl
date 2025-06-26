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
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "46", "128", "129"],
		"CDFG" : "top",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "41236", "EstimateLatencyMax" : "41236",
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
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["46"], "DependentChan" : "128", "DependentChanDepth" : "16", "DependentChanType" : "0",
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
	{"ID" : "46", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0", "Parent" : "0", "Child" : ["47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "63", "70", "73", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127"],
		"CDFG" : "qr_iteration",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "41224", "EstimateLatencyMax" : "41224",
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
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "128", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorEigvalsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_24_1_VITIS_LOOP_25_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "229", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage2", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage2_subdone", "QuitState" : "ap_ST_fsm_pp0_stage2", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage2_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "47", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.A_re_U", "Parent" : "46"},
	{"ID" : "48", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.A_im_U", "Parent" : "46"},
	{"ID" : "49", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.B_re_U", "Parent" : "46"},
	{"ID" : "50", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.B_im_U", "Parent" : "46"},
	{"ID" : "51", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.q_i_re_U", "Parent" : "46"},
	{"ID" : "52", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.q_i_im_U", "Parent" : "46"},
	{"ID" : "53", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.r_i_re_U", "Parent" : "46"},
	{"ID" : "54", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.r_i_im_U", "Parent" : "46"},
	{"ID" : "55", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_3395", "Parent" : "46",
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
	{"ID" : "56", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3411", "Parent" : "46", "Child" : ["57", "58", "59", "60", "61", "62"],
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
	{"ID" : "57", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3411.fsub_32ns_32ns_32_2_full_dsp_1_U82", "Parent" : "56"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3411.fadd_32ns_32ns_32_2_full_dsp_1_U83", "Parent" : "56"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3411.fmul_32ns_32ns_32_2_max_dsp_1_U84", "Parent" : "56"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3411.fmul_32ns_32ns_32_2_max_dsp_1_U85", "Parent" : "56"},
	{"ID" : "61", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3411.fmul_32ns_32ns_32_2_max_dsp_1_U86", "Parent" : "56"},
	{"ID" : "62", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3411.fmul_32ns_32ns_32_2_max_dsp_1_U87", "Parent" : "56"},
	{"ID" : "63", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3419", "Parent" : "46", "Child" : ["64", "65", "66", "67", "68", "69"],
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
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3419.fsub_32ns_32ns_32_2_full_dsp_1_U82", "Parent" : "63"},
	{"ID" : "65", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3419.fadd_32ns_32ns_32_2_full_dsp_1_U83", "Parent" : "63"},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3419.fmul_32ns_32ns_32_2_max_dsp_1_U84", "Parent" : "63"},
	{"ID" : "67", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3419.fmul_32ns_32ns_32_2_max_dsp_1_U85", "Parent" : "63"},
	{"ID" : "68", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3419.fmul_32ns_32ns_32_2_max_dsp_1_U86", "Parent" : "63"},
	{"ID" : "69", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_mul_fu_3419.fmul_32ns_32ns_32_2_max_dsp_1_U87", "Parent" : "63"},
	{"ID" : "70", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_add_fu_3427", "Parent" : "46", "Child" : ["71", "72"],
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
	{"ID" : "71", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_add_fu_3427.fadd_32ns_32ns_32_2_full_dsp_1_U92", "Parent" : "70"},
	{"ID" : "72", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_add_fu_3427.fadd_32ns_32ns_32_2_full_dsp_1_U93", "Parent" : "70"},
	{"ID" : "73", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_add_fu_3435", "Parent" : "46", "Child" : ["74", "75"],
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
	{"ID" : "74", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_add_fu_3435.fadd_32ns_32ns_32_2_full_dsp_1_U92", "Parent" : "73"},
	{"ID" : "75", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_operator_add_fu_3435.fadd_32ns_32ns_32_2_full_dsp_1_U93", "Parent" : "73"},
	{"ID" : "76", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U98", "Parent" : "46"},
	{"ID" : "77", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U99", "Parent" : "46"},
	{"ID" : "78", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U100", "Parent" : "46"},
	{"ID" : "79", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U101", "Parent" : "46"},
	{"ID" : "80", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U102", "Parent" : "46"},
	{"ID" : "81", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U103", "Parent" : "46"},
	{"ID" : "82", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U104", "Parent" : "46"},
	{"ID" : "83", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U105", "Parent" : "46"},
	{"ID" : "84", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U106", "Parent" : "46"},
	{"ID" : "85", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U107", "Parent" : "46"},
	{"ID" : "86", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U108", "Parent" : "46"},
	{"ID" : "87", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U109", "Parent" : "46"},
	{"ID" : "88", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U110", "Parent" : "46"},
	{"ID" : "89", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U111", "Parent" : "46"},
	{"ID" : "90", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U112", "Parent" : "46"},
	{"ID" : "91", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U113", "Parent" : "46"},
	{"ID" : "92", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U114", "Parent" : "46"},
	{"ID" : "93", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U115", "Parent" : "46"},
	{"ID" : "94", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U116", "Parent" : "46"},
	{"ID" : "95", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fmul_32ns_32ns_32_2_max_dsp_1_U117", "Parent" : "46"},
	{"ID" : "96", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U118", "Parent" : "46"},
	{"ID" : "97", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U119", "Parent" : "46"},
	{"ID" : "98", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U120", "Parent" : "46"},
	{"ID" : "99", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U121", "Parent" : "46"},
	{"ID" : "100", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U122", "Parent" : "46"},
	{"ID" : "101", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U123", "Parent" : "46"},
	{"ID" : "102", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U124", "Parent" : "46"},
	{"ID" : "103", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U125", "Parent" : "46"},
	{"ID" : "104", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U126", "Parent" : "46"},
	{"ID" : "105", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U127", "Parent" : "46"},
	{"ID" : "106", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U128", "Parent" : "46"},
	{"ID" : "107", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U129", "Parent" : "46"},
	{"ID" : "108", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U130", "Parent" : "46"},
	{"ID" : "109", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.fsqrt_32ns_32ns_32_4_no_dsp_1_U131", "Parent" : "46"},
	{"ID" : "110", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.sparsemux_7_2_32_1_1_U132", "Parent" : "46"},
	{"ID" : "111", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.sparsemux_7_2_32_1_1_U133", "Parent" : "46"},
	{"ID" : "112", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.sparsemux_7_2_32_1_1_U134", "Parent" : "46"},
	{"ID" : "113", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.sparsemux_7_2_32_1_1_U135", "Parent" : "46"},
	{"ID" : "114", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.sparsemux_7_2_32_1_1_U136", "Parent" : "46"},
	{"ID" : "115", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.sparsemux_7_2_32_1_1_U137", "Parent" : "46"},
	{"ID" : "116", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.to_rot_fifo_U", "Parent" : "46"},
	{"ID" : "117", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.to_rot_1_fifo_U", "Parent" : "46"},
	{"ID" : "118", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.to_rot_2_fifo_U", "Parent" : "46"},
	{"ID" : "119", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.rotations_0_i_fifo_U", "Parent" : "46"},
	{"ID" : "120", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.rotations_1_i_fifo_U", "Parent" : "46"},
	{"ID" : "121", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.rotations_2_i_fifo_U", "Parent" : "46"},
	{"ID" : "122", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.rotations_3_i_fifo_U", "Parent" : "46"},
	{"ID" : "123", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.rotations_4_i_fifo_U", "Parent" : "46"},
	{"ID" : "124", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.matrixTStrm_fifo_U", "Parent" : "46"},
	{"ID" : "125", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.matrixQStrm_fifo_U", "Parent" : "46"},
	{"ID" : "126", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.matrixRStrm1_fifo_U", "Parent" : "46"},
	{"ID" : "127", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.flow_control_loop_pipe_U", "Parent" : "46"},
	{"ID" : "128", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixRStrm_U", "Parent" : "0"},
	{"ID" : "129", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_qr_iteration_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	top {
		args {Type I LastRead -1 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 231}}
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
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 231}}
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
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "41236", "Max" : "41236"}
	, {"Name" : "Interval", "Min" : "41223", "Max" : "41223"}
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
