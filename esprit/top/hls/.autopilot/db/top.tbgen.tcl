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
	{ args_Delta int 32 regular {axi_slave 0}  }
	{ args_frequency int 32 regular {axi_slave 0}  }
	{ args_c int 32 regular {axi_slave 0}  }
	{ vectorXStrm int 64 regular {fifo 0 volatile }  }
	{ vectorDoAsStrm int 32 regular {fifo 1 volatile }  }
	{ NumberSourcesStrm int 32 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "args_Delta", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":20}, "offset_end" : {"in":27}} , 
 	{ "Name" : "args_frequency", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":28}, "offset_end" : {"in":35}} , 
 	{ "Name" : "args_c", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":36}, "offset_end" : {"in":43}} , 
 	{ "Name" : "vectorXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "vectorDoAsStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "NumberSourcesStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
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
	{ vectorXStrm_dout sc_in sc_lv 64 signal 3 } 
	{ vectorXStrm_empty_n sc_in sc_logic 1 signal 3 } 
	{ vectorXStrm_read sc_out sc_logic 1 signal 3 } 
	{ vectorDoAsStrm_din sc_out sc_lv 32 signal 4 } 
	{ vectorDoAsStrm_full_n sc_in sc_logic 1 signal 4 } 
	{ vectorDoAsStrm_write sc_out sc_logic 1 signal 4 } 
	{ NumberSourcesStrm_din sc_out sc_lv 32 signal 5 } 
	{ NumberSourcesStrm_full_n sc_in sc_logic 1 signal 5 } 
	{ NumberSourcesStrm_write sc_out sc_logic 1 signal 5 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"top","role":"start","value":"0","valid_bit":"0"},{"name":"top","role":"continue","value":"0","valid_bit":"4"},{"name":"top","role":"auto_start","value":"0","valid_bit":"7"},{"name":"args_Delta","role":"data","value":"20"},{"name":"args_frequency","role":"data","value":"28"},{"name":"args_c","role":"data","value":"36"}] },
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
 	{ "name": "vectorDoAsStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "din" }} , 
 	{ "name": "vectorDoAsStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "full_n" }} , 
 	{ "name": "vectorDoAsStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "write" }} , 
 	{ "name": "NumberSourcesStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "NumberSourcesStrm", "role": "din" }} , 
 	{ "name": "NumberSourcesStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "NumberSourcesStrm", "role": "full_n" }} , 
 	{ "name": "NumberSourcesStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "NumberSourcesStrm", "role": "write" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "756", "757", "758", "759", "760"],
		"CDFG" : "top",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "23024", "EstimateLatencyMax" : "24552",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "2", "Name" : "Block_entry_split_proc_U0"}],
		"OutputProcess" : [
			{"ID" : "756", "Name" : "Block_entry_split_split_split_proc9_U0"}],
		"Port" : [
			{"Name" : "args_Delta", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_Delta"}]},
			{"Name" : "args_frequency", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_frequency"}]},
			{"Name" : "args_c", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_c"}]},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "vectorXStrm"}]},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "vectorDoAsStrm"}]},
			{"Name" : "NumberSourcesStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "756", "SubInstance" : "Block_entry_split_split_split_proc9_U0", "Port" : "NumberSourcesStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "cordic_ctab_table_128"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "esprit_4_50_100_U0", "Port" : "cordic_apfixed_circ_table_arctan_128"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.control_s_axi_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.Block_entry_split_proc_U0", "Parent" : "0",
		"CDFG" : "Block_entry_split_proc",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "args_Delta", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_frequency", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_c", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0", "Parent" : "0", "Child" : ["4", "5", "65", "270", "372", "385", "388", "564", "690", "694", "734", "735", "736", "737", "738", "739", "740", "741", "742", "743", "744", "745", "746", "747", "748", "749", "750", "751", "752", "753", "754", "755"],
		"CDFG" : "esprit_4_50_100_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "23023", "EstimateLatencyMax" : "24551",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "4", "Name" : "entry_proc_U0"},
			{"ID" : "5", "Name" : "welford_covariance_4_U0"}],
		"OutputProcess" : [
			{"ID" : "694", "Name" : "retrieve_doas_3_U0"},
			{"ID" : "734", "Name" : "output_number_sources_U0"}],
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "757", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "758", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "759", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "welford_covariance_4_U0", "Port" : "vectorXStrm"}]},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "694", "SubInstance" : "retrieve_doas_3_U0", "Port" : "vectorDoAsStrm"}]},
			{"Name" : "numberSources", "Type" : "None", "Direction" : "O", "DependentProc" : ["756"], "DependentChan" : "760", "DependentChanDepth" : "2", "DependentChanType" : "1",
				"SubConnect" : [
					{"ID" : "734", "SubInstance" : "output_number_sources_U0", "Port" : "numberSourcesOut"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "qr_iteration_4_50_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "qr_iteration_4_50_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "qr_iteration_4_50_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "qr_iteration_4_50_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "270", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "least_squares_3_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "564", "SubInstance" : "qr_iteration_3_100_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "564", "SubInstance" : "qr_iteration_3_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "564", "SubInstance" : "qr_iteration_3_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "564", "SubInstance" : "qr_iteration_3_100_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "694", "SubInstance" : "retrieve_doas_3_U0", "Port" : "cordic_ctab_table_128"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "694", "SubInstance" : "retrieve_doas_3_U0", "Port" : "cordic_apfixed_circ_table_arctan_128"}]}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.entry_proc_U0", "Parent" : "3",
		"CDFG" : "entry_proc",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "757", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "args_Delta_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["694"], "DependentChan" : "735", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_Delta_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "758", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "args_frequency_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["694"], "DependentChan" : "736", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_frequency_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "759", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "args_c_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["694"], "DependentChan" : "737", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_c_c_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0", "Parent" : "3", "Child" : ["6", "8", "20", "26", "54", "58", "59", "60", "61", "62", "63", "64"],
		"CDFG" : "welford_covariance_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "23023", "EstimateLatencyMax" : "23023",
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
					{"ID" : "6", "SubInstance" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_338", "Port" : "vectorXStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["65"], "DependentChan" : "738", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "8", "SubInstance" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360", "Port" : "matrixCovarianceStrm", "Inst_start_state" : "2", "Inst_end_state" : "8"}]}],
		"Loop" : [
			{"Name" : "accumulate_variance", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "8", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "6", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_338", "Parent" : "5", "Child" : ["7"],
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
	{"ID" : "7", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_338.flow_control_loop_pipe_sequential_init_U", "Parent" : "6"},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360", "Parent" : "5", "Child" : ["9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19"],
		"CDFG" : "welford_covariance_4_Pipeline_output_row_output_col",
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
			{"Name" : "R_re_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_1_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_2_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_3_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_4_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_5_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_6_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_7_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_8_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_9_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_10_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_11_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_12_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_13_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_14_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_re_15_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_1_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_2_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_3_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_4_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_5_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_6_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_7_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_8_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_9_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_10_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_11_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_12_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_13_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_14_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_15_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "output_row_output_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "9", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U179", "Parent" : "8"},
	{"ID" : "10", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U180", "Parent" : "8"},
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U181", "Parent" : "8"},
	{"ID" : "12", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U182", "Parent" : "8"},
	{"ID" : "13", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U183", "Parent" : "8"},
	{"ID" : "14", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U184", "Parent" : "8"},
	{"ID" : "15", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U185", "Parent" : "8"},
	{"ID" : "16", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U186", "Parent" : "8"},
	{"ID" : "17", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U187", "Parent" : "8"},
	{"ID" : "18", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U188", "Parent" : "8"},
	{"ID" : "19", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.flow_control_loop_pipe_sequential_init_U", "Parent" : "8"},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398", "Parent" : "5", "Child" : ["21", "22", "23", "24", "25"],
		"CDFG" : "welford_covariance_4_Pipeline_calc_mean_next",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "13", "EstimateLatencyMax" : "13",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mux_case_3215512", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214505", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213498", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212493", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211486", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210479", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209472", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0208467", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0352_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1356_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2362_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3368_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0172374_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1173378_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2174384_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3175390_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0176396", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1177400", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2178406", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3179412", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0180418", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1181422", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2182428", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3183434", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2214503_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1213496_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0212491_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3211484_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2210477_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1209470_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0208465_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "calc_mean_next", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter8", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter8", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "21", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U33", "Parent" : "20"},
	{"ID" : "22", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U34", "Parent" : "20"},
	{"ID" : "23", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U35", "Parent" : "20"},
	{"ID" : "24", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U36", "Parent" : "20"},
	{"ID" : "25", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.flow_control_loop_pipe_sequential_init_U", "Parent" : "20"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435", "Parent" : "5", "Child" : ["27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53"],
		"CDFG" : "welford_covariance_4_Pipeline_update_variance_row_update_variance_col",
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
			{"Name" : "R_re", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "mux_case_0352_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1356_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2362_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3368_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0172374_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1173378_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2174384_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3175390_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0176396", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1177400", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2178406", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3179412", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0180418", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1181422", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2182428", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3183434", "Type" : "None", "Direction" : "I"},
			{"Name" : "R_im_15", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_14", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_13", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_12", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_11", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_10", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_9", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_8", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_7", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_6", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_5", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_4", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_3", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_2", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_im_1", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_15", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_14", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_13", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_12", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_11", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_10", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_9", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_8", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_7", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_6", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_5", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_4", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_3", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_2", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R_re_1", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "mux_case_0208465_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209470_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210477_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211484_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212491_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213496_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214503_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_reload", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_variance_row_update_variance_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "27", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fsub_32ns_32ns_32_2_full_dsp_1_U75", "Parent" : "26"},
	{"ID" : "28", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U76", "Parent" : "26"},
	{"ID" : "29", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U77", "Parent" : "26"},
	{"ID" : "30", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U78", "Parent" : "26"},
	{"ID" : "31", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U79", "Parent" : "26"},
	{"ID" : "32", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U80", "Parent" : "26"},
	{"ID" : "33", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U81", "Parent" : "26"},
	{"ID" : "34", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U82", "Parent" : "26"},
	{"ID" : "35", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U83", "Parent" : "26"},
	{"ID" : "36", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U84", "Parent" : "26"},
	{"ID" : "37", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U85", "Parent" : "26"},
	{"ID" : "38", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U86", "Parent" : "26"},
	{"ID" : "39", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U87", "Parent" : "26"},
	{"ID" : "40", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U88", "Parent" : "26"},
	{"ID" : "41", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U89", "Parent" : "26"},
	{"ID" : "42", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U90", "Parent" : "26"},
	{"ID" : "43", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U91", "Parent" : "26"},
	{"ID" : "44", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U92", "Parent" : "26"},
	{"ID" : "45", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U93", "Parent" : "26"},
	{"ID" : "46", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U94", "Parent" : "26"},
	{"ID" : "47", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U95", "Parent" : "26"},
	{"ID" : "48", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U96", "Parent" : "26"},
	{"ID" : "49", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U97", "Parent" : "26"},
	{"ID" : "50", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U98", "Parent" : "26"},
	{"ID" : "51", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U99", "Parent" : "26"},
	{"ID" : "52", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U100", "Parent" : "26"},
	{"ID" : "53", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.flow_control_loop_pipe_sequential_init_U", "Parent" : "26"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495", "Parent" : "5", "Child" : ["55", "56", "57"],
		"CDFG" : "welford_covariance_4_Pipeline_update_mean",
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
			{"Name" : "mux_case_0208465_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209470_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210477_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211484_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212491_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213496_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214503_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3183435_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2182429_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1181423_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0180419_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3179413_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2178407_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1177401_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0176397_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "update_mean", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "55", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.sparsemux_9_2_32_1_1_U159", "Parent" : "54"},
	{"ID" : "56", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.sparsemux_9_2_32_1_1_U160", "Parent" : "54"},
	{"ID" : "57", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.flow_control_loop_pipe_sequential_init_U", "Parent" : "54"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.sitofp_32ns_32_2_no_dsp_1_U222", "Parent" : "5"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.fsub_32ns_32ns_32_2_full_dsp_1_U223", "Parent" : "5"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.fsub_32ns_32ns_32_2_full_dsp_1_U224", "Parent" : "5"},
	{"ID" : "61", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "5"},
	{"ID" : "62", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "5"},
	{"ID" : "63", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U227", "Parent" : "5"},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.welford_covariance_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U228", "Parent" : "5"},
	{"ID" : "65", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0", "Parent" : "3", "Child" : ["66", "68", "70", "262", "264", "266", "267", "268", "269"],
		"CDFG" : "qr_iteration_4_50_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11311", "EstimateLatencyMax" : "23061",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "5",
		"StartFifo" : "start_for_qr_iteration_4_50_U0_U",
		"Port" : [
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["5"], "DependentChan" : "738", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "68", "SubInstance" : "grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_93", "Port" : "matrixCovarianceStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["270"], "DependentChan" : "739", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "262", "SubInstance" : "grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_116", "Port" : "vectorCovarianceEigvalsStrm", "Inst_start_state" : "7", "Inst_end_state" : "11"}]},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["372"], "DependentChan" : "740", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "262", "SubInstance" : "grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_116", "Port" : "matrixCovarianceEigvecsStrm", "Inst_start_state" : "7", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "70", "SubInstance" : "grp_qr_single_iteration_4_s_fu_100", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "7", "Inst_end_state" : "8"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "70", "SubInstance" : "grp_qr_single_iteration_4_s_fu_100", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "7", "Inst_end_state" : "8"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "70", "SubInstance" : "grp_qr_single_iteration_4_s_fu_100", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "7", "Inst_end_state" : "8"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "70", "SubInstance" : "grp_qr_single_iteration_4_s_fu_100", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "7", "Inst_end_state" : "8"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state7", "LastState" : ["ap_ST_fsm_state10"], "QuitState" : ["ap_ST_fsm_state7"], "PreState" : ["ap_ST_fsm_state6"], "PostState" : ["ap_ST_fsm_state11"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_88", "Parent" : "65", "Child" : ["67"],
		"CDFG" : "qr_iteration_4_50_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2",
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
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_173_1_VITIS_LOOP_174_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "67", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_88.flow_control_loop_pipe_sequential_init_U", "Parent" : "66"},
	{"ID" : "68", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_93", "Parent" : "65", "Child" : ["69"],
		"CDFG" : "qr_iteration_4_50_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4",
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
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_184_3_VITIS_LOOP_185_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "69", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_93.flow_control_loop_pipe_sequential_init_U", "Parent" : "68"},
	{"ID" : "70", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100", "Parent" : "65", "Child" : ["71", "139", "141", "198", "255", "256", "257", "258", "259", "260", "261"],
		"CDFG" : "qr_single_iteration_4_s",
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
			{"ID" : "71", "Name" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0"}],
		"OutputProcess" : [
			{"ID" : "141", "Name" : "matrixMultiply_U0"},
			{"ID" : "198", "Name" : "matrixMultiply_1_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "141", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "198", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUinStrm"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "198", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUoutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]}]},
	{"ID" : "71", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Parent" : "70", "Child" : ["72"],
		"CDFG" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s",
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
					{"ID" : "72", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["139"], "DependentChan" : "255", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["141"], "DependentChan" : "256", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "72", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "71", "Child" : ["73", "74", "75", "76", "77", "78", "80", "113", "122", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s",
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
					{"ID" : "78", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "122", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixQStrm1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "122", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "80", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "80", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "80", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "73", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_1_U", "Parent" : "72"},
	{"ID" : "74", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "72"},
	{"ID" : "75", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "72"},
	{"ID" : "76", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "72"},
	{"ID" : "77", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "72"},
	{"ID" : "78", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Parent" : "72", "Child" : ["79"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1",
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
			{"Name" : "empty_38", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "79", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "78"},
	{"ID" : "80", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Parent" : "72", "Child" : ["81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3",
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
			{"Name" : "sext_ln785", "Type" : "None", "Direction" : "I"},
			{"Name" : "add_ln785", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "81", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1_U", "Parent" : "80"},
	{"ID" : "82", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1_U", "Parent" : "80"},
	{"ID" : "83", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1_U", "Parent" : "80"},
	{"ID" : "84", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U256", "Parent" : "80"},
	{"ID" : "85", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U257", "Parent" : "80"},
	{"ID" : "86", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U258", "Parent" : "80"},
	{"ID" : "87", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U259", "Parent" : "80"},
	{"ID" : "88", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U260", "Parent" : "80"},
	{"ID" : "89", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U261", "Parent" : "80"},
	{"ID" : "90", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U262", "Parent" : "80"},
	{"ID" : "91", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U263", "Parent" : "80"},
	{"ID" : "92", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U264", "Parent" : "80"},
	{"ID" : "93", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U265", "Parent" : "80"},
	{"ID" : "94", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U266", "Parent" : "80"},
	{"ID" : "95", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U267", "Parent" : "80"},
	{"ID" : "96", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U268", "Parent" : "80"},
	{"ID" : "97", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U269", "Parent" : "80"},
	{"ID" : "98", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U270", "Parent" : "80"},
	{"ID" : "99", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U271", "Parent" : "80"},
	{"ID" : "100", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U272", "Parent" : "80"},
	{"ID" : "101", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fsqrt_32ns_32ns_32_4_no_dsp_1_U273", "Parent" : "80"},
	{"ID" : "102", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.sparsemux_7_2_32_1_1_U274", "Parent" : "80"},
	{"ID" : "103", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "80"},
	{"ID" : "104", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.frp_pipeline_valid_U", "Parent" : "80"},
	{"ID" : "105", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_0_U", "Parent" : "80"},
	{"ID" : "106", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_1_U", "Parent" : "80"},
	{"ID" : "107", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_2_U", "Parent" : "80"},
	{"ID" : "108", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_3_U", "Parent" : "80"},
	{"ID" : "109", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_4_U", "Parent" : "80"},
	{"ID" : "110", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_1_U", "Parent" : "80"},
	{"ID" : "111", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_2_U", "Parent" : "80"},
	{"ID" : "112", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_U", "Parent" : "80"},
	{"ID" : "113", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268", "Parent" : "72", "Child" : ["114", "115", "116", "117", "118", "119", "120", "121"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin",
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
			{"Name" : "zext_ln842", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "zext_ln842_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "G_delay_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_11", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_11", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "rot_col", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_r", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage3", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage3_subdone", "QuitState" : "ap_ST_fsm_pp0_stage3", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage3_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "114", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U298", "Parent" : "113"},
	{"ID" : "115", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.faddfsub_32ns_32ns_32_2_full_dsp_1_U299", "Parent" : "113"},
	{"ID" : "116", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U300", "Parent" : "113"},
	{"ID" : "117", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U305", "Parent" : "113"},
	{"ID" : "118", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U306", "Parent" : "113"},
	{"ID" : "119", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U307", "Parent" : "113"},
	{"ID" : "120", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U308", "Parent" : "113"},
	{"ID" : "121", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "113"},
	{"ID" : "122", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Parent" : "72", "Child" : ["123"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2",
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
			{"Name" : "zext_ln849", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "zext_ln862", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "col_assign_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "123", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "122"},
	{"ID" : "124", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U334", "Parent" : "72"},
	{"ID" : "125", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U335", "Parent" : "72"},
	{"ID" : "126", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U336", "Parent" : "72"},
	{"ID" : "127", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U337", "Parent" : "72"},
	{"ID" : "128", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U338", "Parent" : "72"},
	{"ID" : "129", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U339", "Parent" : "72"},
	{"ID" : "130", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U340", "Parent" : "72"},
	{"ID" : "131", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "72"},
	{"ID" : "132", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "72"},
	{"ID" : "133", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "72"},
	{"ID" : "134", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "72"},
	{"ID" : "135", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "72"},
	{"ID" : "136", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "72"},
	{"ID" : "137", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "72"},
	{"ID" : "138", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "72"},
	{"ID" : "139", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.copy_matrxStrm_4_U0", "Parent" : "70", "Child" : ["140"],
		"CDFG" : "copy_matrxStrm_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "71",
		"StartFifo" : "start_for_copy_matrxStrm_4_U0_U",
		"Port" : [
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["71"], "DependentChan" : "255", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["141"], "DependentChan" : "257", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["198"], "DependentChan" : "258", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm3_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_109_1_VITIS_LOOP_110_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "140", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.copy_matrxStrm_4_U0.flow_control_loop_pipe_U", "Parent" : "139"},
	{"ID" : "141", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0", "Parent" : "70", "Child" : ["142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "162", "164", "196"],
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
		"StartSource" : "71",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["71"], "DependentChan" : "256", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "160", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["139"], "DependentChan" : "257", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "162", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "196", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "142", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_re_U", "Parent" : "141"},
	{"ID" : "143", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_re_1_U", "Parent" : "141"},
	{"ID" : "144", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_re_2_U", "Parent" : "141"},
	{"ID" : "145", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_re_3_U", "Parent" : "141"},
	{"ID" : "146", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_im_U", "Parent" : "141"},
	{"ID" : "147", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_im_1_U", "Parent" : "141"},
	{"ID" : "148", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_im_2_U", "Parent" : "141"},
	{"ID" : "149", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_im_3_U", "Parent" : "141"},
	{"ID" : "150", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_re_U", "Parent" : "141"},
	{"ID" : "151", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_re_1_U", "Parent" : "141"},
	{"ID" : "152", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_re_2_U", "Parent" : "141"},
	{"ID" : "153", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_re_3_U", "Parent" : "141"},
	{"ID" : "154", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_im_U", "Parent" : "141"},
	{"ID" : "155", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_im_1_U", "Parent" : "141"},
	{"ID" : "156", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_im_2_U", "Parent" : "141"},
	{"ID" : "157", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_im_3_U", "Parent" : "141"},
	{"ID" : "158", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.C_re_U", "Parent" : "141"},
	{"ID" : "159", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.C_im_U", "Parent" : "141"},
	{"ID" : "160", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "141", "Child" : ["161"],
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
	{"ID" : "161", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "160"},
	{"ID" : "162", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "141", "Child" : ["163"],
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
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm2_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "163", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "162"},
	{"ID" : "164", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "141", "Child" : ["165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195"],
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
	{"ID" : "165", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U378", "Parent" : "164"},
	{"ID" : "166", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U379", "Parent" : "164"},
	{"ID" : "167", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U380", "Parent" : "164"},
	{"ID" : "168", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U381", "Parent" : "164"},
	{"ID" : "169", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U382", "Parent" : "164"},
	{"ID" : "170", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U383", "Parent" : "164"},
	{"ID" : "171", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U384", "Parent" : "164"},
	{"ID" : "172", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U385", "Parent" : "164"},
	{"ID" : "173", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U386", "Parent" : "164"},
	{"ID" : "174", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U387", "Parent" : "164"},
	{"ID" : "175", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U388", "Parent" : "164"},
	{"ID" : "176", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U389", "Parent" : "164"},
	{"ID" : "177", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U390", "Parent" : "164"},
	{"ID" : "178", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U391", "Parent" : "164"},
	{"ID" : "179", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U392", "Parent" : "164"},
	{"ID" : "180", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U393", "Parent" : "164"},
	{"ID" : "181", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U394", "Parent" : "164"},
	{"ID" : "182", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U395", "Parent" : "164"},
	{"ID" : "183", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U396", "Parent" : "164"},
	{"ID" : "184", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U397", "Parent" : "164"},
	{"ID" : "185", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U398", "Parent" : "164"},
	{"ID" : "186", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U399", "Parent" : "164"},
	{"ID" : "187", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U400", "Parent" : "164"},
	{"ID" : "188", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U401", "Parent" : "164"},
	{"ID" : "189", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U402", "Parent" : "164"},
	{"ID" : "190", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U403", "Parent" : "164"},
	{"ID" : "191", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U404", "Parent" : "164"},
	{"ID" : "192", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U405", "Parent" : "164"},
	{"ID" : "193", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U406", "Parent" : "164"},
	{"ID" : "194", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U407", "Parent" : "164"},
	{"ID" : "195", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "164"},
	{"ID" : "196", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "141", "Child" : ["197"],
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
	{"ID" : "197", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "196"},
	{"ID" : "198", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0", "Parent" : "70", "Child" : ["199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "219", "221", "253"],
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
		"StartSource" : "139",
		"StartFifo" : "start_for_matrixMultiply_1_U0_U",
		"Port" : [
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "217", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixUinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["139"], "DependentChan" : "258", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "219", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm3", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "253", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixUoutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "199", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_re_U", "Parent" : "198"},
	{"ID" : "200", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_re_1_U", "Parent" : "198"},
	{"ID" : "201", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_re_2_U", "Parent" : "198"},
	{"ID" : "202", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_re_3_U", "Parent" : "198"},
	{"ID" : "203", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_im_U", "Parent" : "198"},
	{"ID" : "204", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_im_1_U", "Parent" : "198"},
	{"ID" : "205", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_im_2_U", "Parent" : "198"},
	{"ID" : "206", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_im_3_U", "Parent" : "198"},
	{"ID" : "207", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_re_U", "Parent" : "198"},
	{"ID" : "208", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_re_1_U", "Parent" : "198"},
	{"ID" : "209", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_re_2_U", "Parent" : "198"},
	{"ID" : "210", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_re_3_U", "Parent" : "198"},
	{"ID" : "211", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_im_U", "Parent" : "198"},
	{"ID" : "212", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_im_1_U", "Parent" : "198"},
	{"ID" : "213", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_im_2_U", "Parent" : "198"},
	{"ID" : "214", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_im_3_U", "Parent" : "198"},
	{"ID" : "215", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.C_re_U", "Parent" : "198"},
	{"ID" : "216", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.C_im_U", "Parent" : "198"},
	{"ID" : "217", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "198", "Child" : ["218"],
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
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "218", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "217"},
	{"ID" : "219", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "198", "Child" : ["220"],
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
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm3_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "220", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "219"},
	{"ID" : "221", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "198", "Child" : ["222", "223", "224", "225", "226", "227", "228", "229", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "252"],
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
	{"ID" : "222", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U378", "Parent" : "221"},
	{"ID" : "223", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U379", "Parent" : "221"},
	{"ID" : "224", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U380", "Parent" : "221"},
	{"ID" : "225", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U381", "Parent" : "221"},
	{"ID" : "226", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U382", "Parent" : "221"},
	{"ID" : "227", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U383", "Parent" : "221"},
	{"ID" : "228", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U384", "Parent" : "221"},
	{"ID" : "229", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U385", "Parent" : "221"},
	{"ID" : "230", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U386", "Parent" : "221"},
	{"ID" : "231", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U387", "Parent" : "221"},
	{"ID" : "232", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U388", "Parent" : "221"},
	{"ID" : "233", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U389", "Parent" : "221"},
	{"ID" : "234", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U390", "Parent" : "221"},
	{"ID" : "235", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U391", "Parent" : "221"},
	{"ID" : "236", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U392", "Parent" : "221"},
	{"ID" : "237", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U393", "Parent" : "221"},
	{"ID" : "238", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U394", "Parent" : "221"},
	{"ID" : "239", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U395", "Parent" : "221"},
	{"ID" : "240", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U396", "Parent" : "221"},
	{"ID" : "241", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U397", "Parent" : "221"},
	{"ID" : "242", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U398", "Parent" : "221"},
	{"ID" : "243", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U399", "Parent" : "221"},
	{"ID" : "244", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U400", "Parent" : "221"},
	{"ID" : "245", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U401", "Parent" : "221"},
	{"ID" : "246", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U402", "Parent" : "221"},
	{"ID" : "247", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U403", "Parent" : "221"},
	{"ID" : "248", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U404", "Parent" : "221"},
	{"ID" : "249", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U405", "Parent" : "221"},
	{"ID" : "250", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U406", "Parent" : "221"},
	{"ID" : "251", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U407", "Parent" : "221"},
	{"ID" : "252", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "221"},
	{"ID" : "253", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "198", "Child" : ["254"],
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
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUoutStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "254", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "253"},
	{"ID" : "255", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixQStrm1_U", "Parent" : "70"},
	{"ID" : "256", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixRStrm_U", "Parent" : "70"},
	{"ID" : "257", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixQStrm2_U", "Parent" : "70"},
	{"ID" : "258", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.matrixQStrm3_U", "Parent" : "70"},
	{"ID" : "259", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.start_for_copy_matrxStrm_4_U0_U", "Parent" : "70"},
	{"ID" : "260", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.start_for_matrixMultiply_U0_U", "Parent" : "70"},
	{"ID" : "261", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_single_iteration_4_s_fu_100.start_for_matrixMultiply_1_U0_U", "Parent" : "70"},
	{"ID" : "262", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_116", "Parent" : "65", "Child" : ["263"],
		"CDFG" : "qr_iteration_4_50_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8",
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
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceEigvecsStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorCovarianceEigvalsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_204_7_VITIS_LOOP_205_8", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "263", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_116.flow_control_loop_pipe_sequential_init_U", "Parent" : "262"},
	{"ID" : "264", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6_fu_126", "Parent" : "65", "Child" : ["265"],
		"CDFG" : "qr_iteration_4_50_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6",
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
			{"Name" : "VITIS_LOOP_195_5_VITIS_LOOP_196_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "265", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.grp_qr_iteration_4_50_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6_fu_126.flow_control_loop_pipe_sequential_init_U", "Parent" : "264"},
	{"ID" : "266", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.matrixTinStrm_fifo_U", "Parent" : "65"},
	{"ID" : "267", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.matrixToutStrm_fifo_U", "Parent" : "65"},
	{"ID" : "268", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.matrixUinStrm_fifo_U", "Parent" : "65"},
	{"ID" : "269", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_4_50_U0.matrixUoutStrm_fifo_U", "Parent" : "65"},
	{"ID" : "270", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0", "Parent" : "3", "Child" : ["271", "272", "273", "274", "275", "276", "279", "300", "321", "342", "345", "347", "349", "351", "353", "355", "358", "359", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "370", "371"],
		"CDFG" : "mdl_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "56", "EstimateLatencyMax" : "56",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "65",
		"StartFifo" : "start_for_mdl_4_U0_U",
		"Port" : [
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["65"], "DependentChan" : "739", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "276", "SubInstance" : "grp_mdl_4_Pipeline_VITIS_LOOP_43_1_fu_321", "Port" : "vectorCovarianceEigvalsStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "279", "SubInstance" : "grp_pow_generic_float_s_fu_329", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "321", "SubInstance" : "grp_pow_generic_float_s_fu_373", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "300", "SubInstance" : "grp_pow_generic_float_s_fu_352", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "279", "SubInstance" : "grp_pow_generic_float_s_fu_329", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "321", "SubInstance" : "grp_pow_generic_float_s_fu_373", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "300", "SubInstance" : "grp_pow_generic_float_s_fu_352", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "279", "SubInstance" : "grp_pow_generic_float_s_fu_329", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "321", "SubInstance" : "grp_pow_generic_float_s_fu_373", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "300", "SubInstance" : "grp_pow_generic_float_s_fu_352", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "279", "SubInstance" : "grp_pow_generic_float_s_fu_329", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "321", "SubInstance" : "grp_pow_generic_float_s_fu_373", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "300", "SubInstance" : "grp_pow_generic_float_s_fu_352", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "279", "SubInstance" : "grp_pow_generic_float_s_fu_329", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "321", "SubInstance" : "grp_pow_generic_float_s_fu_373", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "300", "SubInstance" : "grp_pow_generic_float_s_fu_352", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "279", "SubInstance" : "grp_pow_generic_float_s_fu_329", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "321", "SubInstance" : "grp_pow_generic_float_s_fu_373", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "300", "SubInstance" : "grp_pow_generic_float_s_fu_352", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "279", "SubInstance" : "grp_pow_generic_float_s_fu_329", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "321", "SubInstance" : "grp_pow_generic_float_s_fu_373", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "300", "SubInstance" : "grp_pow_generic_float_s_fu_352", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]}]},
	{"ID" : "271", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.eigvals_U", "Parent" : "270"},
	{"ID" : "272", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.noise_eigvals_0_U", "Parent" : "270"},
	{"ID" : "273", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.noise_eigvals_1_U", "Parent" : "270"},
	{"ID" : "274", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.noise_eigvals_2_U", "Parent" : "270"},
	{"ID" : "275", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.mdl_costs_U", "Parent" : "270"},
	{"ID" : "276", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_43_1_fu_321", "Parent" : "270", "Child" : ["277", "278"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_43_1",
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
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorCovarianceEigvalsStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "eigvals", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_43_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "277", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_43_1_fu_321.fcmp_32ns_32ns_1_1_no_dsp_1_U486", "Parent" : "276"},
	{"ID" : "278", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_43_1_fu_321.flow_control_loop_pipe_sequential_init_U", "Parent" : "276"},
	{"ID" : "279", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329", "Parent" : "270", "Child" : ["280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "6", "EstimateLatencyMin" : "6", "EstimateLatencyMax" : "6",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "base_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "exp", "Type" : "None", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"}]},
	{"ID" : "280", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "279"},
	{"ID" : "281", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "279"},
	{"ID" : "282", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "279"},
	{"ID" : "283", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "279"},
	{"ID" : "284", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "279"},
	{"ID" : "285", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "279"},
	{"ID" : "286", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "279"},
	{"ID" : "287", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_6ns_41ns_47_1_0_U495", "Parent" : "279"},
	{"ID" : "288", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_6ns_44ns_50_1_0_U496", "Parent" : "279"},
	{"ID" : "289", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_9s_45ns_52_1_0_U497", "Parent" : "279"},
	{"ID" : "290", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_10s_36s_36_1_0_U498", "Parent" : "279"},
	{"ID" : "291", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_23ns_23ns_46_1_0_U499", "Parent" : "279"},
	{"ID" : "292", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_42s_25s_66_1_0_U500", "Parent" : "279"},
	{"ID" : "293", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_25ns_6ns_31_1_0_U501", "Parent" : "279"},
	{"ID" : "294", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_39ns_4ns_43_1_0_U502", "Parent" : "279"},
	{"ID" : "295", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.sparsemux_7_2_1_1_0_U503", "Parent" : "279"},
	{"ID" : "296", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.sparsemux_7_2_1_1_0_U504", "Parent" : "279"},
	{"ID" : "297", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mul_18ns_18ns_36_1_0_U505", "Parent" : "279"},
	{"ID" : "298", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.sparsemux_19_8_32_1_0_U506", "Parent" : "279"},
	{"ID" : "299", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_329.mac_muladd_13s_12ns_16s_25_4_0_U507", "Parent" : "279"},
	{"ID" : "300", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352", "Parent" : "270", "Child" : ["301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "320"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "6", "EstimateLatencyMin" : "6", "EstimateLatencyMax" : "6",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "base_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "exp", "Type" : "None", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"}]},
	{"ID" : "301", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "300"},
	{"ID" : "302", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "300"},
	{"ID" : "303", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "300"},
	{"ID" : "304", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "300"},
	{"ID" : "305", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "300"},
	{"ID" : "306", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "300"},
	{"ID" : "307", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "300"},
	{"ID" : "308", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_6ns_41ns_47_1_0_U495", "Parent" : "300"},
	{"ID" : "309", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_6ns_44ns_50_1_0_U496", "Parent" : "300"},
	{"ID" : "310", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_9s_45ns_52_1_0_U497", "Parent" : "300"},
	{"ID" : "311", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_10s_36s_36_1_0_U498", "Parent" : "300"},
	{"ID" : "312", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_23ns_23ns_46_1_0_U499", "Parent" : "300"},
	{"ID" : "313", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_42s_25s_66_1_0_U500", "Parent" : "300"},
	{"ID" : "314", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_25ns_6ns_31_1_0_U501", "Parent" : "300"},
	{"ID" : "315", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_39ns_4ns_43_1_0_U502", "Parent" : "300"},
	{"ID" : "316", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.sparsemux_7_2_1_1_0_U503", "Parent" : "300"},
	{"ID" : "317", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.sparsemux_7_2_1_1_0_U504", "Parent" : "300"},
	{"ID" : "318", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mul_18ns_18ns_36_1_0_U505", "Parent" : "300"},
	{"ID" : "319", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.sparsemux_19_8_32_1_0_U506", "Parent" : "300"},
	{"ID" : "320", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_352.mac_muladd_13s_12ns_16s_25_4_0_U507", "Parent" : "300"},
	{"ID" : "321", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373", "Parent" : "270", "Child" : ["322", "323", "324", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "6", "EstimateLatencyMin" : "6", "EstimateLatencyMax" : "6",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "base_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "exp", "Type" : "None", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"}]},
	{"ID" : "322", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "321"},
	{"ID" : "323", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "321"},
	{"ID" : "324", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "321"},
	{"ID" : "325", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "321"},
	{"ID" : "326", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "321"},
	{"ID" : "327", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "321"},
	{"ID" : "328", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "321"},
	{"ID" : "329", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_6ns_41ns_47_1_0_U495", "Parent" : "321"},
	{"ID" : "330", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_6ns_44ns_50_1_0_U496", "Parent" : "321"},
	{"ID" : "331", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_9s_45ns_52_1_0_U497", "Parent" : "321"},
	{"ID" : "332", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_10s_36s_36_1_0_U498", "Parent" : "321"},
	{"ID" : "333", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_23ns_23ns_46_1_0_U499", "Parent" : "321"},
	{"ID" : "334", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_42s_25s_66_1_0_U500", "Parent" : "321"},
	{"ID" : "335", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_25ns_6ns_31_1_0_U501", "Parent" : "321"},
	{"ID" : "336", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_39ns_4ns_43_1_0_U502", "Parent" : "321"},
	{"ID" : "337", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.sparsemux_7_2_1_1_0_U503", "Parent" : "321"},
	{"ID" : "338", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.sparsemux_7_2_1_1_0_U504", "Parent" : "321"},
	{"ID" : "339", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mul_18ns_18ns_36_1_0_U505", "Parent" : "321"},
	{"ID" : "340", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.sparsemux_19_8_32_1_0_U506", "Parent" : "321"},
	{"ID" : "341", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_pow_generic_float_s_fu_373.mac_muladd_13s_12ns_16s_25_4_0_U507", "Parent" : "321"},
	{"ID" : "342", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_10_1_fu_394", "Parent" : "270", "Child" : ["343", "344"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_10_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "7", "EstimateLatencyMax" : "7",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "noise_eigvals_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "sum_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_10_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "343", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_10_1_fu_394.fadd_32ns_32ns_32_2_full_dsp_1_U489", "Parent" : "342"},
	{"ID" : "344", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_10_1_fu_394.flow_control_loop_pipe_sequential_init_U", "Parent" : "342"},
	{"ID" : "345", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_10_16_fu_400", "Parent" : "270", "Child" : ["346"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_10_16",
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
			{"Name" : "noise_eigvals_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "sum_2_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_10_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "346", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_10_16_fu_400.flow_control_loop_pipe_sequential_init_U", "Parent" : "345"},
	{"ID" : "347", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_10_18_fu_406", "Parent" : "270", "Child" : ["348"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_10_18",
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
			{"Name" : "noise_eigvals_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "sum_4_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_10_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "348", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_10_18_fu_406.flow_control_loop_pipe_sequential_init_U", "Parent" : "347"},
	{"ID" : "349", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_19_1_fu_412", "Parent" : "270", "Child" : ["350"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_19_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "7", "EstimateLatencyMax" : "7",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "noise_eigvals_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "product_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_19_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "350", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_19_1_fu_412.flow_control_loop_pipe_sequential_init_U", "Parent" : "349"},
	{"ID" : "351", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_19_17_fu_418", "Parent" : "270", "Child" : ["352"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_19_17",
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
			{"Name" : "noise_eigvals_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "product_2_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_19_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "352", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_19_17_fu_418.flow_control_loop_pipe_sequential_init_U", "Parent" : "351"},
	{"ID" : "353", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_19_19_fu_424", "Parent" : "270", "Child" : ["354"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_19_19",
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
			{"Name" : "noise_eigvals_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "product_5_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_19_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "354", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_19_19_fu_424.flow_control_loop_pipe_sequential_init_U", "Parent" : "353"},
	{"ID" : "355", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_28_1_fu_430", "Parent" : "270", "Child" : ["356", "357"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_28_1",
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
			{"Name" : "mdl_costs", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "min_idx_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_28_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "356", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_28_1_fu_430.fcmp_32ns_32ns_1_1_no_dsp_1_U542", "Parent" : "355"},
	{"ID" : "357", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_28_1_fu_430.flow_control_loop_pipe_sequential_init_U", "Parent" : "355"},
	{"ID" : "358", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fadd_32ns_32ns_32_2_full_dsp_1_U545", "Parent" : "270"},
	{"ID" : "359", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fadd_32ns_32ns_32_2_full_dsp_1_U546", "Parent" : "270"},
	{"ID" : "360", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fmul_32ns_32ns_32_2_max_dsp_1_U547", "Parent" : "270"},
	{"ID" : "361", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fmul_32ns_32ns_32_2_max_dsp_1_U548", "Parent" : "270"},
	{"ID" : "362", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fmul_32ns_32ns_32_2_max_dsp_1_U549", "Parent" : "270"},
	{"ID" : "363", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U550", "Parent" : "270"},
	{"ID" : "364", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U551", "Parent" : "270"},
	{"ID" : "365", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U552", "Parent" : "270"},
	{"ID" : "366", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fptrunc_64ns_32_1_no_dsp_1_U553", "Parent" : "270"},
	{"ID" : "367", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.fpext_32ns_64_1_no_dsp_1_U554", "Parent" : "270"},
	{"ID" : "368", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.flog_32ns_32ns_32_3_full_dsp_1_U555", "Parent" : "270"},
	{"ID" : "369", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.flog_32ns_32ns_32_3_full_dsp_1_U556", "Parent" : "270"},
	{"ID" : "370", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.flog_32ns_32ns_32_3_full_dsp_1_U557", "Parent" : "270"},
	{"ID" : "371", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.mdl_4_U0.dadd_64ns_64ns_64_2_full_dsp_1_U558", "Parent" : "270"},
	{"ID" : "372", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0", "Parent" : "3", "Child" : ["373", "374", "375", "376", "377", "378", "379", "381", "383"],
		"CDFG" : "partition_least_squares_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "46", "EstimateLatencyMax" : "46",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["270"], "DependentChan" : "742", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["65"], "DependentChan" : "740", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "379", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60", "Port" : "matrixCovarianceEigvecsStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["385"], "DependentChan" : "743", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "383", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Port" : "matrixTempLeastSquaresAStrm", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["388","517"], "DependentChan" : "744", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "383", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Port" : "matrixLeastSquaresBStrm", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}]},
	{"ID" : "373", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.matrixEigvecs_re_U", "Parent" : "372"},
	{"ID" : "374", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.matrixEigvecs_im_U", "Parent" : "372"},
	{"ID" : "375", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.matrixA_re_U", "Parent" : "372"},
	{"ID" : "376", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.matrixA_im_U", "Parent" : "372"},
	{"ID" : "377", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.matrixB_re_U", "Parent" : "372"},
	{"ID" : "378", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.matrixB_im_U", "Parent" : "372"},
	{"ID" : "379", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60", "Parent" : "372", "Child" : ["380"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2",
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
			{"Name" : "matrixEigvecs_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixEigvecs_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceEigvecsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_34_1_VITIS_LOOP_35_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "380", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60.flow_control_loop_pipe_sequential_init_U", "Parent" : "379"},
	{"ID" : "381", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68", "Parent" : "372", "Child" : ["382"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixEigvecs_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixEigvecs_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixA_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixA_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixB_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixB_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_41_3_VITIS_LOOP_42_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "382", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68.flow_control_loop_pipe_sequential_init_U", "Parent" : "381"},
	{"ID" : "383", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Parent" : "372", "Child" : ["384"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixA_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixA_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixB_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixB_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTempLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresBStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_61_5_VITIS_LOOP_62_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "384", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.flow_control_loop_pipe_sequential_init_U", "Parent" : "383"},
	{"ID" : "385", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.diagonal_loading_3_U0", "Parent" : "3", "Child" : ["386", "387"],
		"CDFG" : "diagonal_loading_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "372",
		"StartFifo" : "start_for_diagonal_loading_3_U0_U",
		"Port" : [
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["372"], "DependentChan" : "743", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixTempLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["388","389","390"], "DependentChan" : "745", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_10_1_VITIS_LOOP_11_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "386", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.diagonal_loading_3_U0.fadd_32ns_32ns_32_2_full_dsp_1_U589", "Parent" : "385"},
	{"ID" : "387", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.diagonal_loading_3_U0.flow_control_loop_pipe_U", "Parent" : "385"},
	{"ID" : "388", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0", "Parent" : "3", "Child" : ["389", "517", "562", "563"],
		"CDFG" : "least_squares_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "154", "EstimateLatencyMax" : "230",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "372",
		"StartFifo" : "start_for_least_squares_3_U0_U",
		"InputProcess" : [
			{"ID" : "389", "Name" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0"}],
		"OutputProcess" : [
			{"ID" : "517", "Name" : "matrixMultiply_4_U0"}],
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["385"], "DependentChan" : "745", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "matrixLeastSquaresAStrm"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["372"], "DependentChan" : "744", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "517", "SubInstance" : "matrixMultiply_4_U0", "Port" : "matrixLeastSquaresBStrm"}]},
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["564"], "DependentChan" : "746", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "517", "SubInstance" : "matrixMultiply_4_U0", "Port" : "matrixPsiStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "389", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Parent" : "388", "Child" : ["390", "458", "487", "512", "513", "514", "515", "516"],
		"CDFG" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "154", "EstimateLatencyMax" : "230",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "390", "Name" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0"}],
		"OutputProcess" : [
			{"ID" : "487", "Name" : "matrixMultiply_2_U0"}],
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["385"], "DependentChan" : "745", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "390", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "matrixLeastSquaresAStrm"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["517"], "DependentChan" : "562", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "487", "SubInstance" : "matrixMultiply_2_U0", "Port" : "matrixInverseAStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "390", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "390", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "390", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "390", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "390", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Parent" : "389", "Child" : ["391"],
		"CDFG" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "154", "EstimateLatencyMax" : "230",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["385"], "DependentChan" : "745", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "391", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixLeastSquaresAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["487"], "DependentChan" : "512", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "391", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["458"], "DependentChan" : "513", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "391", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "391", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "391", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "391", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "391", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "391", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Parent" : "390", "Child" : ["392", "393", "394", "395", "396", "397", "399", "432", "441", "443", "444", "445", "446", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "153", "EstimateLatencyMax" : "229",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "397", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236", "Port" : "matrixLeastSquaresAStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "441", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "441", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "399", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "399", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "399", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "392", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_U", "Parent" : "391"},
	{"ID" : "393", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "391"},
	{"ID" : "394", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "391"},
	{"ID" : "395", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "391"},
	{"ID" : "396", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "391"},
	{"ID" : "397", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236", "Parent" : "391", "Child" : ["398"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i",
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
			{"Name" : "empty_37", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "col_copy_q_i", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "398", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.flow_control_loop_pipe_sequential_init_U", "Parent" : "397"},
	{"ID" : "399", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Parent" : "391", "Child" : ["400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429", "430", "431"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations",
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
			{"Name" : "sext_ln785", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONFIG_BATCH_CNTS_load", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "400", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_U", "Parent" : "399"},
	{"ID" : "401", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_U", "Parent" : "399"},
	{"ID" : "402", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_U", "Parent" : "399"},
	{"ID" : "403", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U607", "Parent" : "399"},
	{"ID" : "404", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U608", "Parent" : "399"},
	{"ID" : "405", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U609", "Parent" : "399"},
	{"ID" : "406", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U610", "Parent" : "399"},
	{"ID" : "407", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U611", "Parent" : "399"},
	{"ID" : "408", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U612", "Parent" : "399"},
	{"ID" : "409", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U613", "Parent" : "399"},
	{"ID" : "410", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U614", "Parent" : "399"},
	{"ID" : "411", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U615", "Parent" : "399"},
	{"ID" : "412", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U616", "Parent" : "399"},
	{"ID" : "413", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U617", "Parent" : "399"},
	{"ID" : "414", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U618", "Parent" : "399"},
	{"ID" : "415", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U619", "Parent" : "399"},
	{"ID" : "416", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U620", "Parent" : "399"},
	{"ID" : "417", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U621", "Parent" : "399"},
	{"ID" : "418", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U622", "Parent" : "399"},
	{"ID" : "419", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U623", "Parent" : "399"},
	{"ID" : "420", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fsqrt_32ns_32ns_32_4_no_dsp_1_U624", "Parent" : "399"},
	{"ID" : "421", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.sparsemux_7_2_32_1_1_U625", "Parent" : "399"},
	{"ID" : "422", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.flow_control_loop_pipe_sequential_init_U", "Parent" : "399"},
	{"ID" : "423", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.frp_pipeline_valid_U", "Parent" : "399"},
	{"ID" : "424", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_0_U", "Parent" : "399"},
	{"ID" : "425", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_1_U", "Parent" : "399"},
	{"ID" : "426", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_2_U", "Parent" : "399"},
	{"ID" : "427", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_3_U", "Parent" : "399"},
	{"ID" : "428", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_4_U", "Parent" : "399"},
	{"ID" : "429", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_1_U", "Parent" : "399"},
	{"ID" : "430", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_2_U", "Parent" : "399"},
	{"ID" : "431", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_U", "Parent" : "399"},
	{"ID" : "432", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273", "Parent" : "391", "Child" : ["433", "434", "435", "436", "437", "438", "439", "440"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "17", "EstimateLatencyMax" : "17",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mul_ln842", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "mul_ln842_1", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "433", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fadd_32ns_32ns_32_2_full_dsp_1_U646", "Parent" : "432"},
	{"ID" : "434", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.faddfsub_32ns_32ns_32_2_full_dsp_1_U647", "Parent" : "432"},
	{"ID" : "435", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fadd_32ns_32ns_32_2_full_dsp_1_U648", "Parent" : "432"},
	{"ID" : "436", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U653", "Parent" : "432"},
	{"ID" : "437", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U654", "Parent" : "432"},
	{"ID" : "438", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U655", "Parent" : "432"},
	{"ID" : "439", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U656", "Parent" : "432"},
	{"ID" : "440", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "432"},
	{"ID" : "441", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Parent" : "391", "Child" : ["442"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop",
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
			{"Name" : "mul_ln856", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "442", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295.flow_control_loop_pipe_sequential_init_U", "Parent" : "441"},
	{"ID" : "443", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U681", "Parent" : "391"},
	{"ID" : "444", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U682", "Parent" : "391"},
	{"ID" : "445", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U683", "Parent" : "391"},
	{"ID" : "446", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U684", "Parent" : "391"},
	{"ID" : "447", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U685", "Parent" : "391"},
	{"ID" : "448", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U686", "Parent" : "391"},
	{"ID" : "449", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U687", "Parent" : "391"},
	{"ID" : "450", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "391"},
	{"ID" : "451", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "391"},
	{"ID" : "452", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "391"},
	{"ID" : "453", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "391"},
	{"ID" : "454", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "391"},
	{"ID" : "455", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "391"},
	{"ID" : "456", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "391"},
	{"ID" : "457", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "391"},
	{"ID" : "458", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0", "Parent" : "389", "Child" : ["459", "460", "461", "462", "463", "465", "485"],
		"CDFG" : "backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "65", "EstimateLatencyMax" : "146",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "390",
		"StartFifo" : "start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["390"], "DependentChan" : "513", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "463", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["487"], "DependentChan" : "514", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "485", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Port" : "matrixInverseRStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "459", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.A_re_U", "Parent" : "458"},
	{"ID" : "460", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.A_im_U", "Parent" : "458"},
	{"ID" : "461", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.B_re_U", "Parent" : "458"},
	{"ID" : "462", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.B_im_U", "Parent" : "458"},
	{"ID" : "463", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Parent" : "458", "Child" : ["464"],
		"CDFG" : "backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "464", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40.flow_control_loop_pipe_sequential_init_U", "Parent" : "463"},
	{"ID" : "465", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50", "Parent" : "458", "Child" : ["466", "467", "468", "471"],
		"CDFG" : "backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "38", "EstimateLatencyMax" : "119",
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
					{"ID" : "468", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110", "Port" : "A_re", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "471", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Port" : "B_re", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "471", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Port" : "B_im", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}],
		"Loop" : [
			{"Name" : "a_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state3"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "a_col_b_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state5"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "466", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_re_U", "Parent" : "465"},
	{"ID" : "467", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_im_U", "Parent" : "465"},
	{"ID" : "468", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110", "Parent" : "465", "Child" : ["469", "470"],
		"CDFG" : "backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di",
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
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "diag_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "diag_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "diag_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "469", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110.fdiv_32ns_32ns_32_5_no_dsp_1_U707", "Parent" : "468"},
	{"ID" : "470", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110.flow_control_loop_pipe_sequential_init_U", "Parent" : "468"},
	{"ID" : "471", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Parent" : "465", "Child" : ["472", "473", "474", "475", "476", "477", "478", "479", "480", "481", "482", "483", "484"],
		"CDFG" : "backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "8", "EstimateLatencyMax" : "8",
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
	{"ID" : "472", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.column_multiplier_im_U", "Parent" : "471"},
	{"ID" : "473", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.column_multiplier_re_U", "Parent" : "471"},
	{"ID" : "474", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.row_sum_im_U", "Parent" : "471"},
	{"ID" : "475", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.row_sum_re_U", "Parent" : "471"},
	{"ID" : "476", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fsub_32ns_32ns_32_2_full_dsp_1_U711", "Parent" : "471"},
	{"ID" : "477", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_2_full_dsp_1_U712", "Parent" : "471"},
	{"ID" : "478", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_2_full_dsp_1_U713", "Parent" : "471"},
	{"ID" : "479", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_2_full_dsp_1_U714", "Parent" : "471"},
	{"ID" : "480", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_2_max_dsp_1_U715", "Parent" : "471"},
	{"ID" : "481", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_2_max_dsp_1_U716", "Parent" : "471"},
	{"ID" : "482", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_2_max_dsp_1_U717", "Parent" : "471"},
	{"ID" : "483", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_2_max_dsp_1_U718", "Parent" : "471"},
	{"ID" : "484", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "471"},
	{"ID" : "485", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Parent" : "458", "Child" : ["486"],
		"CDFG" : "backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "486", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58.flow_control_loop_pipe_sequential_init_U", "Parent" : "485"},
	{"ID" : "487", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0", "Parent" : "389", "Child" : ["488", "489", "490", "491", "492", "493", "494", "496", "498", "510"],
		"CDFG" : "matrixMultiply_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "74", "EstimateLatencyMax" : "74",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "390",
		"StartFifo" : "start_for_matrixMultiply_2_U0_U",
		"Port" : [
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["458"], "DependentChan" : "514", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "494", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Port" : "matrixInverseRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["390"], "DependentChan" : "512", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "496", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["517"], "DependentChan" : "562", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "510", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Port" : "matrixInverseAStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "488", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.A_re_U", "Parent" : "487"},
	{"ID" : "489", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.A_im_U", "Parent" : "487"},
	{"ID" : "490", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.B_re_U", "Parent" : "487"},
	{"ID" : "491", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.B_im_U", "Parent" : "487"},
	{"ID" : "492", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.C_re_U", "Parent" : "487"},
	{"ID" : "493", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.C_im_U", "Parent" : "487"},
	{"ID" : "494", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Parent" : "487", "Child" : ["495"],
		"CDFG" : "matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "495", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52.flow_control_loop_pipe_sequential_init_U", "Parent" : "494"},
	{"ID" : "496", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Parent" : "487", "Child" : ["497"],
		"CDFG" : "matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "497", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "496"},
	{"ID" : "498", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70", "Parent" : "487", "Child" : ["499", "500", "501", "502", "503", "504", "505", "506", "507", "508", "509"],
		"CDFG" : "matrixMultiplyAlt2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "33", "EstimateLatencyMax" : "33",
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
	{"ID" : "499", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_re_U", "Parent" : "498"},
	{"ID" : "500", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_im_U", "Parent" : "498"},
	{"ID" : "501", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fsub_32ns_32ns_32_2_full_dsp_1_U751", "Parent" : "498"},
	{"ID" : "502", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U752", "Parent" : "498"},
	{"ID" : "503", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U753", "Parent" : "498"},
	{"ID" : "504", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U754", "Parent" : "498"},
	{"ID" : "505", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U755", "Parent" : "498"},
	{"ID" : "506", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U756", "Parent" : "498"},
	{"ID" : "507", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U757", "Parent" : "498"},
	{"ID" : "508", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U758", "Parent" : "498"},
	{"ID" : "509", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.flow_control_loop_pipe_sequential_init_U", "Parent" : "498"},
	{"ID" : "510", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Parent" : "487", "Child" : ["511"],
		"CDFG" : "matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "511", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.flow_control_loop_pipe_sequential_init_U", "Parent" : "510"},
	{"ID" : "512", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U", "Parent" : "389"},
	{"ID" : "513", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U", "Parent" : "389"},
	{"ID" : "514", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U", "Parent" : "389"},
	{"ID" : "515", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U", "Parent" : "389"},
	{"ID" : "516", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U", "Parent" : "389"},
	{"ID" : "517", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0", "Parent" : "388", "Child" : ["518", "519", "520", "521", "522", "523", "524", "525", "526", "527", "528", "529", "530", "531", "532", "534", "536", "560"],
		"CDFG" : "matrixMultiply_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "56", "EstimateLatencyMax" : "56",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "389",
		"StartFifo" : "start_for_matrixMultiply_4_U0_U",
		"Port" : [
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["389","487"], "DependentChan" : "562", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "532", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Port" : "matrixInverseAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["372"], "DependentChan" : "744", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "534", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Port" : "matrixLeastSquaresBStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["564"], "DependentChan" : "746", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "560", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Port" : "matrixPsiStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "518", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.A_re_U", "Parent" : "517"},
	{"ID" : "519", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.A_re_1_U", "Parent" : "517"},
	{"ID" : "520", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.A_re_2_U", "Parent" : "517"},
	{"ID" : "521", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.A_im_U", "Parent" : "517"},
	{"ID" : "522", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.A_im_1_U", "Parent" : "517"},
	{"ID" : "523", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.A_im_2_U", "Parent" : "517"},
	{"ID" : "524", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.B_re_U", "Parent" : "517"},
	{"ID" : "525", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.B_re_1_U", "Parent" : "517"},
	{"ID" : "526", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.B_re_2_U", "Parent" : "517"},
	{"ID" : "527", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.B_im_U", "Parent" : "517"},
	{"ID" : "528", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.B_im_1_U", "Parent" : "517"},
	{"ID" : "529", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.B_im_2_U", "Parent" : "517"},
	{"ID" : "530", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.C_re_U", "Parent" : "517"},
	{"ID" : "531", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.C_im_U", "Parent" : "517"},
	{"ID" : "532", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Parent" : "517", "Child" : ["533"],
		"CDFG" : "matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixInverseAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "533", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.flow_control_loop_pipe_sequential_init_U", "Parent" : "532"},
	{"ID" : "534", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Parent" : "517", "Child" : ["535"],
		"CDFG" : "matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresBStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "535", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.flow_control_loop_pipe_sequential_init_U", "Parent" : "534"},
	{"ID" : "536", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114", "Parent" : "517", "Child" : ["537", "538", "539", "540", "541", "542", "543", "544", "545", "546", "547", "548", "549", "550", "551", "552", "553", "554", "555", "556", "557", "558", "559"],
		"CDFG" : "matrixMultiplyAddTree_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "15", "EstimateLatencyMax" : "15",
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
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "537", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U794", "Parent" : "536"},
	{"ID" : "538", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U795", "Parent" : "536"},
	{"ID" : "539", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U796", "Parent" : "536"},
	{"ID" : "540", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U797", "Parent" : "536"},
	{"ID" : "541", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U798", "Parent" : "536"},
	{"ID" : "542", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U799", "Parent" : "536"},
	{"ID" : "543", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U800", "Parent" : "536"},
	{"ID" : "544", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U801", "Parent" : "536"},
	{"ID" : "545", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U802", "Parent" : "536"},
	{"ID" : "546", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U803", "Parent" : "536"},
	{"ID" : "547", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U804", "Parent" : "536"},
	{"ID" : "548", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U805", "Parent" : "536"},
	{"ID" : "549", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U806", "Parent" : "536"},
	{"ID" : "550", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U807", "Parent" : "536"},
	{"ID" : "551", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U808", "Parent" : "536"},
	{"ID" : "552", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U809", "Parent" : "536"},
	{"ID" : "553", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U810", "Parent" : "536"},
	{"ID" : "554", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U811", "Parent" : "536"},
	{"ID" : "555", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U812", "Parent" : "536"},
	{"ID" : "556", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U813", "Parent" : "536"},
	{"ID" : "557", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U814", "Parent" : "536"},
	{"ID" : "558", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U815", "Parent" : "536"},
	{"ID" : "559", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.flow_control_loop_pipe_sequential_init_U", "Parent" : "536"},
	{"ID" : "560", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Parent" : "517", "Child" : ["561"],
		"CDFG" : "matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixPsiStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "561", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "560"},
	{"ID" : "562", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.matrixInverseAStrm_U", "Parent" : "388"},
	{"ID" : "563", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U", "Parent" : "388"},
	{"ID" : "564", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0", "Parent" : "3", "Child" : ["565", "567", "684", "686", "688", "689"],
		"CDFG" : "qr_iteration_3_100_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "16926", "EstimateLatencyMax" : "24526",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "388",
		"StartFifo" : "start_for_qr_iteration_3_100_U0_U",
		"Port" : [
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["388","517"], "DependentChan" : "746", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "565", "SubInstance" : "grp_qr_iteration_3_100_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72", "Port" : "matrixPsiStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["690"], "DependentChan" : "747", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "684", "SubInstance" : "grp_qr_iteration_3_100_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93", "Port" : "matrixTempPhiStrm", "Inst_start_state" : "4", "Inst_end_state" : "8"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qr_single_iteration_3_s_fu_79", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qr_single_iteration_3_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qr_single_iteration_3_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qr_single_iteration_3_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "8", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "565", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_iteration_3_100_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72", "Parent" : "564", "Child" : ["566"],
		"CDFG" : "qr_iteration_3_100_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixPsiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_77_1_VITIS_LOOP_78_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "566", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_iteration_3_100_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72.flow_control_loop_pipe_sequential_init_U", "Parent" : "565"},
	{"ID" : "567", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79", "Parent" : "564", "Child" : ["568", "636", "681", "682", "683"],
		"CDFG" : "qr_single_iteration_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "154", "EstimateLatencyMax" : "230",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "568", "Name" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0"}],
		"OutputProcess" : [
			{"ID" : "636", "Name" : "matrixMultiply_3_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "568", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "636", "SubInstance" : "matrixMultiply_3_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "568", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "568", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "568", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "568", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]}]},
	{"ID" : "568", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Parent" : "567", "Child" : ["569"],
		"CDFG" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "154", "EstimateLatencyMax" : "230",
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
					{"ID" : "569", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["636"], "DependentChan" : "681", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "569", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["636"], "DependentChan" : "682", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "569", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "569", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "569", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "569", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "569", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "569", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "568", "Child" : ["570", "571", "572", "573", "574", "575", "577", "610", "619", "621", "622", "623", "624", "625", "626", "627", "628", "629", "630", "631", "632", "633", "634", "635"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "153", "EstimateLatencyMax" : "229",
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
					{"ID" : "575", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "619", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "619", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "577", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "577", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "577", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "570", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_2_U", "Parent" : "569"},
	{"ID" : "571", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "569"},
	{"ID" : "572", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "569"},
	{"ID" : "573", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "569"},
	{"ID" : "574", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "569"},
	{"ID" : "575", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Parent" : "569", "Child" : ["576"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1",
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
			{"Name" : "empty_39", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "576", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236.flow_control_loop_pipe_sequential_init_U", "Parent" : "575"},
	{"ID" : "577", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Parent" : "569", "Child" : ["578", "579", "580", "581", "582", "583", "584", "585", "586", "587", "588", "589", "590", "591", "592", "593", "594", "595", "596", "597", "598", "599", "600", "601", "602", "603", "604", "605", "606", "607", "608", "609"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3",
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
			{"Name" : "sext_ln785", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONFIG_BATCH_CNTS_2_load", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "578", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2_U", "Parent" : "577"},
	{"ID" : "579", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2_U", "Parent" : "577"},
	{"ID" : "580", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2_U", "Parent" : "577"},
	{"ID" : "581", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U859", "Parent" : "577"},
	{"ID" : "582", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U860", "Parent" : "577"},
	{"ID" : "583", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U861", "Parent" : "577"},
	{"ID" : "584", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U862", "Parent" : "577"},
	{"ID" : "585", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U863", "Parent" : "577"},
	{"ID" : "586", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U864", "Parent" : "577"},
	{"ID" : "587", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U865", "Parent" : "577"},
	{"ID" : "588", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U866", "Parent" : "577"},
	{"ID" : "589", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U867", "Parent" : "577"},
	{"ID" : "590", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U868", "Parent" : "577"},
	{"ID" : "591", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U869", "Parent" : "577"},
	{"ID" : "592", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U870", "Parent" : "577"},
	{"ID" : "593", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U871", "Parent" : "577"},
	{"ID" : "594", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U872", "Parent" : "577"},
	{"ID" : "595", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U873", "Parent" : "577"},
	{"ID" : "596", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U874", "Parent" : "577"},
	{"ID" : "597", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U875", "Parent" : "577"},
	{"ID" : "598", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fsqrt_32ns_32ns_32_4_no_dsp_1_U876", "Parent" : "577"},
	{"ID" : "599", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.sparsemux_7_2_32_1_1_U877", "Parent" : "577"},
	{"ID" : "600", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.flow_control_loop_pipe_sequential_init_U", "Parent" : "577"},
	{"ID" : "601", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.frp_pipeline_valid_U", "Parent" : "577"},
	{"ID" : "602", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_0_U", "Parent" : "577"},
	{"ID" : "603", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_1_U", "Parent" : "577"},
	{"ID" : "604", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_2_U", "Parent" : "577"},
	{"ID" : "605", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_3_U", "Parent" : "577"},
	{"ID" : "606", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_4_U", "Parent" : "577"},
	{"ID" : "607", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_1_U", "Parent" : "577"},
	{"ID" : "608", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_2_U", "Parent" : "577"},
	{"ID" : "609", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_U", "Parent" : "577"},
	{"ID" : "610", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273", "Parent" : "569", "Child" : ["611", "612", "613", "614", "615", "616", "617", "618"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "17", "EstimateLatencyMax" : "17",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mul_ln842", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "mul_ln842_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "G_delay_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_16", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_16", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_17", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_17", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_18", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_18", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "rot_col", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_r", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage3", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage3_subdone", "QuitState" : "ap_ST_fsm_pp0_stage3", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage3_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "611", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_2_full_dsp_1_U895", "Parent" : "610"},
	{"ID" : "612", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.faddfsub_32ns_32ns_32_2_full_dsp_1_U896", "Parent" : "610"},
	{"ID" : "613", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_2_full_dsp_1_U897", "Parent" : "610"},
	{"ID" : "614", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U902", "Parent" : "610"},
	{"ID" : "615", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U903", "Parent" : "610"},
	{"ID" : "616", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U904", "Parent" : "610"},
	{"ID" : "617", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U905", "Parent" : "610"},
	{"ID" : "618", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "610"},
	{"ID" : "619", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Parent" : "569", "Child" : ["620"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2",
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
			{"Name" : "zext_ln849", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mul_ln862", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "620", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.flow_control_loop_pipe_sequential_init_U", "Parent" : "619"},
	{"ID" : "621", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U931", "Parent" : "569"},
	{"ID" : "622", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U932", "Parent" : "569"},
	{"ID" : "623", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U933", "Parent" : "569"},
	{"ID" : "624", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U934", "Parent" : "569"},
	{"ID" : "625", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U935", "Parent" : "569"},
	{"ID" : "626", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U936", "Parent" : "569"},
	{"ID" : "627", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U937", "Parent" : "569"},
	{"ID" : "628", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "569"},
	{"ID" : "629", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "569"},
	{"ID" : "630", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "569"},
	{"ID" : "631", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "569"},
	{"ID" : "632", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "569"},
	{"ID" : "633", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "569"},
	{"ID" : "634", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "569"},
	{"ID" : "635", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "569"},
	{"ID" : "636", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0", "Parent" : "567", "Child" : ["637", "638", "639", "640", "641", "642", "643", "644", "645", "646", "647", "648", "649", "650", "651", "653", "655", "679"],
		"CDFG" : "matrixMultiply_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "56", "EstimateLatencyMax" : "56",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "568",
		"StartFifo" : "start_for_matrixMultiply_3_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["568"], "DependentChan" : "682", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "651", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["568"], "DependentChan" : "681", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "653", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "679", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "637", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_re_U", "Parent" : "636"},
	{"ID" : "638", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_re_1_U", "Parent" : "636"},
	{"ID" : "639", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_re_2_U", "Parent" : "636"},
	{"ID" : "640", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_im_U", "Parent" : "636"},
	{"ID" : "641", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_im_1_U", "Parent" : "636"},
	{"ID" : "642", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_im_2_U", "Parent" : "636"},
	{"ID" : "643", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_re_U", "Parent" : "636"},
	{"ID" : "644", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_re_1_U", "Parent" : "636"},
	{"ID" : "645", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_re_2_U", "Parent" : "636"},
	{"ID" : "646", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_im_U", "Parent" : "636"},
	{"ID" : "647", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_im_1_U", "Parent" : "636"},
	{"ID" : "648", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_im_2_U", "Parent" : "636"},
	{"ID" : "649", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.C_re_U", "Parent" : "636"},
	{"ID" : "650", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.C_im_U", "Parent" : "636"},
	{"ID" : "651", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Parent" : "636", "Child" : ["652"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "652", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.flow_control_loop_pipe_sequential_init_U", "Parent" : "651"},
	{"ID" : "653", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Parent" : "636", "Child" : ["654"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "654", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.flow_control_loop_pipe_sequential_init_U", "Parent" : "653"},
	{"ID" : "655", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114", "Parent" : "636", "Child" : ["656", "657", "658", "659", "660", "661", "662", "663", "664", "665", "666", "667", "668", "669", "670", "671", "672", "673", "674", "675", "676", "677", "678"],
		"CDFG" : "matrixMultiplyAddTree_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "15", "EstimateLatencyMax" : "15",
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
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "656", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U967", "Parent" : "655"},
	{"ID" : "657", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U968", "Parent" : "655"},
	{"ID" : "658", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U969", "Parent" : "655"},
	{"ID" : "659", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U970", "Parent" : "655"},
	{"ID" : "660", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U971", "Parent" : "655"},
	{"ID" : "661", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U972", "Parent" : "655"},
	{"ID" : "662", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U973", "Parent" : "655"},
	{"ID" : "663", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U974", "Parent" : "655"},
	{"ID" : "664", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U975", "Parent" : "655"},
	{"ID" : "665", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U976", "Parent" : "655"},
	{"ID" : "666", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U977", "Parent" : "655"},
	{"ID" : "667", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U978", "Parent" : "655"},
	{"ID" : "668", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U979", "Parent" : "655"},
	{"ID" : "669", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U980", "Parent" : "655"},
	{"ID" : "670", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U981", "Parent" : "655"},
	{"ID" : "671", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U982", "Parent" : "655"},
	{"ID" : "672", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U983", "Parent" : "655"},
	{"ID" : "673", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U984", "Parent" : "655"},
	{"ID" : "674", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U985", "Parent" : "655"},
	{"ID" : "675", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U986", "Parent" : "655"},
	{"ID" : "676", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U987", "Parent" : "655"},
	{"ID" : "677", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U988", "Parent" : "655"},
	{"ID" : "678", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.flow_control_loop_pipe_sequential_init_U", "Parent" : "655"},
	{"ID" : "679", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Parent" : "636", "Child" : ["680"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "680", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "679"},
	{"ID" : "681", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixQStrm_U", "Parent" : "567"},
	{"ID" : "682", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.matrixRStrm_U", "Parent" : "567"},
	{"ID" : "683", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_single_iteration_3_s_fu_79.start_for_matrixMultiply_3_U0_U", "Parent" : "567"},
	{"ID" : "684", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_iteration_3_100_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93", "Parent" : "564", "Child" : ["685"],
		"CDFG" : "qr_iteration_3_100_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTempPhiStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_95_5_VITIS_LOOP_96_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "685", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_iteration_3_100_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93.flow_control_loop_pipe_sequential_init_U", "Parent" : "684"},
	{"ID" : "686", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_iteration_3_100_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_100", "Parent" : "564", "Child" : ["687"],
		"CDFG" : "qr_iteration_3_100_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
			{"Name" : "VITIS_LOOP_87_3_VITIS_LOOP_88_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "687", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.grp_qr_iteration_3_100_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "686"},
	{"ID" : "688", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.matrixTinStrm_fifo_U", "Parent" : "564"},
	{"ID" : "689", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.qr_iteration_3_100_U0.matrixToutStrm_fifo_U", "Parent" : "564"},
	{"ID" : "690", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.clip_to_zero_3_U0", "Parent" : "3", "Child" : ["691", "692", "693"],
		"CDFG" : "clip_to_zero_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4", "EstimateLatencyMax" : "4",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "564",
		"StartFifo" : "start_for_clip_to_zero_3_U0_U",
		"Port" : [
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["564"], "DependentChan" : "747", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixTempPhiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["694"], "DependentChan" : "748", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixPhiStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_72_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "691", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.clip_to_zero_3_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U1023", "Parent" : "690"},
	{"ID" : "692", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.clip_to_zero_3_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U1024", "Parent" : "690"},
	{"ID" : "693", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.clip_to_zero_3_U0.flow_control_loop_pipe_U", "Parent" : "690"},
	{"ID" : "694", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0", "Parent" : "3", "Child" : ["695", "696", "697", "698", "700", "708", "716", "722", "728", "730", "731", "732", "733"],
		"CDFG" : "retrieve_doas_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "34", "EstimateLatencyMax" : "250",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "4",
		"StartFifo" : "start_for_retrieve_doas_3_U0_U",
		"Port" : [
			{"Name" : "args_Delta", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "735", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_Delta_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "args_frequency", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "736", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_frequency_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "args_c", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "737", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["690"], "DependentChan" : "748", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "698", "SubInstance" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185", "Port" : "matrixPhiStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "728", "SubInstance" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229", "Port" : "vectorDoAsStrm", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "700", "SubInstance" : "grp_atan2_cordic_float_s_fu_193", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "6", "Inst_end_state" : "7"},
					{"ID" : "708", "SubInstance" : "grp_atan2_cordic_float_s_fu_203", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "722", "SubInstance" : "grp_generic_asin_float_s_fu_222", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "12", "Inst_end_state" : "13"},
					{"ID" : "716", "SubInstance" : "grp_generic_asin_float_s_fu_215", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "13", "Inst_end_state" : "14"}]}]},
	{"ID" : "695", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.Phasors_re_U", "Parent" : "694"},
	{"ID" : "696", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.Phasors_im_U", "Parent" : "694"},
	{"ID" : "697", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.DoAs_U", "Parent" : "694"},
	{"ID" : "698", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185", "Parent" : "694", "Child" : ["699"],
		"CDFG" : "retrieve_doas_3_Pipeline_VITIS_LOOP_18_1",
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
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixPhiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "Phasors_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "Phasors_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_18_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "699", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185.flow_control_loop_pipe_sequential_init_U", "Parent" : "698"},
	{"ID" : "700", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193", "Parent" : "694", "Child" : ["701", "706", "707"],
		"CDFG" : "atan2_cordic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "54",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "701", "SubInstance" : "grp_atan2_generic_float_s_fu_158", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}]},
	{"ID" : "701", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158", "Parent" : "700", "Child" : ["702", "705"],
		"CDFG" : "atan2_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "48",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "702", "SubInstance" : "grp_atan2_generic_float_Pipeline_1_fu_120", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "702", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120", "Parent" : "701", "Child" : ["703", "704"],
		"CDFG" : "atan2_generic_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "44", "EstimateLatencyMax" : "44",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln681", "Type" : "None", "Direction" : "I"},
			{"Name" : "z_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "703", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.cordic_ctab_table_128_U", "Parent" : "702"},
	{"ID" : "704", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "702"},
	{"ID" : "705", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158.fdiv_32ns_32ns_32_5_no_dsp_1_U1034", "Parent" : "701"},
	{"ID" : "706", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.fsub_32ns_32ns_32_2_full_dsp_1_U1037", "Parent" : "700"},
	{"ID" : "707", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.fcmp_32ns_32ns_1_1_no_dsp_1_U1038", "Parent" : "700"},
	{"ID" : "708", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203", "Parent" : "694", "Child" : ["709", "714", "715"],
		"CDFG" : "atan2_cordic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "54",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "709", "SubInstance" : "grp_atan2_generic_float_s_fu_158", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}]},
	{"ID" : "709", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158", "Parent" : "708", "Child" : ["710", "713"],
		"CDFG" : "atan2_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "48",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "710", "SubInstance" : "grp_atan2_generic_float_Pipeline_1_fu_120", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "710", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120", "Parent" : "709", "Child" : ["711", "712"],
		"CDFG" : "atan2_generic_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "44", "EstimateLatencyMax" : "44",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln681", "Type" : "None", "Direction" : "I"},
			{"Name" : "z_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "711", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.cordic_ctab_table_128_U", "Parent" : "710"},
	{"ID" : "712", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "710"},
	{"ID" : "713", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158.fdiv_32ns_32ns_32_5_no_dsp_1_U1034", "Parent" : "709"},
	{"ID" : "714", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.fsub_32ns_32ns_32_2_full_dsp_1_U1037", "Parent" : "708"},
	{"ID" : "715", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.fcmp_32ns_32ns_1_1_no_dsp_1_U1038", "Parent" : "708"},
	{"ID" : "716", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215", "Parent" : "694", "Child" : ["717", "720", "721"],
		"CDFG" : "generic_asin_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "58",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "in_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "717", "SubInstance" : "grp_generic_asin_float_Pipeline_1_fu_169", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "717", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.grp_generic_asin_float_Pipeline_1_fu_169", "Parent" : "716", "Child" : ["718", "719"],
		"CDFG" : "generic_asin_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "55", "EstimateLatencyMax" : "55",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "t_ph", "Type" : "None", "Direction" : "I"},
			{"Name" : "tz_0_0_0_08_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "718", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.grp_generic_asin_float_Pipeline_1_fu_169.cordic_apfixed_circ_table_arctan_128_U", "Parent" : "717"},
	{"ID" : "719", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.grp_generic_asin_float_Pipeline_1_fu_169.flow_control_loop_pipe_sequential_init_U", "Parent" : "717"},
	{"ID" : "720", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.fpext_32ns_64_1_no_dsp_1_U1043", "Parent" : "716"},
	{"ID" : "721", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.sparsemux_11_4_55_1_1_U1044", "Parent" : "716"},
	{"ID" : "722", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222", "Parent" : "694", "Child" : ["723", "726", "727"],
		"CDFG" : "generic_asin_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "58",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "in_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "723", "SubInstance" : "grp_generic_asin_float_Pipeline_1_fu_169", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "723", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.grp_generic_asin_float_Pipeline_1_fu_169", "Parent" : "722", "Child" : ["724", "725"],
		"CDFG" : "generic_asin_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "55", "EstimateLatencyMax" : "55",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "t_ph", "Type" : "None", "Direction" : "I"},
			{"Name" : "tz_0_0_0_08_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "724", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.grp_generic_asin_float_Pipeline_1_fu_169.cordic_apfixed_circ_table_arctan_128_U", "Parent" : "723"},
	{"ID" : "725", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.grp_generic_asin_float_Pipeline_1_fu_169.flow_control_loop_pipe_sequential_init_U", "Parent" : "723"},
	{"ID" : "726", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.fpext_32ns_64_1_no_dsp_1_U1043", "Parent" : "722"},
	{"ID" : "727", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.sparsemux_11_4_55_1_1_U1044", "Parent" : "722"},
	{"ID" : "728", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229", "Parent" : "694", "Child" : ["729"],
		"CDFG" : "retrieve_doas_3_Pipeline_VITIS_LOOP_31_3",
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
			{"Name" : "DoAs", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorDoAsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_31_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "729", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229.flow_control_loop_pipe_sequential_init_U", "Parent" : "728"},
	{"ID" : "730", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.fmul_32ns_32ns_32_2_max_dsp_1_U1049", "Parent" : "694"},
	{"ID" : "731", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.fmul_32ns_32ns_32_2_max_dsp_1_U1050", "Parent" : "694"},
	{"ID" : "732", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U1051", "Parent" : "694"},
	{"ID" : "733", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.retrieve_doas_3_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U1052", "Parent" : "694"},
	{"ID" : "734", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.output_number_sources_U0", "Parent" : "3",
		"CDFG" : "output_number_sources",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "numberSourceIn", "Type" : "None", "Direction" : "I", "DependentProc" : ["270"], "DependentChan" : "741", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "numberSourcesOut", "Type" : "None", "Direction" : "O", "DependentProc" : ["756"], "DependentChan" : "760", "DependentChanDepth" : "2", "DependentChanType" : "1"}]},
	{"ID" : "735", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.args_Delta_c_U", "Parent" : "3"},
	{"ID" : "736", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.args_frequency_c_U", "Parent" : "3"},
	{"ID" : "737", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.args_c_c_U", "Parent" : "3"},
	{"ID" : "738", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.matrixCovarianceStrm_U", "Parent" : "3"},
	{"ID" : "739", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.vectorCovarianceEigvalsStrm_U", "Parent" : "3"},
	{"ID" : "740", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.matrixCovarianceEigvecsStrm_U", "Parent" : "3"},
	{"ID" : "741", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.number_sources_c_channel_U", "Parent" : "3"},
	{"ID" : "742", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.number_sources_c1_channel_U", "Parent" : "3"},
	{"ID" : "743", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.matrixTempLeastSquaresAStrm_U", "Parent" : "3"},
	{"ID" : "744", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.matrixLeastSquaresBStrm_U", "Parent" : "3"},
	{"ID" : "745", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.matrixLeastSquaresAStrm_U", "Parent" : "3"},
	{"ID" : "746", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.matrixPsiStrm_U", "Parent" : "3"},
	{"ID" : "747", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.matrixTempPhiStrm_U", "Parent" : "3"},
	{"ID" : "748", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.matrixPhiStrm_U", "Parent" : "3"},
	{"ID" : "749", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.start_for_retrieve_doas_3_U0_U", "Parent" : "3"},
	{"ID" : "750", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.start_for_qr_iteration_4_50_U0_U", "Parent" : "3"},
	{"ID" : "751", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.start_for_mdl_4_U0_U", "Parent" : "3"},
	{"ID" : "752", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.start_for_diagonal_loading_3_U0_U", "Parent" : "3"},
	{"ID" : "753", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.start_for_least_squares_3_U0_U", "Parent" : "3"},
	{"ID" : "754", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.start_for_qr_iteration_3_100_U0_U", "Parent" : "3"},
	{"ID" : "755", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_50_100_U0.start_for_clip_to_zero_3_U0_U", "Parent" : "3"},
	{"ID" : "756", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.Block_entry_split_split_split_proc9_U0", "Parent" : "0",
		"CDFG" : "Block_entry_split_split_split_proc9",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "numberSources", "Type" : "None", "Direction" : "I", "DependentProc" : ["3","734"], "DependentChan" : "760", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "NumberSourcesStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "NumberSourcesStrm_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "757", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_Delta_channel_U", "Parent" : "0"},
	{"ID" : "758", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_frequency_channel_U", "Parent" : "0"},
	{"ID" : "759", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_c_channel_U", "Parent" : "0"},
	{"ID" : "760", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.numberSources_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	top {
		args_Delta {Type I LastRead 0 FirstWrite -1}
		args_frequency {Type I LastRead 0 FirstWrite -1}
		args_c {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}
		NumberSourcesStrm {Type O LastRead -1 FirstWrite 0}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	Block_entry_split_proc {
		args_Delta {Type I LastRead 0 FirstWrite -1}
		args_frequency {Type I LastRead 0 FirstWrite -1}
		args_c {Type I LastRead 0 FirstWrite -1}}
	esprit_4_50_100_s {
		p_read {Type I LastRead 14 FirstWrite -1}
		p_read1 {Type I LastRead 14 FirstWrite -1}
		p_read2 {Type I LastRead 14 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}
		numberSources {Type O LastRead -1 FirstWrite 0}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	entry_proc {
		p_read {Type I LastRead 0 FirstWrite -1}
		args_Delta_c {Type O LastRead -1 FirstWrite 0}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		args_frequency_c {Type O LastRead -1 FirstWrite 0}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		args_c_c {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_4_s {
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		matrixCovarianceStrm {Type O LastRead -1 FirstWrite 4}}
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
		mux_case_0352_out {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_4_Pipeline_output_row_output_col {
		R_re_load {Type I LastRead 0 FirstWrite -1}
		R_re_1_load {Type I LastRead 0 FirstWrite -1}
		R_re_2_load {Type I LastRead 0 FirstWrite -1}
		R_re_3_load {Type I LastRead 0 FirstWrite -1}
		R_re_4_load {Type I LastRead 0 FirstWrite -1}
		R_re_5_load {Type I LastRead 0 FirstWrite -1}
		R_re_6_load {Type I LastRead 0 FirstWrite -1}
		R_re_7_load {Type I LastRead 0 FirstWrite -1}
		R_re_8_load {Type I LastRead 0 FirstWrite -1}
		R_re_9_load {Type I LastRead 0 FirstWrite -1}
		R_re_10_load {Type I LastRead 0 FirstWrite -1}
		R_re_11_load {Type I LastRead 0 FirstWrite -1}
		R_re_12_load {Type I LastRead 0 FirstWrite -1}
		R_re_13_load {Type I LastRead 0 FirstWrite -1}
		R_re_14_load {Type I LastRead 0 FirstWrite -1}
		R_re_15_load {Type I LastRead 0 FirstWrite -1}
		R_im_load {Type I LastRead 0 FirstWrite -1}
		R_im_1_load {Type I LastRead 0 FirstWrite -1}
		R_im_2_load {Type I LastRead 0 FirstWrite -1}
		R_im_3_load {Type I LastRead 0 FirstWrite -1}
		R_im_4_load {Type I LastRead 0 FirstWrite -1}
		R_im_5_load {Type I LastRead 0 FirstWrite -1}
		R_im_6_load {Type I LastRead 0 FirstWrite -1}
		R_im_7_load {Type I LastRead 0 FirstWrite -1}
		R_im_8_load {Type I LastRead 0 FirstWrite -1}
		R_im_9_load {Type I LastRead 0 FirstWrite -1}
		R_im_10_load {Type I LastRead 0 FirstWrite -1}
		R_im_11_load {Type I LastRead 0 FirstWrite -1}
		R_im_12_load {Type I LastRead 0 FirstWrite -1}
		R_im_13_load {Type I LastRead 0 FirstWrite -1}
		R_im_14_load {Type I LastRead 0 FirstWrite -1}
		R_im_15_load {Type I LastRead 0 FirstWrite -1}
		matrixCovarianceStrm {Type O LastRead -1 FirstWrite 4}}
	welford_covariance_4_Pipeline_calc_mean_next {
		mux_case_3215512 {Type I LastRead 0 FirstWrite -1}
		mux_case_2214505 {Type I LastRead 0 FirstWrite -1}
		mux_case_1213498 {Type I LastRead 0 FirstWrite -1}
		mux_case_0212493 {Type I LastRead 0 FirstWrite -1}
		mux_case_3211486 {Type I LastRead 0 FirstWrite -1}
		mux_case_2210479 {Type I LastRead 0 FirstWrite -1}
		mux_case_1209472 {Type I LastRead 0 FirstWrite -1}
		mux_case_0208467 {Type I LastRead 0 FirstWrite -1}
		mux_case_0352_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1356_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2362_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3368_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0172374_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1173378_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2174384_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3175390_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0176396 {Type I LastRead 0 FirstWrite -1}
		mux_case_1177400 {Type I LastRead 0 FirstWrite -1}
		mux_case_2178406 {Type I LastRead 0 FirstWrite -1}
		mux_case_3179412 {Type I LastRead 0 FirstWrite -1}
		mux_case_0180418 {Type I LastRead 0 FirstWrite -1}
		mux_case_1181422 {Type I LastRead 0 FirstWrite -1}
		mux_case_2182428 {Type I LastRead 0 FirstWrite -1}
		mux_case_3183434 {Type I LastRead 0 FirstWrite -1}
		conv {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_out {Type O LastRead -1 FirstWrite 7}
		mux_case_2214503_out {Type O LastRead -1 FirstWrite 7}
		mux_case_1213496_out {Type O LastRead -1 FirstWrite 7}
		mux_case_0212491_out {Type O LastRead -1 FirstWrite 7}
		mux_case_3211484_out {Type O LastRead -1 FirstWrite 7}
		mux_case_2210477_out {Type O LastRead -1 FirstWrite 7}
		mux_case_1209470_out {Type O LastRead -1 FirstWrite 7}
		mux_case_0208465_out {Type O LastRead -1 FirstWrite 7}}
	welford_covariance_4_Pipeline_update_variance_row_update_variance_col {
		R_re {Type IO LastRead 0 FirstWrite 4}
		R_im {Type IO LastRead 0 FirstWrite 4}
		mux_case_0352_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1356_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2362_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3368_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0172374_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1173378_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2174384_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3175390_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0176396 {Type I LastRead 0 FirstWrite -1}
		mux_case_1177400 {Type I LastRead 0 FirstWrite -1}
		mux_case_2178406 {Type I LastRead 0 FirstWrite -1}
		mux_case_3179412 {Type I LastRead 0 FirstWrite -1}
		mux_case_0180418 {Type I LastRead 0 FirstWrite -1}
		mux_case_1181422 {Type I LastRead 0 FirstWrite -1}
		mux_case_2182428 {Type I LastRead 0 FirstWrite -1}
		mux_case_3183434 {Type I LastRead 0 FirstWrite -1}
		R_im_15 {Type IO LastRead 0 FirstWrite 4}
		R_im_14 {Type IO LastRead 0 FirstWrite 4}
		R_im_13 {Type IO LastRead 0 FirstWrite 4}
		R_im_12 {Type IO LastRead 0 FirstWrite 4}
		R_im_11 {Type IO LastRead 0 FirstWrite 4}
		R_im_10 {Type IO LastRead 0 FirstWrite 4}
		R_im_9 {Type IO LastRead 0 FirstWrite 4}
		R_im_8 {Type IO LastRead 0 FirstWrite 4}
		R_im_7 {Type IO LastRead 0 FirstWrite 4}
		R_im_6 {Type IO LastRead 0 FirstWrite 4}
		R_im_5 {Type IO LastRead 0 FirstWrite 4}
		R_im_4 {Type IO LastRead 0 FirstWrite 4}
		R_im_3 {Type IO LastRead 0 FirstWrite 4}
		R_im_2 {Type IO LastRead 0 FirstWrite 4}
		R_im_1 {Type IO LastRead 0 FirstWrite 4}
		R_re_15 {Type IO LastRead 0 FirstWrite 4}
		R_re_14 {Type IO LastRead 0 FirstWrite 4}
		R_re_13 {Type IO LastRead 0 FirstWrite 4}
		R_re_12 {Type IO LastRead 0 FirstWrite 4}
		R_re_11 {Type IO LastRead 0 FirstWrite 4}
		R_re_10 {Type IO LastRead 0 FirstWrite 4}
		R_re_9 {Type IO LastRead 0 FirstWrite 4}
		R_re_8 {Type IO LastRead 0 FirstWrite 4}
		R_re_7 {Type IO LastRead 0 FirstWrite 4}
		R_re_6 {Type IO LastRead 0 FirstWrite 4}
		R_re_5 {Type IO LastRead 0 FirstWrite 4}
		R_re_4 {Type IO LastRead 0 FirstWrite 4}
		R_re_3 {Type IO LastRead 0 FirstWrite 4}
		R_re_2 {Type IO LastRead 0 FirstWrite 4}
		R_re_1 {Type IO LastRead 0 FirstWrite 4}
		mux_case_0208465_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1209470_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2210477_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3211484_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0212491_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1213496_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2214503_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_reload {Type I LastRead 0 FirstWrite -1}}
	welford_covariance_4_Pipeline_update_mean {
		mux_case_0208465_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1209470_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2210477_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3211484_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0212491_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1213496_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2214503_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3183435_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2182429_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1181423_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0180419_out {Type O LastRead -1 FirstWrite 0}
		mux_case_3179413_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2178407_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1177401_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0176397_out {Type O LastRead -1 FirstWrite 0}}
	qr_iteration_4_50_s {
		matrixCovarianceStrm {Type I LastRead 1 FirstWrite -1}
		vectorCovarianceEigvalsStrm {Type O LastRead -1 FirstWrite 1}
		matrixCovarianceEigvecsStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_4_50_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2 {
		matrixUinStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_50_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4 {
		matrixCovarianceStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}
	qr_single_iteration_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1 {
		empty_38 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3 {
		sext_ln785 {Type I LastRead 0 FirstWrite -1}
		add_ln785 {Type I LastRead 0 FirstWrite -1}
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
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin {
		zext_ln842 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 5}
		zext_ln842_1 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 5}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_10 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_10 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_11 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_11 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_12 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_12 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 0}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2 {
		zext_ln849 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		zext_ln862 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	copy_matrxStrm_4_s {
		matrixQStrm1 {Type I LastRead 1 FirstWrite -1}
		matrixQStrm2 {Type O LastRead -1 FirstWrite 1}
		matrixQStrm3 {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm2 {Type I LastRead 1 FirstWrite -1}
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
		matrixQStrm2 {Type I LastRead 1 FirstWrite -1}}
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
	matrixMultiply_1 {
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm3 {Type I LastRead 1 FirstWrite -1}
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_3 {Type O LastRead -1 FirstWrite 1}
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_3 {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm3 {Type I LastRead 1 FirstWrite -1}}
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
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_50_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8 {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}
		matrixCovarianceEigvecsStrm {Type O LastRead -1 FirstWrite 1}
		vectorCovarianceEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_50_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6 {
		matrixToutStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}
		matrixUoutStrm {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm {Type O LastRead -1 FirstWrite 1}}
	mdl_4_s {
		vectorCovarianceEigvalsStrm {Type I LastRead 1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	mdl_4_Pipeline_VITIS_LOOP_43_1 {
		vectorCovarianceEigvalsStrm {Type I LastRead 1 FirstWrite -1}
		eigvals {Type O LastRead -1 FirstWrite 1}}
	pow_generic_float_s {
		base_r {Type I LastRead 0 FirstWrite -1}
		exp {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	pow_generic_float_s {
		base_r {Type I LastRead 0 FirstWrite -1}
		exp {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	pow_generic_float_s {
		base_r {Type I LastRead 0 FirstWrite -1}
		exp {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	mdl_4_Pipeline_VITIS_LOOP_10_1 {
		noise_eigvals_0 {Type I LastRead 0 FirstWrite -1}
		sum_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_Pipeline_VITIS_LOOP_10_16 {
		noise_eigvals_1 {Type I LastRead 0 FirstWrite -1}
		sum_2_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_Pipeline_VITIS_LOOP_10_18 {
		noise_eigvals_2 {Type I LastRead 0 FirstWrite -1}
		sum_4_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_Pipeline_VITIS_LOOP_19_1 {
		noise_eigvals_0 {Type I LastRead 0 FirstWrite -1}
		product_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_Pipeline_VITIS_LOOP_19_17 {
		noise_eigvals_1 {Type I LastRead 0 FirstWrite -1}
		product_2_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_Pipeline_VITIS_LOOP_19_19 {
		noise_eigvals_2 {Type I LastRead 0 FirstWrite -1}
		product_5_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_Pipeline_VITIS_LOOP_28_1 {
		mdl_costs {Type I LastRead 2 FirstWrite -1}
		min_idx_out {Type O LastRead -1 FirstWrite 1}}
	partition_least_squares_4_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		matrixCovarianceEigvecsStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempLeastSquaresAStrm {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type O LastRead -1 FirstWrite 1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2 {
		matrixEigvecs_re {Type O LastRead -1 FirstWrite 1}
		matrixEigvecs_im {Type O LastRead -1 FirstWrite 1}
		matrixCovarianceEigvecsStrm {Type I LastRead 1 FirstWrite -1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4 {
		matrixEigvecs_re {Type I LastRead 1 FirstWrite -1}
		matrixEigvecs_im {Type I LastRead 1 FirstWrite -1}
		matrixA_re {Type O LastRead -1 FirstWrite 1}
		matrixA_im {Type O LastRead -1 FirstWrite 1}
		matrixB_re {Type O LastRead -1 FirstWrite 1}
		matrixB_im {Type O LastRead -1 FirstWrite 1}
		p_read {Type I LastRead 0 FirstWrite -1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6 {
		matrixA_re {Type I LastRead 0 FirstWrite -1}
		matrixA_im {Type I LastRead 0 FirstWrite -1}
		matrixB_re {Type I LastRead 0 FirstWrite -1}
		matrixB_im {Type I LastRead 0 FirstWrite -1}
		matrixTempLeastSquaresAStrm {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type O LastRead -1 FirstWrite 1}}
	diagonal_loading_3_s {
		matrixTempLeastSquaresAStrm {Type I LastRead 0 FirstWrite -1}
		matrixLeastSquaresAStrm {Type O LastRead -1 FirstWrite 1}}
	least_squares_3_s {
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		matrixLeastSquaresBStrm {Type I LastRead 1 FirstWrite -1}
		matrixPsiStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_s {
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_s {
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s {
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i {
		empty_37 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations {
		sext_ln785 {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_load {Type I LastRead 0 FirstWrite -1}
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
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q {
		mul_ln842 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 5}
		mul_ln842_1 {Type I LastRead 0 FirstWrite -1}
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
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop {
		mul_ln856 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseRStrm {Type O LastRead -1 FirstWrite 1}}
	backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s {
		A_re {Type I LastRead 4 FirstWrite -1}
		A_im {Type I LastRead 4 FirstWrite -1}
		B_re {Type O LastRead -1 FirstWrite 0}
		B_im {Type O LastRead -1 FirstWrite 0}}
	backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di {
		A_re {Type I LastRead 0 FirstWrite -1}
		diag_re {Type O LastRead -1 FirstWrite 5}
		diag_im {Type O LastRead -1 FirstWrite 0}}
	backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s {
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
	matrixMultiply_2 {
		matrixInverseRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		matrixInverseRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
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
	matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_4 {
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}
		matrixLeastSquaresBStrm {Type I LastRead 1 FirstWrite -1}
		matrixPsiStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAddTree_2 {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 1 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 1 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 1 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 1 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 5}
		C_im {Type O LastRead -1 FirstWrite 5}}
	matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixPsiStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_3_100_s {
		matrixPsiStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempPhiStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_3_100_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2 {
		matrixPsiStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}
	qr_single_iteration_3_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1 {
		empty_39 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3 {
		sext_ln785 {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_2_load {Type I LastRead 0 FirstWrite -1}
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
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin {
		mul_ln842 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 5}
		mul_ln842_2 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 5}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_16 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_16 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_17 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_17 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_18 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_18 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 0}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2 {
		zext_ln849 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		mul_ln862 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_3 {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAddTree_1 {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 1 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 1 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 1 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 1 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 5}
		C_im {Type O LastRead -1 FirstWrite 5}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_3_100_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6 {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempPhiStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_3_100_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4 {
		matrixToutStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}
	clip_to_zero_3_s {
		matrixTempPhiStrm {Type I LastRead 0 FirstWrite -1}
		matrixPhiStrm {Type O LastRead -1 FirstWrite 0}}
	retrieve_doas_3_s {
		args_Delta {Type I LastRead 0 FirstWrite -1}
		args_frequency {Type I LastRead 0 FirstWrite -1}
		args_c {Type I LastRead 0 FirstWrite -1}
		matrixPhiStrm {Type I LastRead 1 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	retrieve_doas_3_Pipeline_VITIS_LOOP_18_1 {
		matrixPhiStrm {Type I LastRead 1 FirstWrite -1}
		Phasors_re {Type O LastRead -1 FirstWrite 1}
		Phasors_im {Type O LastRead -1 FirstWrite 1}}
	atan2_cordic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_Pipeline_1 {
		y_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln681 {Type I LastRead 0 FirstWrite -1}
		z_out {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_cordic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_Pipeline_1 {
		y_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln681 {Type I LastRead 0 FirstWrite -1}
		z_out {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_s {
		in_r {Type I LastRead 0 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_Pipeline_1 {
		t_ph {Type I LastRead 0 FirstWrite -1}
		tz_0_0_0_08_i_out {Type O LastRead -1 FirstWrite 1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_s {
		in_r {Type I LastRead 0 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_Pipeline_1 {
		t_ph {Type I LastRead 0 FirstWrite -1}
		tz_0_0_0_08_i_out {Type O LastRead -1 FirstWrite 1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	retrieve_doas_3_Pipeline_VITIS_LOOP_31_3 {
		DoAs {Type I LastRead 0 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}}
	output_number_sources {
		numberSourceIn {Type I LastRead 0 FirstWrite -1}
		numberSourcesOut {Type O LastRead -1 FirstWrite 0}}
	Block_entry_split_split_split_proc9 {
		numberSources {Type I LastRead 0 FirstWrite -1}
		NumberSourcesStrm {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "23024", "Max" : "24552"}
	, {"Name" : "Interval", "Min" : "23024", "Max" : "24527"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	vectorXStrm { ap_fifo {  { vectorXStrm_dout fifo_data_in 0 64 }  { vectorXStrm_empty_n fifo_status 0 1 }  { vectorXStrm_read fifo_port_we 1 1 } } }
	vectorDoAsStrm { ap_fifo {  { vectorDoAsStrm_din fifo_data_in 1 32 }  { vectorDoAsStrm_full_n fifo_status 0 1 }  { vectorDoAsStrm_write fifo_port_we 1 1 } } }
	NumberSourcesStrm { ap_fifo {  { NumberSourcesStrm_din fifo_data_in 1 32 }  { NumberSourcesStrm_full_n fifo_status 0 1 }  { NumberSourcesStrm_write fifo_port_we 1 1 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
	vectorXStrm { fifo_read 1 no_conditional }
	vectorDoAsStrm { fifo_write 1 no_conditional }
	NumberSourcesStrm { fifo_write 1 no_conditional }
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
