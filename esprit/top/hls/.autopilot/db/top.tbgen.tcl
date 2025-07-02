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
	{ args_a int 32 unused {axi_slave 0}  }
	{ args_b int 32 unused {axi_slave 0}  }
	{ vectorXStrm int 64 regular {fifo 0 volatile }  }
	{ vectorEigvalsStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "args_a", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":20}, "offset_end" : {"in":27}} , 
 	{ "Name" : "args_b", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":28}, "offset_end" : {"in":35}} , 
 	{ "Name" : "vectorXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "vectorEigvalsStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 26
set portList { 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 6 signal -1 } 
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
	{ vectorXStrm_dout sc_in sc_lv 64 signal 2 } 
	{ vectorXStrm_empty_n sc_in sc_logic 1 signal 2 } 
	{ vectorXStrm_read sc_out sc_logic 1 signal 2 } 
	{ vectorEigvalsStrm_din sc_out sc_lv 64 signal 3 } 
	{ vectorEigvalsStrm_full_n sc_in sc_logic 1 signal 3 } 
	{ vectorEigvalsStrm_write sc_out sc_logic 1 signal 3 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"top","role":"start","value":"0","valid_bit":"0"},{"name":"top","role":"continue","value":"0","valid_bit":"4"},{"name":"top","role":"auto_start","value":"0","valid_bit":"7"},{"name":"args_a","role":"data","value":"20"},{"name":"args_b","role":"data","value":"28"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"top","role":"start","value":"0","valid_bit":"0"},{"name":"top","role":"done","value":"0","valid_bit":"1"},{"name":"top","role":"idle","value":"0","valid_bit":"2"},{"name":"top","role":"ready","value":"0","valid_bit":"3"},{"name":"top","role":"auto_start","value":"0","valid_bit":"7"}] },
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
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "46", "184", "185"],
		"CDFG" : "top",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "40552", "EstimateLatencyMax" : "82852",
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
			{"Name" : "args_a", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_b", "Type" : "None", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "welford_covariance_U0", "Port" : "vectorXStrm"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "46", "SubInstance" : "qr_iteration_U0", "Port" : "vectorEigvalsStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "46", "SubInstance" : "qr_iteration_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "46", "SubInstance" : "qr_iteration_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "46", "SubInstance" : "qr_iteration_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "46", "SubInstance" : "qr_iteration_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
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
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["46"], "DependentChan" : "184", "DependentChanDepth" : "16", "DependentChanType" : "0",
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
	{"ID" : "46", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0", "Parent" : "0", "Child" : ["47", "49", "178", "180", "182", "183"],
		"CDFG" : "qr_iteration",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "40540", "EstimateLatencyMax" : "82840",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "2",
		"StartFifo" : "start_for_qr_iteration_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "184", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "47", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2_fu_72", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "178", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6_fu_93", "Port" : "vectorEigvalsStrm", "Inst_start_state" : "4", "Inst_end_state" : "8"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "49", "SubInstance" : "grp_qr_single_iteration_fu_79", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "49", "SubInstance" : "grp_qr_single_iteration_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "49", "SubInstance" : "grp_qr_single_iteration_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "49", "SubInstance" : "grp_qr_single_iteration_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "8", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "47", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2_fu_72", "Parent" : "46", "Child" : ["48"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2",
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
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_71_1_VITIS_LOOP_72_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2_fu_72.flow_control_loop_pipe_sequential_init_U", "Parent" : "47"},
	{"ID" : "49", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79", "Parent" : "46", "Child" : ["50", "118", "175", "176", "177"],
		"CDFG" : "qr_single_iteration",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "203", "EstimateLatencyMax" : "438",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "50", "Name" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0"}],
		"OutputProcess" : [
			{"ID" : "118", "Name" : "matrixMultiply_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "50", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "118", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "50", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "50", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "50", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "50", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0", "Parent" : "49", "Child" : ["51"],
		"CDFG" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "203", "EstimateLatencyMax" : "438",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "51", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["118"], "DependentChan" : "175", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "51", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["118"], "DependentChan" : "176", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "51", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "51", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "51", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "51", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "51", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "51", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26", "Parent" : "50", "Child" : ["52", "53", "54", "55", "56", "57", "59", "92", "101", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "202", "EstimateLatencyMax" : "437",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "57", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "101", "SubInstance" : "grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "101", "SubInstance" : "grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "59", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "59", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "59", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "52", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_U", "Parent" : "51"},
	{"ID" : "53", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "51"},
	{"ID" : "54", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "51"},
	{"ID" : "55", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "51"},
	{"ID" : "56", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "51"},
	{"ID" : "57", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Parent" : "51", "Child" : ["58"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i",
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
			{"Name" : "empty_24", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "col_copy_q_i", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "58", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "57"},
	{"ID" : "59", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Parent" : "51", "Child" : ["60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91"],
		"CDFG" : "qrf_alt_Pipeline_calc_rotations",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "22", "EstimateLatencyMax" : "23",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "sext_ln762", "Type" : "None", "Direction" : "I"},
			{"Name" : "add_ln762", "Type" : "None", "Direction" : "I"},
			{"Name" : "rotations_0", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_0_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "rotations_1", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "rotations_2", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "rotations_3", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_3_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "rotations_4", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "rotations_4_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "to_rot", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "to_rot_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "to_rot_1", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "to_rot_1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "to_rot_2", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "to_rot_2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "60", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_U", "Parent" : "59"},
	{"ID" : "61", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_U", "Parent" : "59"},
	{"ID" : "62", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_U", "Parent" : "59"},
	{"ID" : "63", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U95", "Parent" : "59"},
	{"ID" : "64", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U96", "Parent" : "59"},
	{"ID" : "65", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U97", "Parent" : "59"},
	{"ID" : "66", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U98", "Parent" : "59"},
	{"ID" : "67", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U99", "Parent" : "59"},
	{"ID" : "68", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U100", "Parent" : "59"},
	{"ID" : "69", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U101", "Parent" : "59"},
	{"ID" : "70", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U102", "Parent" : "59"},
	{"ID" : "71", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U103", "Parent" : "59"},
	{"ID" : "72", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U104", "Parent" : "59"},
	{"ID" : "73", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U105", "Parent" : "59"},
	{"ID" : "74", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U106", "Parent" : "59"},
	{"ID" : "75", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U107", "Parent" : "59"},
	{"ID" : "76", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U108", "Parent" : "59"},
	{"ID" : "77", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U109", "Parent" : "59"},
	{"ID" : "78", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U110", "Parent" : "59"},
	{"ID" : "79", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U111", "Parent" : "59"},
	{"ID" : "80", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fsqrt_32ns_32ns_32_4_no_dsp_1_U112", "Parent" : "59"},
	{"ID" : "81", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.sparsemux_7_2_32_1_1_U113", "Parent" : "59"},
	{"ID" : "82", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "59"},
	{"ID" : "83", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.frp_pipeline_valid_U", "Parent" : "59"},
	{"ID" : "84", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_0_U", "Parent" : "59"},
	{"ID" : "85", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_1_U", "Parent" : "59"},
	{"ID" : "86", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_2_U", "Parent" : "59"},
	{"ID" : "87", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_3_U", "Parent" : "59"},
	{"ID" : "88", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_4_U", "Parent" : "59"},
	{"ID" : "89", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_1_U", "Parent" : "59"},
	{"ID" : "90", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_2_U", "Parent" : "59"},
	{"ID" : "91", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_U", "Parent" : "59"},
	{"ID" : "92", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268", "Parent" : "51", "Child" : ["93", "94", "95", "96", "97", "98", "99", "100"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "21", "EstimateLatencyMax" : "21",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "zext_ln819", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "zext_ln819_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "G_delay_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "rot_col", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_r", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage3", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage3_subdone", "QuitState" : "ap_ST_fsm_pp0_stage3", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage3_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "93", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U137", "Parent" : "92"},
	{"ID" : "94", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.faddfsub_32ns_32ns_32_2_full_dsp_1_U138", "Parent" : "92"},
	{"ID" : "95", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U139", "Parent" : "92"},
	{"ID" : "96", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U144", "Parent" : "92"},
	{"ID" : "97", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U145", "Parent" : "92"},
	{"ID" : "98", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U146", "Parent" : "92"},
	{"ID" : "99", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U147", "Parent" : "92"},
	{"ID" : "100", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "92"},
	{"ID" : "101", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Parent" : "51", "Child" : ["102"],
		"CDFG" : "qrf_alt_Pipeline_col_assign_loop",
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
			{"Name" : "zext_ln826", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "zext_ln839", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "col_assign_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "102", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_col_assign_loop_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "101"},
	{"ID" : "103", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U173", "Parent" : "51"},
	{"ID" : "104", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U174", "Parent" : "51"},
	{"ID" : "105", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U175", "Parent" : "51"},
	{"ID" : "106", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "51"},
	{"ID" : "107", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "51"},
	{"ID" : "108", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "51"},
	{"ID" : "109", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "51"},
	{"ID" : "110", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "51"},
	{"ID" : "111", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "51"},
	{"ID" : "112", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "51"},
	{"ID" : "113", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "51"},
	{"ID" : "114", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "51"},
	{"ID" : "115", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "51"},
	{"ID" : "116", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "51"},
	{"ID" : "117", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "51"},
	{"ID" : "118", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0", "Parent" : "49", "Child" : ["119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "139", "141", "173"],
		"CDFG" : "matrixMultiply",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "84", "EstimateLatencyMax" : "84",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "50",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["50"], "DependentChan" : "176", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "137", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["50"], "DependentChan" : "175", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "139", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "173", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "119", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.A_re_U", "Parent" : "118"},
	{"ID" : "120", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.A_re_1_U", "Parent" : "118"},
	{"ID" : "121", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.A_re_2_U", "Parent" : "118"},
	{"ID" : "122", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.A_re_3_U", "Parent" : "118"},
	{"ID" : "123", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.A_im_U", "Parent" : "118"},
	{"ID" : "124", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.A_im_1_U", "Parent" : "118"},
	{"ID" : "125", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.A_im_2_U", "Parent" : "118"},
	{"ID" : "126", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.A_im_3_U", "Parent" : "118"},
	{"ID" : "127", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.B_re_U", "Parent" : "118"},
	{"ID" : "128", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.B_re_1_U", "Parent" : "118"},
	{"ID" : "129", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.B_re_2_U", "Parent" : "118"},
	{"ID" : "130", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.B_re_3_U", "Parent" : "118"},
	{"ID" : "131", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.B_im_U", "Parent" : "118"},
	{"ID" : "132", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.B_im_1_U", "Parent" : "118"},
	{"ID" : "133", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.B_im_2_U", "Parent" : "118"},
	{"ID" : "134", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.B_im_3_U", "Parent" : "118"},
	{"ID" : "135", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.C_re_U", "Parent" : "118"},
	{"ID" : "136", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.C_im_U", "Parent" : "118"},
	{"ID" : "137", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "118", "Child" : ["138"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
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
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "138", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "137"},
	{"ID" : "139", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "118", "Child" : ["140"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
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
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "140", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "139"},
	{"ID" : "141", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "118", "Child" : ["142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172"],
		"CDFG" : "matrixMultiplyAddTree",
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
			{"Name" : "A_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "142", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U214", "Parent" : "141"},
	{"ID" : "143", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "141"},
	{"ID" : "144", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "141"},
	{"ID" : "145", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U217", "Parent" : "141"},
	{"ID" : "146", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U218", "Parent" : "141"},
	{"ID" : "147", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U219", "Parent" : "141"},
	{"ID" : "148", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U220", "Parent" : "141"},
	{"ID" : "149", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U221", "Parent" : "141"},
	{"ID" : "150", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U222", "Parent" : "141"},
	{"ID" : "151", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U223", "Parent" : "141"},
	{"ID" : "152", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U224", "Parent" : "141"},
	{"ID" : "153", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "141"},
	{"ID" : "154", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "141"},
	{"ID" : "155", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U227", "Parent" : "141"},
	{"ID" : "156", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U228", "Parent" : "141"},
	{"ID" : "157", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U229", "Parent" : "141"},
	{"ID" : "158", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U230", "Parent" : "141"},
	{"ID" : "159", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U231", "Parent" : "141"},
	{"ID" : "160", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U232", "Parent" : "141"},
	{"ID" : "161", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U233", "Parent" : "141"},
	{"ID" : "162", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U234", "Parent" : "141"},
	{"ID" : "163", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U235", "Parent" : "141"},
	{"ID" : "164", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U236", "Parent" : "141"},
	{"ID" : "165", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U237", "Parent" : "141"},
	{"ID" : "166", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U238", "Parent" : "141"},
	{"ID" : "167", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U239", "Parent" : "141"},
	{"ID" : "168", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U240", "Parent" : "141"},
	{"ID" : "169", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U241", "Parent" : "141"},
	{"ID" : "170", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U242", "Parent" : "141"},
	{"ID" : "171", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U243", "Parent" : "141"},
	{"ID" : "172", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "141"},
	{"ID" : "173", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "118", "Child" : ["174"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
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
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "174", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "173"},
	{"ID" : "175", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixQStrm_U", "Parent" : "49"},
	{"ID" : "176", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.matrixRStrm_U", "Parent" : "49"},
	{"ID" : "177", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_single_iteration_fu_79.start_for_matrixMultiply_U0_U", "Parent" : "49"},
	{"ID" : "178", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6_fu_93", "Parent" : "46", "Child" : ["179"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6",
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
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorEigvalsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_89_5_VITIS_LOOP_90_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "179", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6_fu_93.flow_control_loop_pipe_sequential_init_U", "Parent" : "178"},
	{"ID" : "180", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_81_3_VITIS_LOOP_82_4_fu_100", "Parent" : "46", "Child" : ["181"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_81_3_VITIS_LOOP_82_4",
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
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_81_3_VITIS_LOOP_82_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "181", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_81_3_VITIS_LOOP_82_4_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "180"},
	{"ID" : "182", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.matrixTinStrm_fifo_U", "Parent" : "46"},
	{"ID" : "183", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_U0.matrixToutStrm_fifo_U", "Parent" : "46"},
	{"ID" : "184", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixRStrm_U", "Parent" : "0"},
	{"ID" : "185", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_qr_iteration_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	top {
		args_a {Type I LastRead -1 FirstWrite -1}
		args_b {Type I LastRead -1 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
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
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2 {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}
	qr_single_iteration {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i {
		empty_24 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_Pipeline_calc_rotations {
		sext_ln762 {Type I LastRead 0 FirstWrite -1}
		add_ln762 {Type I LastRead 0 FirstWrite -1}
		rotations_0 {Type O LastRead -1 FirstWrite 21}
		rotations_1 {Type O LastRead -1 FirstWrite 21}
		rotations_2 {Type O LastRead -1 FirstWrite 21}
		rotations_3 {Type O LastRead -1 FirstWrite 21}
		rotations_4 {Type O LastRead -1 FirstWrite 21}
		to_rot {Type O LastRead -1 FirstWrite 21}
		to_rot_1 {Type O LastRead -1 FirstWrite 21}
		to_rot_2 {Type O LastRead -1 FirstWrite 21}
		r_i_re {Type I LastRead 3 FirstWrite -1}
		r_i_im {Type I LastRead 3 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q {
		zext_ln819 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 5}
		zext_ln819_1 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 5}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_4 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_4 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_5 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_5 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_6 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_6 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 0}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_Pipeline_col_assign_loop {
		zext_ln826 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		zext_ln839 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_3 {Type O LastRead -1 FirstWrite 1}
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_3 {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAddTree {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 0 FirstWrite -1}
		A_re_3 {Type I LastRead 0 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 0 FirstWrite -1}
		A_im_3 {Type I LastRead 0 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 0 FirstWrite -1}
		B_re_3 {Type I LastRead 0 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 0 FirstWrite -1}
		B_im_3 {Type I LastRead 0 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 5}
		C_im {Type O LastRead -1 FirstWrite 5}}
	matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6 {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_81_3_VITIS_LOOP_82_4 {
		matrixToutStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "40552", "Max" : "82852"}
	, {"Name" : "Interval", "Min" : "40541", "Max" : "82841"}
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
