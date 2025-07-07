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
	{ matrixXStrm int 64 regular {fifo 1 volatile }  }
	{ matrixAStrm int 64 regular {fifo 0 volatile }  }
	{ matrixBStrm int 64 regular {fifo 0 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "args_a", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":20}, "offset_end" : {"in":27}} , 
 	{ "Name" : "args_b", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":28}, "offset_end" : {"in":35}} , 
 	{ "Name" : "matrixXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixAStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "matrixBStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 29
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
	{ matrixXStrm_din sc_out sc_lv 64 signal 2 } 
	{ matrixXStrm_full_n sc_in sc_logic 1 signal 2 } 
	{ matrixXStrm_write sc_out sc_logic 1 signal 2 } 
	{ matrixAStrm_dout sc_in sc_lv 64 signal 3 } 
	{ matrixAStrm_empty_n sc_in sc_logic 1 signal 3 } 
	{ matrixAStrm_read sc_out sc_logic 1 signal 3 } 
	{ matrixBStrm_dout sc_in sc_lv 64 signal 4 } 
	{ matrixBStrm_empty_n sc_in sc_logic 1 signal 4 } 
	{ matrixBStrm_read sc_out sc_logic 1 signal 4 } 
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
 	{ "name": "matrixXStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixXStrm", "role": "din" }} , 
 	{ "name": "matrixXStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixXStrm", "role": "full_n" }} , 
 	{ "name": "matrixXStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixXStrm", "role": "write" }} , 
 	{ "name": "matrixAStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "dout" }} , 
 	{ "name": "matrixAStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "empty_n" }} , 
 	{ "name": "matrixAStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "read" }} , 
 	{ "name": "matrixBStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixBStrm", "role": "dout" }} , 
 	{ "name": "matrixBStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixBStrm", "role": "empty_n" }} , 
 	{ "name": "matrixBStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixBStrm", "role": "read" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2"],
		"CDFG" : "top",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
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
			{"ID" : "2", "Name" : "least_squares_4_U0"}],
		"OutputProcess" : [
			{"ID" : "2", "Name" : "least_squares_4_U0"}],
		"Port" : [
			{"Name" : "args_a", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_b", "Type" : "None", "Direction" : "I"},
			{"Name" : "matrixXStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "least_squares_4_U0", "Port" : "matrixXStrm"}]},
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "least_squares_4_U0", "Port" : "matrixAStrm"}]},
			{"Name" : "matrixBStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "least_squares_4_U0", "Port" : "matrixBStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "least_squares_4_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "least_squares_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "least_squares_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "least_squares_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.control_s_axi_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0", "Parent" : "0", "Child" : ["3", "131", "188", "189"],
		"CDFG" : "least_squares_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "203", "EstimateLatencyMax" : "438",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "3", "Name" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0"}],
		"OutputProcess" : [
			{"ID" : "131", "Name" : "matrixMultiply_1_U0"}],
		"Port" : [
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "matrixAStrm"}]},
			{"Name" : "matrixBStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "131", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixBStrm"}]},
			{"Name" : "matrixXStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "131", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixXStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0", "Parent" : "2", "Child" : ["4", "72", "101", "126", "127", "128", "129", "130"],
		"CDFG" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "203", "EstimateLatencyMax" : "438",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "4", "Name" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0"}],
		"OutputProcess" : [
			{"ID" : "101", "Name" : "matrixMultiply_U0"}],
		"Port" : [
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "matrixAStrm"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["131"], "DependentChan" : "188", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "101", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixInverseAStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "4", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0", "Parent" : "3", "Child" : ["5"],
		"CDFG" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_s",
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
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["101"], "DependentChan" : "126", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["72"], "DependentChan" : "127", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "5", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Parent" : "4", "Child" : ["6", "7", "8", "9", "10", "11", "13", "46", "55", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s",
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
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "11", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Port" : "matrixAStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "55", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "55", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "13", "SubInstance" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "6", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_U", "Parent" : "5"},
	{"ID" : "7", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "5"},
	{"ID" : "8", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "5"},
	{"ID" : "9", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "5"},
	{"ID" : "10", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "5"},
	{"ID" : "11", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Parent" : "5", "Child" : ["12"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i",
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
			{"Name" : "empty_23", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "col_copy_q_i", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "12", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "11"},
	{"ID" : "13", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245", "Parent" : "5", "Child" : ["14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations",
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
	{"ID" : "14", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_U", "Parent" : "13"},
	{"ID" : "15", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_U", "Parent" : "13"},
	{"ID" : "16", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_U", "Parent" : "13"},
	{"ID" : "17", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U16", "Parent" : "13"},
	{"ID" : "18", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U17", "Parent" : "13"},
	{"ID" : "19", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U18", "Parent" : "13"},
	{"ID" : "20", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U19", "Parent" : "13"},
	{"ID" : "21", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U20", "Parent" : "13"},
	{"ID" : "22", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U21", "Parent" : "13"},
	{"ID" : "23", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U22", "Parent" : "13"},
	{"ID" : "24", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U23", "Parent" : "13"},
	{"ID" : "25", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U24", "Parent" : "13"},
	{"ID" : "26", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U25", "Parent" : "13"},
	{"ID" : "27", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U26", "Parent" : "13"},
	{"ID" : "28", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U27", "Parent" : "13"},
	{"ID" : "29", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U28", "Parent" : "13"},
	{"ID" : "30", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U29", "Parent" : "13"},
	{"ID" : "31", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U30", "Parent" : "13"},
	{"ID" : "32", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U31", "Parent" : "13"},
	{"ID" : "33", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U32", "Parent" : "13"},
	{"ID" : "34", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.fsqrt_32ns_32ns_32_4_no_dsp_1_U33", "Parent" : "13"},
	{"ID" : "35", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.sparsemux_7_2_32_1_1_U34", "Parent" : "13"},
	{"ID" : "36", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "13"},
	{"ID" : "37", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.frp_pipeline_valid_U", "Parent" : "13"},
	{"ID" : "38", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_0_U", "Parent" : "13"},
	{"ID" : "39", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_1_U", "Parent" : "13"},
	{"ID" : "40", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_2_U", "Parent" : "13"},
	{"ID" : "41", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_3_U", "Parent" : "13"},
	{"ID" : "42", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_rotations_4_U", "Parent" : "13"},
	{"ID" : "43", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_to_rot_1_U", "Parent" : "13"},
	{"ID" : "44", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_to_rot_2_U", "Parent" : "13"},
	{"ID" : "45", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245.pf_to_rot_U", "Parent" : "13"},
	{"ID" : "46", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268", "Parent" : "5", "Child" : ["47", "48", "49", "50", "51", "52", "53", "54"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q",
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
	{"ID" : "47", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U59", "Parent" : "46"},
	{"ID" : "48", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.faddfsub_32ns_32ns_32_2_full_dsp_1_U60", "Parent" : "46"},
	{"ID" : "49", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U61", "Parent" : "46"},
	{"ID" : "50", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U66", "Parent" : "46"},
	{"ID" : "51", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U67", "Parent" : "46"},
	{"ID" : "52", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U68", "Parent" : "46"},
	{"ID" : "53", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U69", "Parent" : "46"},
	{"ID" : "54", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "46"},
	{"ID" : "55", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290", "Parent" : "5", "Child" : ["56"],
		"CDFG" : "qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop",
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
			{"Name" : "zext_ln833", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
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
	{"ID" : "56", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "55"},
	{"ID" : "57", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U94", "Parent" : "5"},
	{"ID" : "58", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U95", "Parent" : "5"},
	{"ID" : "59", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U96", "Parent" : "5"},
	{"ID" : "60", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U97", "Parent" : "5"},
	{"ID" : "61", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U98", "Parent" : "5"},
	{"ID" : "62", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U99", "Parent" : "5"},
	{"ID" : "63", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U100", "Parent" : "5"},
	{"ID" : "64", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "5"},
	{"ID" : "65", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "5"},
	{"ID" : "66", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "5"},
	{"ID" : "67", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "5"},
	{"ID" : "68", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "5"},
	{"ID" : "69", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "5"},
	{"ID" : "70", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "5"},
	{"ID" : "71", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "5"},
	{"ID" : "72", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0", "Parent" : "3", "Child" : ["73", "74", "75", "76", "77", "79", "99"],
		"CDFG" : "backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "97", "EstimateLatencyMax" : "257",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "4",
		"StartFifo" : "start_for_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "127", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "77", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["101"], "DependentChan" : "128", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "99", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Port" : "matrixInverseRStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "73", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.A_re_U", "Parent" : "72"},
	{"ID" : "74", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.A_im_U", "Parent" : "72"},
	{"ID" : "75", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.B_re_U", "Parent" : "72"},
	{"ID" : "76", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.B_im_U", "Parent" : "72"},
	{"ID" : "77", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Parent" : "72", "Child" : ["78"],
		"CDFG" : "backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2",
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
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_381_1_VITIS_LOOP_382_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "78", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40.flow_control_loop_pipe_sequential_init_U", "Parent" : "77"},
	{"ID" : "79", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50", "Parent" : "72", "Child" : ["80", "81", "82", "85"],
		"CDFG" : "backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "56", "EstimateLatencyMax" : "216",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "82", "SubInstance" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111", "Port" : "A_re", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "85", "SubInstance" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121", "Port" : "B_re", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "85", "SubInstance" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121", "Port" : "B_im", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}],
		"Loop" : [
			{"Name" : "a_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state3"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "a_col_b_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state5"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "80", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_re_U", "Parent" : "79"},
	{"ID" : "81", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_im_U", "Parent" : "79"},
	{"ID" : "82", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111", "Parent" : "79", "Child" : ["83", "84"],
		"CDFG" : "backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "10", "EstimateLatencyMax" : "10",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "diag_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "diag_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "diag_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "83", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111.fdiv_32ns_32ns_32_5_no_dsp_1_U127", "Parent" : "82"},
	{"ID" : "84", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111.flow_control_loop_pipe_sequential_init_U", "Parent" : "82"},
	{"ID" : "85", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121", "Parent" : "79", "Child" : ["86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98"],
		"CDFG" : "backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "9", "EstimateLatencyMax" : "9",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_1_cast_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_0_cast_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "diag_recip_low_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "diag_recip_low_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "i_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp27", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln295", "Type" : "None", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "zext_ln299", "Type" : "None", "Direction" : "I"},
			{"Name" : "subst_prod_m1_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "subst_prod_m1_im", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "86", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.column_multiplier_im_U", "Parent" : "85"},
	{"ID" : "87", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.column_multiplier_re_U", "Parent" : "85"},
	{"ID" : "88", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.row_sum_im_U", "Parent" : "85"},
	{"ID" : "89", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.row_sum_re_U", "Parent" : "85"},
	{"ID" : "90", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fsub_32ns_32ns_32_2_full_dsp_1_U131", "Parent" : "85"},
	{"ID" : "91", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fadd_32ns_32ns_32_2_full_dsp_1_U132", "Parent" : "85"},
	{"ID" : "92", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fadd_32ns_32ns_32_2_full_dsp_1_U133", "Parent" : "85"},
	{"ID" : "93", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fadd_32ns_32ns_32_2_full_dsp_1_U134", "Parent" : "85"},
	{"ID" : "94", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fmul_32ns_32ns_32_2_max_dsp_1_U135", "Parent" : "85"},
	{"ID" : "95", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fmul_32ns_32ns_32_2_max_dsp_1_U136", "Parent" : "85"},
	{"ID" : "96", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fmul_32ns_32ns_32_2_max_dsp_1_U137", "Parent" : "85"},
	{"ID" : "97", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.fmul_32ns_32ns_32_2_max_dsp_1_U138", "Parent" : "85"},
	{"ID" : "98", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121.flow_control_loop_pipe_sequential_init_U", "Parent" : "85"},
	{"ID" : "99", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Parent" : "72", "Child" : ["100"],
		"CDFG" : "backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4",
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
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixInverseRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_390_3_VITIS_LOOP_391_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "100", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58.flow_control_loop_pipe_sequential_init_U", "Parent" : "99"},
	{"ID" : "101", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0", "Parent" : "3", "Child" : ["102", "103", "104", "105", "106", "107", "108", "110", "112", "124"],
		"CDFG" : "matrixMultiply",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "132", "EstimateLatencyMax" : "132",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "4",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["72"], "DependentChan" : "128", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "108", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Port" : "matrixInverseRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "126", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "110", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["131"], "DependentChan" : "188", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "124", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Port" : "matrixInverseAStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "102", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.A_re_U", "Parent" : "101"},
	{"ID" : "103", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.A_im_U", "Parent" : "101"},
	{"ID" : "104", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.B_re_U", "Parent" : "101"},
	{"ID" : "105", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.B_im_U", "Parent" : "101"},
	{"ID" : "106", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.C_re_U", "Parent" : "101"},
	{"ID" : "107", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.C_im_U", "Parent" : "101"},
	{"ID" : "108", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Parent" : "101", "Child" : ["109"],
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
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixInverseRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "109", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52.flow_control_loop_pipe_sequential_init_U", "Parent" : "108"},
	{"ID" : "110", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Parent" : "101", "Child" : ["111"],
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
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "111", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "110"},
	{"ID" : "112", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70", "Parent" : "101", "Child" : ["113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123"],
		"CDFG" : "matrixMultiplyAlt2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "70", "EstimateLatencyMax" : "70",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_col_loop_a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "113", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_re_U", "Parent" : "112"},
	{"ID" : "114", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_im_U", "Parent" : "112"},
	{"ID" : "115", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fsub_32ns_32ns_32_2_full_dsp_1_U172", "Parent" : "112"},
	{"ID" : "116", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U173", "Parent" : "112"},
	{"ID" : "117", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U174", "Parent" : "112"},
	{"ID" : "118", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U175", "Parent" : "112"},
	{"ID" : "119", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U176", "Parent" : "112"},
	{"ID" : "120", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U177", "Parent" : "112"},
	{"ID" : "121", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U178", "Parent" : "112"},
	{"ID" : "122", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U179", "Parent" : "112"},
	{"ID" : "123", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiplyAlt2_fu_70.flow_control_loop_pipe_sequential_init_U", "Parent" : "112"},
	{"ID" : "124", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Parent" : "101", "Child" : ["125"],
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
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixInverseAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "125", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.flow_control_loop_pipe_sequential_init_U", "Parent" : "124"},
	{"ID" : "126", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixQStrm_U", "Parent" : "3"},
	{"ID" : "127", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixRStrm_U", "Parent" : "3"},
	{"ID" : "128", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.matrixInverseRStrm_U", "Parent" : "3"},
	{"ID" : "129", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.start_for_backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0_U", "Parent" : "3"},
	{"ID" : "130", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0.start_for_matrixMultiply_U0_U", "Parent" : "3"},
	{"ID" : "131", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0", "Parent" : "2", "Child" : ["132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "152", "154", "186"],
		"CDFG" : "matrixMultiply_1",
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
		"StartSource" : "3",
		"StartFifo" : "start_for_matrixMultiply_1_U0_U",
		"Port" : [
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["3","101"], "DependentChan" : "188", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "150", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixInverseAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixBStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "152", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixBStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixXStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "186", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixXStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "132", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.A_re_U", "Parent" : "131"},
	{"ID" : "133", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.A_re_1_U", "Parent" : "131"},
	{"ID" : "134", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.A_re_2_U", "Parent" : "131"},
	{"ID" : "135", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.A_re_3_U", "Parent" : "131"},
	{"ID" : "136", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.A_im_U", "Parent" : "131"},
	{"ID" : "137", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.A_im_1_U", "Parent" : "131"},
	{"ID" : "138", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.A_im_2_U", "Parent" : "131"},
	{"ID" : "139", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.A_im_3_U", "Parent" : "131"},
	{"ID" : "140", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.B_re_U", "Parent" : "131"},
	{"ID" : "141", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.B_re_1_U", "Parent" : "131"},
	{"ID" : "142", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.B_re_2_U", "Parent" : "131"},
	{"ID" : "143", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.B_re_3_U", "Parent" : "131"},
	{"ID" : "144", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.B_im_U", "Parent" : "131"},
	{"ID" : "145", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.B_im_1_U", "Parent" : "131"},
	{"ID" : "146", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.B_im_2_U", "Parent" : "131"},
	{"ID" : "147", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.B_im_3_U", "Parent" : "131"},
	{"ID" : "148", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.C_re_U", "Parent" : "131"},
	{"ID" : "149", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.C_im_U", "Parent" : "131"},
	{"ID" : "150", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "131", "Child" : ["151"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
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
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixInverseAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "151", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "150"},
	{"ID" : "152", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "131", "Child" : ["153"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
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
			{"Name" : "matrixBStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixBStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "153", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "152"},
	{"ID" : "154", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "131", "Child" : ["155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185"],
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
	{"ID" : "155", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U219", "Parent" : "154"},
	{"ID" : "156", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U220", "Parent" : "154"},
	{"ID" : "157", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U221", "Parent" : "154"},
	{"ID" : "158", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U222", "Parent" : "154"},
	{"ID" : "159", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U223", "Parent" : "154"},
	{"ID" : "160", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U224", "Parent" : "154"},
	{"ID" : "161", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "154"},
	{"ID" : "162", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "154"},
	{"ID" : "163", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U227", "Parent" : "154"},
	{"ID" : "164", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U228", "Parent" : "154"},
	{"ID" : "165", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U229", "Parent" : "154"},
	{"ID" : "166", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U230", "Parent" : "154"},
	{"ID" : "167", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U231", "Parent" : "154"},
	{"ID" : "168", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U232", "Parent" : "154"},
	{"ID" : "169", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U233", "Parent" : "154"},
	{"ID" : "170", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U234", "Parent" : "154"},
	{"ID" : "171", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U235", "Parent" : "154"},
	{"ID" : "172", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U236", "Parent" : "154"},
	{"ID" : "173", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U237", "Parent" : "154"},
	{"ID" : "174", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U238", "Parent" : "154"},
	{"ID" : "175", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U239", "Parent" : "154"},
	{"ID" : "176", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U240", "Parent" : "154"},
	{"ID" : "177", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U241", "Parent" : "154"},
	{"ID" : "178", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U242", "Parent" : "154"},
	{"ID" : "179", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U243", "Parent" : "154"},
	{"ID" : "180", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U244", "Parent" : "154"},
	{"ID" : "181", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U245", "Parent" : "154"},
	{"ID" : "182", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U246", "Parent" : "154"},
	{"ID" : "183", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U247", "Parent" : "154"},
	{"ID" : "184", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U248", "Parent" : "154"},
	{"ID" : "185", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "154"},
	{"ID" : "186", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "131", "Child" : ["187"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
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
			{"Name" : "matrixXStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixXStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "187", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "186"},
	{"ID" : "188", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.matrixInverseAStrm_U", "Parent" : "2"},
	{"ID" : "189", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.least_squares_4_U0.start_for_matrixMultiply_1_U0_U", "Parent" : "2"}]}


set ArgLastReadFirstWriteLatency {
	top {
		args_a {Type I LastRead -1 FirstWrite -1}
		args_b {Type I LastRead -1 FirstWrite -1}
		matrixXStrm {Type O LastRead -1 FirstWrite 1}
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixBStrm {Type I LastRead 1 FirstWrite -1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	least_squares_4_s {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixBStrm {Type I LastRead 1 FirstWrite -1}
		matrixXStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_s {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_s {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i {
		empty_23 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations {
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
	qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q {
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
	qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop {
		zext_ln833 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	backSubstitute_4_x_complex_x_complex_backSubstituteTraits_s {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseRStrm {Type O LastRead -1 FirstWrite 1}}
	backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s {
		A_re {Type I LastRead 4 FirstWrite -1}
		A_im {Type I LastRead 4 FirstWrite -1}
		B_re {Type O LastRead -1 FirstWrite 0}
		B_im {Type O LastRead -1 FirstWrite 0}}
	backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di {
		A_re {Type I LastRead 0 FirstWrite -1}
		diag_re {Type O LastRead -1 FirstWrite 5}
		diag_im {Type O LastRead -1 FirstWrite 0}}
	backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s {
		A_1_cast_i {Type I LastRead 0 FirstWrite -1}
		A_0_cast_i {Type I LastRead 0 FirstWrite -1}
		diag_recip_low_re {Type I LastRead 0 FirstWrite -1}
		diag_recip_low_im {Type I LastRead 0 FirstWrite -1}
		i_1 {Type I LastRead 0 FirstWrite -1}
		cmp27 {Type I LastRead 0 FirstWrite -1}
		zext_ln295 {Type I LastRead 0 FirstWrite -1}
		B_re {Type O LastRead -1 FirstWrite 0}
		B_im {Type O LastRead -1 FirstWrite 0}
		zext_ln299 {Type I LastRead 0 FirstWrite -1}
		subst_prod_m1_re {Type I LastRead 0 FirstWrite -1}
		subst_prod_m1_im {Type I LastRead 0 FirstWrite -1}}
	backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4 {
		B_re {Type I LastRead 0 FirstWrite -1}
		B_im {Type I LastRead 0 FirstWrite -1}
		matrixInverseRStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply {
		matrixInverseRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		matrixInverseRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_re {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAlt2 {
		A_re {Type I LastRead 0 FirstWrite -1}
		A_im {Type I LastRead 0 FirstWrite -1}
		B_re {Type I LastRead 0 FirstWrite -1}
		B_im {Type I LastRead 0 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 5}
		C_im {Type O LastRead -1 FirstWrite 5}}
	matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1 {
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}
		matrixBStrm {Type I LastRead 1 FirstWrite -1}
		matrixXStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_3 {Type O LastRead -1 FirstWrite 1}
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_3 {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixBStrm {Type I LastRead 1 FirstWrite -1}}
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
	matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixXStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "203", "Max" : "438"}
	, {"Name" : "Interval", "Min" : "204", "Max" : "439"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixXStrm { ap_fifo {  { matrixXStrm_din fifo_data_in 1 64 }  { matrixXStrm_full_n fifo_status 0 1 }  { matrixXStrm_write fifo_port_we 1 1 } } }
	matrixAStrm { ap_fifo {  { matrixAStrm_dout fifo_data_in 0 64 }  { matrixAStrm_empty_n fifo_status 0 1 }  { matrixAStrm_read fifo_port_we 1 1 } } }
	matrixBStrm { ap_fifo {  { matrixBStrm_dout fifo_data_in 0 64 }  { matrixBStrm_empty_n fifo_status 0 1 }  { matrixBStrm_read fifo_port_we 1 1 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
	matrixXStrm { fifo_write 1 no_conditional }
	matrixAStrm { fifo_read 1 no_conditional }
	matrixBStrm { fifo_read 1 no_conditional }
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
