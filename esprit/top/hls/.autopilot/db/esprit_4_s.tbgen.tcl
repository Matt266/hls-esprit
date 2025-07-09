set moduleName esprit_4_s
set isTopModule 0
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
set C_modelName {esprit<4>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ p_read float 32 regular  }
	{ p_read1 float 32 regular  }
	{ p_read2 float 32 regular  }
	{ vectorXStrm int 64 regular {fifo 0 volatile }  }
	{ vectorDoAsStrm int 32 regular {fifo 1 volatile }  }
	{ numberSources int 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "p_read", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "p_read1", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "p_read2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "vectorXStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "vectorDoAsStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "numberSources", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 21
set portList { 
	{ p_read sc_in sc_lv 32 signal 0 } 
	{ p_read1 sc_in sc_lv 32 signal 1 } 
	{ p_read2 sc_in sc_lv 32 signal 2 } 
	{ vectorXStrm_dout sc_in sc_lv 64 signal 3 } 
	{ vectorXStrm_empty_n sc_in sc_logic 1 signal 3 } 
	{ vectorXStrm_read sc_out sc_logic 1 signal 3 } 
	{ vectorDoAsStrm_din sc_out sc_lv 32 signal 4 } 
	{ vectorDoAsStrm_full_n sc_in sc_logic 1 signal 4 } 
	{ vectorDoAsStrm_write sc_out sc_logic 1 signal 4 } 
	{ numberSources sc_out sc_lv 32 signal 5 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ p_read_ap_vld sc_in sc_logic 1 invld 0 } 
	{ p_read1_ap_vld sc_in sc_logic 1 invld 1 } 
	{ p_read2_ap_vld sc_in sc_logic 1 invld 2 } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ numberSources_ap_vld sc_out sc_logic 1 outvld 5 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
}
set NewPortList {[ 
	{ "name": "p_read", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read", "role": "default" }} , 
 	{ "name": "p_read1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read1", "role": "default" }} , 
 	{ "name": "p_read2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read2", "role": "default" }} , 
 	{ "name": "vectorXStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "dout" }} , 
 	{ "name": "vectorXStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "empty_n" }} , 
 	{ "name": "vectorXStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorXStrm", "role": "read" }} , 
 	{ "name": "vectorDoAsStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "din" }} , 
 	{ "name": "vectorDoAsStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "full_n" }} , 
 	{ "name": "vectorDoAsStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorDoAsStrm", "role": "write" }} , 
 	{ "name": "numberSources", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "numberSources", "role": "default" }} , 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "p_read_ap_vld", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "p_read", "role": "ap_vld" }} , 
 	{ "name": "p_read1_ap_vld", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "p_read1", "role": "ap_vld" }} , 
 	{ "name": "p_read2_ap_vld", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "p_read2", "role": "ap_vld" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "numberSources_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "numberSources", "role": "ap_vld" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "62", "267", "369", "370", "383", "386", "562", "688", "692", "732", "733", "734", "735", "736", "737", "738", "739", "740", "741", "742", "743", "744", "745", "746", "747", "748", "749", "750", "751", "752", "753", "754"],
		"CDFG" : "esprit_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "40563", "EstimateLatencyMax" : "82863",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "1", "Name" : "entry_proc_U0"},
			{"ID" : "2", "Name" : "welford_covariance_4_U0"}],
		"OutputProcess" : [
			{"ID" : "692", "Name" : "retrieve_doas_3_U0"},
			{"ID" : "732", "Name" : "esprit_Block_entry_split_split_split_split_split_split_split_split_split_split_s_U0"}],
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "welford_covariance_4_U0", "Port" : "vectorXStrm"}]},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "692", "SubInstance" : "retrieve_doas_3_U0", "Port" : "vectorDoAsStrm"}]},
			{"Name" : "numberSources", "Type" : "None", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1",
				"SubConnect" : [
					{"ID" : "732", "SubInstance" : "esprit_Block_entry_split_split_split_split_split_split_split_split_split_split_s_U0", "Port" : "numberSources"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_default_qr_iteration_traits_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_default_qr_iteration_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_default_qr_iteration_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_default_qr_iteration_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "267", "SubInstance" : "mdl_4_default_mdl_traits_U0", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "267", "SubInstance" : "mdl_4_default_mdl_traits_U0", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "267", "SubInstance" : "mdl_4_default_mdl_traits_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "267", "SubInstance" : "mdl_4_default_mdl_traits_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "267", "SubInstance" : "mdl_4_default_mdl_traits_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "267", "SubInstance" : "mdl_4_default_mdl_traits_U0", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "267", "SubInstance" : "mdl_4_default_mdl_traits_U0", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "386", "SubInstance" : "least_squares_3_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "386", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "386", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "386", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "562", "SubInstance" : "qr_iteration_3_default_qr_iteration_traits_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "562", "SubInstance" : "qr_iteration_3_default_qr_iteration_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "562", "SubInstance" : "qr_iteration_3_default_qr_iteration_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "562", "SubInstance" : "qr_iteration_3_default_qr_iteration_traits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "692", "SubInstance" : "retrieve_doas_3_U0", "Port" : "cordic_ctab_table_128"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "692", "SubInstance" : "retrieve_doas_3_U0", "Port" : "cordic_apfixed_circ_table_arctan_128"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.entry_proc_U0", "Parent" : "0",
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
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "args_Delta_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["692"], "DependentChan" : "733", "DependentChanDepth" : "11", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_Delta_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "args_frequency_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["692"], "DependentChan" : "734", "DependentChanDepth" : "11", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_frequency_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "args_c_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["692"], "DependentChan" : "735", "DependentChanDepth" : "11", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_c_c_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0", "Parent" : "0", "Child" : ["3", "5", "17", "23", "51", "55", "56", "57", "58", "59", "60", "61"],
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
					{"ID" : "3", "SubInstance" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_338", "Port" : "vectorXStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["62"], "DependentChan" : "736", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360", "Port" : "matrixCovarianceStrm", "Inst_start_state" : "2", "Inst_end_state" : "8"}]}],
		"Loop" : [
			{"Name" : "accumulate_variance", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "8", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_338", "Parent" : "2", "Child" : ["4"],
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
	{"ID" : "4", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_338.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360", "Parent" : "2", "Child" : ["6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16"],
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
	{"ID" : "6", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U179", "Parent" : "5"},
	{"ID" : "7", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U180", "Parent" : "5"},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U181", "Parent" : "5"},
	{"ID" : "9", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U182", "Parent" : "5"},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U183", "Parent" : "5"},
	{"ID" : "11", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U184", "Parent" : "5"},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U185", "Parent" : "5"},
	{"ID" : "13", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U186", "Parent" : "5"},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U187", "Parent" : "5"},
	{"ID" : "15", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U188", "Parent" : "5"},
	{"ID" : "16", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.flow_control_loop_pipe_sequential_init_U", "Parent" : "5"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398", "Parent" : "2", "Child" : ["18", "19", "20", "21", "22"],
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
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U33", "Parent" : "17"},
	{"ID" : "19", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U34", "Parent" : "17"},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U35", "Parent" : "17"},
	{"ID" : "21", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U36", "Parent" : "17"},
	{"ID" : "22", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.flow_control_loop_pipe_sequential_init_U", "Parent" : "17"},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435", "Parent" : "2", "Child" : ["24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50"],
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
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fsub_32ns_32ns_32_2_full_dsp_1_U75", "Parent" : "23"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U76", "Parent" : "23"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U77", "Parent" : "23"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U78", "Parent" : "23"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U79", "Parent" : "23"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U80", "Parent" : "23"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U81", "Parent" : "23"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U82", "Parent" : "23"},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U83", "Parent" : "23"},
	{"ID" : "33", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U84", "Parent" : "23"},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U85", "Parent" : "23"},
	{"ID" : "35", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U86", "Parent" : "23"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U87", "Parent" : "23"},
	{"ID" : "37", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U88", "Parent" : "23"},
	{"ID" : "38", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U89", "Parent" : "23"},
	{"ID" : "39", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U90", "Parent" : "23"},
	{"ID" : "40", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U91", "Parent" : "23"},
	{"ID" : "41", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U92", "Parent" : "23"},
	{"ID" : "42", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U93", "Parent" : "23"},
	{"ID" : "43", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U94", "Parent" : "23"},
	{"ID" : "44", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U95", "Parent" : "23"},
	{"ID" : "45", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U96", "Parent" : "23"},
	{"ID" : "46", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U97", "Parent" : "23"},
	{"ID" : "47", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U98", "Parent" : "23"},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U99", "Parent" : "23"},
	{"ID" : "49", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U100", "Parent" : "23"},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.flow_control_loop_pipe_sequential_init_U", "Parent" : "23"},
	{"ID" : "51", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495", "Parent" : "2", "Child" : ["52", "53", "54"],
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
	{"ID" : "52", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.sparsemux_9_2_32_1_1_U159", "Parent" : "51"},
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.sparsemux_9_2_32_1_1_U160", "Parent" : "51"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.flow_control_loop_pipe_sequential_init_U", "Parent" : "51"},
	{"ID" : "55", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.sitofp_32ns_32_2_no_dsp_1_U222", "Parent" : "2"},
	{"ID" : "56", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.fsub_32ns_32ns_32_2_full_dsp_1_U223", "Parent" : "2"},
	{"ID" : "57", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.fsub_32ns_32ns_32_2_full_dsp_1_U224", "Parent" : "2"},
	{"ID" : "58", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U225", "Parent" : "2"},
	{"ID" : "59", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U226", "Parent" : "2"},
	{"ID" : "60", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U227", "Parent" : "2"},
	{"ID" : "61", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U228", "Parent" : "2"},
	{"ID" : "62", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0", "Parent" : "0", "Child" : ["63", "65", "67", "259", "261", "263", "264", "265", "266"],
		"CDFG" : "qr_iteration_4_default_qr_iteration_traits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "40561", "EstimateLatencyMax" : "82861",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "2",
		"StartFifo" : "start_for_qr_iteration_4_default_qr_iteration_traits_U0_U",
		"Port" : [
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "736", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_188_3_VITIS_LOOP_189_4_fu_93", "Port" : "matrixCovarianceStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["267"], "DependentChan" : "737", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "259", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_207_7_VITIS_LOOP_208_8_fu_116", "Port" : "vectorCovarianceEigvalsStrm", "Inst_start_state" : "7", "Inst_end_state" : "11"}]},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["370"], "DependentChan" : "738", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "259", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_207_7_VITIS_LOOP_208_8_fu_116", "Port" : "matrixCovarianceEigvecsStrm", "Inst_start_state" : "7", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qr_single_iteration_4_s_fu_100", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "7", "Inst_end_state" : "8"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qr_single_iteration_4_s_fu_100", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "7", "Inst_end_state" : "8"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qr_single_iteration_4_s_fu_100", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "7", "Inst_end_state" : "8"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qr_single_iteration_4_s_fu_100", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "7", "Inst_end_state" : "8"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state7", "LastState" : ["ap_ST_fsm_state10"], "QuitState" : ["ap_ST_fsm_state7"], "PreState" : ["ap_ST_fsm_state6"], "PostState" : ["ap_ST_fsm_state11"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "63", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_177_1_VITIS_LOOP_178_2_fu_88", "Parent" : "62", "Child" : ["64"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_177_1_VITIS_LOOP_178_2",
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
			{"Name" : "VITIS_LOOP_177_1_VITIS_LOOP_178_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_177_1_VITIS_LOOP_178_2_fu_88.flow_control_loop_pipe_sequential_init_U", "Parent" : "63"},
	{"ID" : "65", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_188_3_VITIS_LOOP_189_4_fu_93", "Parent" : "62", "Child" : ["66"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_188_3_VITIS_LOOP_189_4",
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
			{"Name" : "VITIS_LOOP_188_3_VITIS_LOOP_189_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_188_3_VITIS_LOOP_189_4_fu_93.flow_control_loop_pipe_sequential_init_U", "Parent" : "65"},
	{"ID" : "67", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100", "Parent" : "62", "Child" : ["68", "136", "138", "195", "252", "253", "254", "255", "256", "257", "258"],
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
			{"ID" : "68", "Name" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0"}],
		"OutputProcess" : [
			{"ID" : "138", "Name" : "matrixMultiply_U0"},
			{"ID" : "195", "Name" : "matrixMultiply_1_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "68", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "138", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "195", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUinStrm"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "195", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUoutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "68", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "68", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "68", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "68", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]}]},
	{"ID" : "68", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Parent" : "67", "Child" : ["69"],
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
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["136"], "DependentChan" : "252", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["138"], "DependentChan" : "253", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "69", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "68", "Child" : ["70", "71", "72", "73", "74", "75", "77", "110", "119", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135"],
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
					{"ID" : "75", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "119", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixQStrm1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "119", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "77", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "77", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "77", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "70", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_1_U", "Parent" : "69"},
	{"ID" : "71", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "69"},
	{"ID" : "72", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "69"},
	{"ID" : "73", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "69"},
	{"ID" : "74", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "69"},
	{"ID" : "75", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Parent" : "69", "Child" : ["76"],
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
	{"ID" : "76", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "75"},
	{"ID" : "77", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Parent" : "69", "Child" : ["78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109"],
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
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "78", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1_U", "Parent" : "77"},
	{"ID" : "79", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1_U", "Parent" : "77"},
	{"ID" : "80", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1_U", "Parent" : "77"},
	{"ID" : "81", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U256", "Parent" : "77"},
	{"ID" : "82", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U257", "Parent" : "77"},
	{"ID" : "83", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U258", "Parent" : "77"},
	{"ID" : "84", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U259", "Parent" : "77"},
	{"ID" : "85", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U260", "Parent" : "77"},
	{"ID" : "86", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U261", "Parent" : "77"},
	{"ID" : "87", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U262", "Parent" : "77"},
	{"ID" : "88", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U263", "Parent" : "77"},
	{"ID" : "89", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U264", "Parent" : "77"},
	{"ID" : "90", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U265", "Parent" : "77"},
	{"ID" : "91", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U266", "Parent" : "77"},
	{"ID" : "92", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U267", "Parent" : "77"},
	{"ID" : "93", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U268", "Parent" : "77"},
	{"ID" : "94", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U269", "Parent" : "77"},
	{"ID" : "95", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U270", "Parent" : "77"},
	{"ID" : "96", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U271", "Parent" : "77"},
	{"ID" : "97", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U272", "Parent" : "77"},
	{"ID" : "98", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fsqrt_32ns_32ns_32_4_no_dsp_1_U273", "Parent" : "77"},
	{"ID" : "99", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.sparsemux_7_2_32_1_1_U274", "Parent" : "77"},
	{"ID" : "100", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "77"},
	{"ID" : "101", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.frp_pipeline_valid_U", "Parent" : "77"},
	{"ID" : "102", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_0_U", "Parent" : "77"},
	{"ID" : "103", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_1_U", "Parent" : "77"},
	{"ID" : "104", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_2_U", "Parent" : "77"},
	{"ID" : "105", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_3_U", "Parent" : "77"},
	{"ID" : "106", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_4_U", "Parent" : "77"},
	{"ID" : "107", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_1_U", "Parent" : "77"},
	{"ID" : "108", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_2_U", "Parent" : "77"},
	{"ID" : "109", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_U", "Parent" : "77"},
	{"ID" : "110", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268", "Parent" : "69", "Child" : ["111", "112", "113", "114", "115", "116", "117", "118"],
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
			{"Name" : "zext_ln819", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "zext_ln819_1", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "111", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U298", "Parent" : "110"},
	{"ID" : "112", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.faddfsub_32ns_32ns_32_2_full_dsp_1_U299", "Parent" : "110"},
	{"ID" : "113", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U300", "Parent" : "110"},
	{"ID" : "114", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U305", "Parent" : "110"},
	{"ID" : "115", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U306", "Parent" : "110"},
	{"ID" : "116", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U307", "Parent" : "110"},
	{"ID" : "117", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U308", "Parent" : "110"},
	{"ID" : "118", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "110"},
	{"ID" : "119", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Parent" : "69", "Child" : ["120"],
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
			{"Name" : "zext_ln826", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "zext_ln839", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "120", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "119"},
	{"ID" : "121", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U334", "Parent" : "69"},
	{"ID" : "122", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U335", "Parent" : "69"},
	{"ID" : "123", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U336", "Parent" : "69"},
	{"ID" : "124", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U337", "Parent" : "69"},
	{"ID" : "125", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U338", "Parent" : "69"},
	{"ID" : "126", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U339", "Parent" : "69"},
	{"ID" : "127", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U340", "Parent" : "69"},
	{"ID" : "128", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "69"},
	{"ID" : "129", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "69"},
	{"ID" : "130", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "69"},
	{"ID" : "131", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "69"},
	{"ID" : "132", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "69"},
	{"ID" : "133", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "69"},
	{"ID" : "134", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "69"},
	{"ID" : "135", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "69"},
	{"ID" : "136", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.copy_matrxStrm_4_U0", "Parent" : "67", "Child" : ["137"],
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
		"StartSource" : "68",
		"StartFifo" : "start_for_copy_matrxStrm_4_U0_U",
		"Port" : [
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["68"], "DependentChan" : "252", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["138"], "DependentChan" : "254", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["195"], "DependentChan" : "255", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm3_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_113_1_VITIS_LOOP_114_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "137", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.copy_matrxStrm_4_U0.flow_control_loop_pipe_U", "Parent" : "136"},
	{"ID" : "138", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0", "Parent" : "67", "Child" : ["139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "159", "161", "193"],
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
		"StartSource" : "68",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["68"], "DependentChan" : "253", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "157", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["136"], "DependentChan" : "254", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "159", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "193", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "139", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_re_U", "Parent" : "138"},
	{"ID" : "140", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_re_1_U", "Parent" : "138"},
	{"ID" : "141", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_re_2_U", "Parent" : "138"},
	{"ID" : "142", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_re_3_U", "Parent" : "138"},
	{"ID" : "143", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_im_U", "Parent" : "138"},
	{"ID" : "144", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_im_1_U", "Parent" : "138"},
	{"ID" : "145", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_im_2_U", "Parent" : "138"},
	{"ID" : "146", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.A_im_3_U", "Parent" : "138"},
	{"ID" : "147", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_re_U", "Parent" : "138"},
	{"ID" : "148", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_re_1_U", "Parent" : "138"},
	{"ID" : "149", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_re_2_U", "Parent" : "138"},
	{"ID" : "150", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_re_3_U", "Parent" : "138"},
	{"ID" : "151", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_im_U", "Parent" : "138"},
	{"ID" : "152", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_im_1_U", "Parent" : "138"},
	{"ID" : "153", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_im_2_U", "Parent" : "138"},
	{"ID" : "154", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.B_im_3_U", "Parent" : "138"},
	{"ID" : "155", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.C_re_U", "Parent" : "138"},
	{"ID" : "156", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.C_im_U", "Parent" : "138"},
	{"ID" : "157", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "138", "Child" : ["158"],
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
	{"ID" : "158", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "157"},
	{"ID" : "159", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "138", "Child" : ["160"],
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
	{"ID" : "160", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "159"},
	{"ID" : "161", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "138", "Child" : ["162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192"],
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
	{"ID" : "162", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U378", "Parent" : "161"},
	{"ID" : "163", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U379", "Parent" : "161"},
	{"ID" : "164", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U380", "Parent" : "161"},
	{"ID" : "165", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U381", "Parent" : "161"},
	{"ID" : "166", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U382", "Parent" : "161"},
	{"ID" : "167", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U383", "Parent" : "161"},
	{"ID" : "168", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U384", "Parent" : "161"},
	{"ID" : "169", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U385", "Parent" : "161"},
	{"ID" : "170", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U386", "Parent" : "161"},
	{"ID" : "171", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U387", "Parent" : "161"},
	{"ID" : "172", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U388", "Parent" : "161"},
	{"ID" : "173", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U389", "Parent" : "161"},
	{"ID" : "174", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U390", "Parent" : "161"},
	{"ID" : "175", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U391", "Parent" : "161"},
	{"ID" : "176", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U392", "Parent" : "161"},
	{"ID" : "177", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U393", "Parent" : "161"},
	{"ID" : "178", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U394", "Parent" : "161"},
	{"ID" : "179", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U395", "Parent" : "161"},
	{"ID" : "180", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U396", "Parent" : "161"},
	{"ID" : "181", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U397", "Parent" : "161"},
	{"ID" : "182", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U398", "Parent" : "161"},
	{"ID" : "183", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U399", "Parent" : "161"},
	{"ID" : "184", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U400", "Parent" : "161"},
	{"ID" : "185", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U401", "Parent" : "161"},
	{"ID" : "186", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U402", "Parent" : "161"},
	{"ID" : "187", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U403", "Parent" : "161"},
	{"ID" : "188", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U404", "Parent" : "161"},
	{"ID" : "189", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U405", "Parent" : "161"},
	{"ID" : "190", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U406", "Parent" : "161"},
	{"ID" : "191", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U407", "Parent" : "161"},
	{"ID" : "192", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "161"},
	{"ID" : "193", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "138", "Child" : ["194"],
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
	{"ID" : "194", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "193"},
	{"ID" : "195", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0", "Parent" : "67", "Child" : ["196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "216", "218", "250"],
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
		"StartSource" : "136",
		"StartFifo" : "start_for_matrixMultiply_1_U0_U",
		"Port" : [
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "214", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixUinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["136"], "DependentChan" : "255", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "216", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm3", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "250", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixUoutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "196", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_re_U", "Parent" : "195"},
	{"ID" : "197", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_re_1_U", "Parent" : "195"},
	{"ID" : "198", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_re_2_U", "Parent" : "195"},
	{"ID" : "199", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_re_3_U", "Parent" : "195"},
	{"ID" : "200", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_im_U", "Parent" : "195"},
	{"ID" : "201", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_im_1_U", "Parent" : "195"},
	{"ID" : "202", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_im_2_U", "Parent" : "195"},
	{"ID" : "203", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.A_im_3_U", "Parent" : "195"},
	{"ID" : "204", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_re_U", "Parent" : "195"},
	{"ID" : "205", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_re_1_U", "Parent" : "195"},
	{"ID" : "206", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_re_2_U", "Parent" : "195"},
	{"ID" : "207", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_re_3_U", "Parent" : "195"},
	{"ID" : "208", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_im_U", "Parent" : "195"},
	{"ID" : "209", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_im_1_U", "Parent" : "195"},
	{"ID" : "210", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_im_2_U", "Parent" : "195"},
	{"ID" : "211", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.B_im_3_U", "Parent" : "195"},
	{"ID" : "212", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.C_re_U", "Parent" : "195"},
	{"ID" : "213", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.C_im_U", "Parent" : "195"},
	{"ID" : "214", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "195", "Child" : ["215"],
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
	{"ID" : "215", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "214"},
	{"ID" : "216", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "195", "Child" : ["217"],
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
	{"ID" : "217", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "216"},
	{"ID" : "218", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "195", "Child" : ["219", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249"],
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
	{"ID" : "219", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U378", "Parent" : "218"},
	{"ID" : "220", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U379", "Parent" : "218"},
	{"ID" : "221", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U380", "Parent" : "218"},
	{"ID" : "222", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U381", "Parent" : "218"},
	{"ID" : "223", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U382", "Parent" : "218"},
	{"ID" : "224", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U383", "Parent" : "218"},
	{"ID" : "225", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U384", "Parent" : "218"},
	{"ID" : "226", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U385", "Parent" : "218"},
	{"ID" : "227", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U386", "Parent" : "218"},
	{"ID" : "228", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U387", "Parent" : "218"},
	{"ID" : "229", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U388", "Parent" : "218"},
	{"ID" : "230", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U389", "Parent" : "218"},
	{"ID" : "231", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U390", "Parent" : "218"},
	{"ID" : "232", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U391", "Parent" : "218"},
	{"ID" : "233", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U392", "Parent" : "218"},
	{"ID" : "234", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U393", "Parent" : "218"},
	{"ID" : "235", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U394", "Parent" : "218"},
	{"ID" : "236", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U395", "Parent" : "218"},
	{"ID" : "237", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U396", "Parent" : "218"},
	{"ID" : "238", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U397", "Parent" : "218"},
	{"ID" : "239", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U398", "Parent" : "218"},
	{"ID" : "240", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U399", "Parent" : "218"},
	{"ID" : "241", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U400", "Parent" : "218"},
	{"ID" : "242", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U401", "Parent" : "218"},
	{"ID" : "243", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U402", "Parent" : "218"},
	{"ID" : "244", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U403", "Parent" : "218"},
	{"ID" : "245", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U404", "Parent" : "218"},
	{"ID" : "246", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U405", "Parent" : "218"},
	{"ID" : "247", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U406", "Parent" : "218"},
	{"ID" : "248", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U407", "Parent" : "218"},
	{"ID" : "249", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "218"},
	{"ID" : "250", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "195", "Child" : ["251"],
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
	{"ID" : "251", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "250"},
	{"ID" : "252", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixQStrm1_U", "Parent" : "67"},
	{"ID" : "253", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixRStrm_U", "Parent" : "67"},
	{"ID" : "254", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixQStrm2_U", "Parent" : "67"},
	{"ID" : "255", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.matrixQStrm3_U", "Parent" : "67"},
	{"ID" : "256", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.start_for_copy_matrxStrm_4_U0_U", "Parent" : "67"},
	{"ID" : "257", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.start_for_matrixMultiply_U0_U", "Parent" : "67"},
	{"ID" : "258", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_single_iteration_4_s_fu_100.start_for_matrixMultiply_1_U0_U", "Parent" : "67"},
	{"ID" : "259", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_207_7_VITIS_LOOP_208_8_fu_116", "Parent" : "62", "Child" : ["260"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_207_7_VITIS_LOOP_208_8",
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
			{"Name" : "VITIS_LOOP_207_7_VITIS_LOOP_208_8", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "260", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_207_7_VITIS_LOOP_208_8_fu_116.flow_control_loop_pipe_sequential_init_U", "Parent" : "259"},
	{"ID" : "261", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_198_5_VITIS_LOOP_199_6_fu_126", "Parent" : "62", "Child" : ["262"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_198_5_VITIS_LOOP_199_6",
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
			{"Name" : "VITIS_LOOP_198_5_VITIS_LOOP_199_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "262", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_198_5_VITIS_LOOP_199_6_fu_126.flow_control_loop_pipe_sequential_init_U", "Parent" : "261"},
	{"ID" : "263", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.matrixTinStrm_fifo_U", "Parent" : "62"},
	{"ID" : "264", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.matrixToutStrm_fifo_U", "Parent" : "62"},
	{"ID" : "265", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.matrixUinStrm_fifo_U", "Parent" : "62"},
	{"ID" : "266", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_default_qr_iteration_traits_U0.matrixUoutStrm_fifo_U", "Parent" : "62"},
	{"ID" : "267", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0", "Parent" : "0", "Child" : ["268", "269", "270", "271", "272", "273", "276", "297", "318", "339", "342", "344", "346", "348", "350", "352", "355", "356", "357", "358", "359", "360", "361", "362", "363", "364", "365", "366", "367", "368"],
		"CDFG" : "mdl_4_default_mdl_traits_s",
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
		"StartSource" : "62",
		"StartFifo" : "start_for_mdl_4_default_mdl_traits_U0_U",
		"Port" : [
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["62"], "DependentChan" : "737", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "273", "SubInstance" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_47_1_fu_319", "Port" : "vectorCovarianceEigvalsStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "297", "SubInstance" : "grp_pow_generic_float_s_fu_350", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "276", "SubInstance" : "grp_pow_generic_float_s_fu_327", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "318", "SubInstance" : "grp_pow_generic_float_s_fu_371", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "297", "SubInstance" : "grp_pow_generic_float_s_fu_350", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "276", "SubInstance" : "grp_pow_generic_float_s_fu_327", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "318", "SubInstance" : "grp_pow_generic_float_s_fu_371", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "297", "SubInstance" : "grp_pow_generic_float_s_fu_350", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "276", "SubInstance" : "grp_pow_generic_float_s_fu_327", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "318", "SubInstance" : "grp_pow_generic_float_s_fu_371", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "297", "SubInstance" : "grp_pow_generic_float_s_fu_350", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "276", "SubInstance" : "grp_pow_generic_float_s_fu_327", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "318", "SubInstance" : "grp_pow_generic_float_s_fu_371", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "297", "SubInstance" : "grp_pow_generic_float_s_fu_350", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "276", "SubInstance" : "grp_pow_generic_float_s_fu_327", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "318", "SubInstance" : "grp_pow_generic_float_s_fu_371", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "297", "SubInstance" : "grp_pow_generic_float_s_fu_350", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "276", "SubInstance" : "grp_pow_generic_float_s_fu_327", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "318", "SubInstance" : "grp_pow_generic_float_s_fu_371", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "297", "SubInstance" : "grp_pow_generic_float_s_fu_350", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "276", "SubInstance" : "grp_pow_generic_float_s_fu_327", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"},
					{"ID" : "318", "SubInstance" : "grp_pow_generic_float_s_fu_371", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "10", "Inst_end_state" : "17"}]}]},
	{"ID" : "268", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.eigvals_U", "Parent" : "267"},
	{"ID" : "269", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.noise_eigvals_0_U", "Parent" : "267"},
	{"ID" : "270", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.noise_eigvals_1_U", "Parent" : "267"},
	{"ID" : "271", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.noise_eigvals_2_U", "Parent" : "267"},
	{"ID" : "272", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.mdl_costs_U", "Parent" : "267"},
	{"ID" : "273", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_47_1_fu_319", "Parent" : "267", "Child" : ["274", "275"],
		"CDFG" : "mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_47_1",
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
			{"Name" : "VITIS_LOOP_47_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "274", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_47_1_fu_319.fcmp_32ns_32ns_1_1_no_dsp_1_U486", "Parent" : "273"},
	{"ID" : "275", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_47_1_fu_319.flow_control_loop_pipe_sequential_init_U", "Parent" : "273"},
	{"ID" : "276", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327", "Parent" : "267", "Child" : ["277", "278", "279", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "292", "293", "294", "295", "296"],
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
	{"ID" : "277", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "276"},
	{"ID" : "278", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "276"},
	{"ID" : "279", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "276"},
	{"ID" : "280", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "276"},
	{"ID" : "281", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "276"},
	{"ID" : "282", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "276"},
	{"ID" : "283", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "276"},
	{"ID" : "284", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_6ns_41ns_47_1_0_U495", "Parent" : "276"},
	{"ID" : "285", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_6ns_44ns_50_1_0_U496", "Parent" : "276"},
	{"ID" : "286", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_9s_45ns_52_1_0_U497", "Parent" : "276"},
	{"ID" : "287", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_10s_36s_36_1_0_U498", "Parent" : "276"},
	{"ID" : "288", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_23ns_23ns_46_1_0_U499", "Parent" : "276"},
	{"ID" : "289", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_42s_25s_66_1_0_U500", "Parent" : "276"},
	{"ID" : "290", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_25ns_6ns_31_1_0_U501", "Parent" : "276"},
	{"ID" : "291", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_39ns_4ns_43_1_0_U502", "Parent" : "276"},
	{"ID" : "292", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.sparsemux_7_2_1_1_0_U503", "Parent" : "276"},
	{"ID" : "293", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.sparsemux_7_2_1_1_0_U504", "Parent" : "276"},
	{"ID" : "294", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mul_18ns_18ns_36_1_0_U505", "Parent" : "276"},
	{"ID" : "295", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.sparsemux_19_8_32_1_0_U506", "Parent" : "276"},
	{"ID" : "296", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_327.mac_muladd_13s_12ns_16s_25_4_0_U507", "Parent" : "276"},
	{"ID" : "297", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350", "Parent" : "267", "Child" : ["298", "299", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317"],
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
	{"ID" : "298", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "297"},
	{"ID" : "299", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "297"},
	{"ID" : "300", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "297"},
	{"ID" : "301", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "297"},
	{"ID" : "302", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "297"},
	{"ID" : "303", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "297"},
	{"ID" : "304", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "297"},
	{"ID" : "305", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_6ns_41ns_47_1_0_U495", "Parent" : "297"},
	{"ID" : "306", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_6ns_44ns_50_1_0_U496", "Parent" : "297"},
	{"ID" : "307", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_9s_45ns_52_1_0_U497", "Parent" : "297"},
	{"ID" : "308", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_10s_36s_36_1_0_U498", "Parent" : "297"},
	{"ID" : "309", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_23ns_23ns_46_1_0_U499", "Parent" : "297"},
	{"ID" : "310", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_42s_25s_66_1_0_U500", "Parent" : "297"},
	{"ID" : "311", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_25ns_6ns_31_1_0_U501", "Parent" : "297"},
	{"ID" : "312", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_39ns_4ns_43_1_0_U502", "Parent" : "297"},
	{"ID" : "313", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.sparsemux_7_2_1_1_0_U503", "Parent" : "297"},
	{"ID" : "314", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.sparsemux_7_2_1_1_0_U504", "Parent" : "297"},
	{"ID" : "315", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mul_18ns_18ns_36_1_0_U505", "Parent" : "297"},
	{"ID" : "316", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.sparsemux_19_8_32_1_0_U506", "Parent" : "297"},
	{"ID" : "317", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_350.mac_muladd_13s_12ns_16s_25_4_0_U507", "Parent" : "297"},
	{"ID" : "318", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371", "Parent" : "267", "Child" : ["319", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "337", "338"],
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
	{"ID" : "319", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "318"},
	{"ID" : "320", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "318"},
	{"ID" : "321", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "318"},
	{"ID" : "322", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "318"},
	{"ID" : "323", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "318"},
	{"ID" : "324", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "318"},
	{"ID" : "325", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "318"},
	{"ID" : "326", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_6ns_41ns_47_1_0_U495", "Parent" : "318"},
	{"ID" : "327", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_6ns_44ns_50_1_0_U496", "Parent" : "318"},
	{"ID" : "328", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_9s_45ns_52_1_0_U497", "Parent" : "318"},
	{"ID" : "329", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_10s_36s_36_1_0_U498", "Parent" : "318"},
	{"ID" : "330", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_23ns_23ns_46_1_0_U499", "Parent" : "318"},
	{"ID" : "331", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_42s_25s_66_1_0_U500", "Parent" : "318"},
	{"ID" : "332", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_25ns_6ns_31_1_0_U501", "Parent" : "318"},
	{"ID" : "333", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_39ns_4ns_43_1_0_U502", "Parent" : "318"},
	{"ID" : "334", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.sparsemux_7_2_1_1_0_U503", "Parent" : "318"},
	{"ID" : "335", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.sparsemux_7_2_1_1_0_U504", "Parent" : "318"},
	{"ID" : "336", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mul_18ns_18ns_36_1_0_U505", "Parent" : "318"},
	{"ID" : "337", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.sparsemux_19_8_32_1_0_U506", "Parent" : "318"},
	{"ID" : "338", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_pow_generic_float_s_fu_371.mac_muladd_13s_12ns_16s_25_4_0_U507", "Parent" : "318"},
	{"ID" : "339", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_1_fu_392", "Parent" : "267", "Child" : ["340", "341"],
		"CDFG" : "mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_1",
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
	{"ID" : "340", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_1_fu_392.fadd_32ns_32ns_32_2_full_dsp_1_U489", "Parent" : "339"},
	{"ID" : "341", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_1_fu_392.flow_control_loop_pipe_sequential_init_U", "Parent" : "339"},
	{"ID" : "342", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_16_fu_398", "Parent" : "267", "Child" : ["343"],
		"CDFG" : "mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_16",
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
	{"ID" : "343", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_16_fu_398.flow_control_loop_pipe_sequential_init_U", "Parent" : "342"},
	{"ID" : "344", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_18_fu_404", "Parent" : "267", "Child" : ["345"],
		"CDFG" : "mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_18",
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
	{"ID" : "345", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_18_fu_404.flow_control_loop_pipe_sequential_init_U", "Parent" : "344"},
	{"ID" : "346", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_1_fu_410", "Parent" : "267", "Child" : ["347"],
		"CDFG" : "mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_1",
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
	{"ID" : "347", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_1_fu_410.flow_control_loop_pipe_sequential_init_U", "Parent" : "346"},
	{"ID" : "348", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_17_fu_416", "Parent" : "267", "Child" : ["349"],
		"CDFG" : "mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_17",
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
	{"ID" : "349", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_17_fu_416.flow_control_loop_pipe_sequential_init_U", "Parent" : "348"},
	{"ID" : "350", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_19_fu_422", "Parent" : "267", "Child" : ["351"],
		"CDFG" : "mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_19",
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
	{"ID" : "351", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_19_fu_422.flow_control_loop_pipe_sequential_init_U", "Parent" : "350"},
	{"ID" : "352", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_28_1_fu_428", "Parent" : "267", "Child" : ["353", "354"],
		"CDFG" : "mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_28_1",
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
	{"ID" : "353", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_28_1_fu_428.fcmp_32ns_32ns_1_1_no_dsp_1_U542", "Parent" : "352"},
	{"ID" : "354", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_28_1_fu_428.flow_control_loop_pipe_sequential_init_U", "Parent" : "352"},
	{"ID" : "355", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fadd_32ns_32ns_32_2_full_dsp_1_U545", "Parent" : "267"},
	{"ID" : "356", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fadd_32ns_32ns_32_2_full_dsp_1_U546", "Parent" : "267"},
	{"ID" : "357", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fmul_32ns_32ns_32_2_max_dsp_1_U547", "Parent" : "267"},
	{"ID" : "358", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fmul_32ns_32ns_32_2_max_dsp_1_U548", "Parent" : "267"},
	{"ID" : "359", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fmul_32ns_32ns_32_2_max_dsp_1_U549", "Parent" : "267"},
	{"ID" : "360", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U550", "Parent" : "267"},
	{"ID" : "361", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U551", "Parent" : "267"},
	{"ID" : "362", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U552", "Parent" : "267"},
	{"ID" : "363", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fptrunc_64ns_32_1_no_dsp_1_U553", "Parent" : "267"},
	{"ID" : "364", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.fpext_32ns_64_1_no_dsp_1_U554", "Parent" : "267"},
	{"ID" : "365", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.flog_32ns_32ns_32_3_full_dsp_1_U555", "Parent" : "267"},
	{"ID" : "366", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.flog_32ns_32ns_32_3_full_dsp_1_U556", "Parent" : "267"},
	{"ID" : "367", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.flog_32ns_32ns_32_3_full_dsp_1_U557", "Parent" : "267"},
	{"ID" : "368", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.mdl_4_default_mdl_traits_U0.dadd_64ns_64ns_64_2_full_dsp_1_U558", "Parent" : "267"},
	{"ID" : "369", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.esprit_4_Block_entry_split_split_split_split_split_proc_U0", "Parent" : "0",
		"CDFG" : "esprit_4_Block_entry_split_split_split_split_split_proc",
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
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["267"], "DependentChan" : "739", "DependentChanDepth" : "2", "DependentChanType" : "1"}]},
	{"ID" : "370", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0", "Parent" : "0", "Child" : ["371", "372", "373", "374", "375", "376", "377", "379", "381"],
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
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["369"], "DependentChan" : "741", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["62"], "DependentChan" : "738", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "377", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60", "Port" : "matrixCovarianceEigvecsStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["383"], "DependentChan" : "742", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "381", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Port" : "matrixTempLeastSquaresAStrm", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["386","515"], "DependentChan" : "743", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "381", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Port" : "matrixLeastSquaresBStrm", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}]},
	{"ID" : "371", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.matrixEigvecs_re_U", "Parent" : "370"},
	{"ID" : "372", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.matrixEigvecs_im_U", "Parent" : "370"},
	{"ID" : "373", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.matrixA_re_U", "Parent" : "370"},
	{"ID" : "374", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.matrixA_im_U", "Parent" : "370"},
	{"ID" : "375", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.matrixB_re_U", "Parent" : "370"},
	{"ID" : "376", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.matrixB_im_U", "Parent" : "370"},
	{"ID" : "377", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60", "Parent" : "370", "Child" : ["378"],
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
	{"ID" : "378", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60.flow_control_loop_pipe_sequential_init_U", "Parent" : "377"},
	{"ID" : "379", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68", "Parent" : "370", "Child" : ["380"],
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
	{"ID" : "380", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68.flow_control_loop_pipe_sequential_init_U", "Parent" : "379"},
	{"ID" : "381", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Parent" : "370", "Child" : ["382"],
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
	{"ID" : "382", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.flow_control_loop_pipe_sequential_init_U", "Parent" : "381"},
	{"ID" : "383", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.diagonal_loading_3_U0", "Parent" : "0", "Child" : ["384", "385"],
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
		"StartSource" : "370",
		"StartFifo" : "start_for_diagonal_loading_3_U0_U",
		"Port" : [
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["370"], "DependentChan" : "742", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixTempLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["386","387","388"], "DependentChan" : "744", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_10_1_VITIS_LOOP_11_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "384", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.diagonal_loading_3_U0.fadd_32ns_32ns_32_2_full_dsp_1_U590", "Parent" : "383"},
	{"ID" : "385", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.diagonal_loading_3_U0.flow_control_loop_pipe_U", "Parent" : "383"},
	{"ID" : "386", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0", "Parent" : "0", "Child" : ["387", "515", "560", "561"],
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
		"StartSource" : "370",
		"StartFifo" : "start_for_least_squares_3_U0_U",
		"InputProcess" : [
			{"ID" : "387", "Name" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0"}],
		"OutputProcess" : [
			{"ID" : "515", "Name" : "matrixMultiply_4_U0"}],
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["383"], "DependentChan" : "744", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "387", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "matrixLeastSquaresAStrm"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["370"], "DependentChan" : "743", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "515", "SubInstance" : "matrixMultiply_4_U0", "Port" : "matrixLeastSquaresBStrm"}]},
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["562"], "DependentChan" : "745", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "515", "SubInstance" : "matrixMultiply_4_U0", "Port" : "matrixPsiStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "387", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "387", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "387", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "387", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "387", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Parent" : "386", "Child" : ["388", "456", "485", "510", "511", "512", "513", "514"],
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
			{"ID" : "388", "Name" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0"}],
		"OutputProcess" : [
			{"ID" : "485", "Name" : "matrixMultiply_2_U0"}],
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["383"], "DependentChan" : "744", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "matrixLeastSquaresAStrm"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["515"], "DependentChan" : "560", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "485", "SubInstance" : "matrixMultiply_2_U0", "Port" : "matrixInverseAStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "388", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "388", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Parent" : "387", "Child" : ["389"],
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
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["383"], "DependentChan" : "744", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixLeastSquaresAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["485"], "DependentChan" : "510", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["456"], "DependentChan" : "511", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "389", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "389", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Parent" : "388", "Child" : ["390", "391", "392", "393", "394", "395", "397", "430", "439", "441", "442", "443", "444", "445", "446", "447", "448", "449", "450", "451", "452", "453", "454", "455"],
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
					{"ID" : "395", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236", "Port" : "matrixLeastSquaresAStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "439", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "439", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "397", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "397", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "397", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "390", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_U", "Parent" : "389"},
	{"ID" : "391", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "389"},
	{"ID" : "392", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "389"},
	{"ID" : "393", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "389"},
	{"ID" : "394", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "389"},
	{"ID" : "395", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236", "Parent" : "389", "Child" : ["396"],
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
	{"ID" : "396", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.flow_control_loop_pipe_sequential_init_U", "Parent" : "395"},
	{"ID" : "397", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Parent" : "389", "Child" : ["398", "399", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429"],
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
			{"Name" : "sext_ln762", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "398", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_U", "Parent" : "397"},
	{"ID" : "399", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_U", "Parent" : "397"},
	{"ID" : "400", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_U", "Parent" : "397"},
	{"ID" : "401", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U608", "Parent" : "397"},
	{"ID" : "402", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U609", "Parent" : "397"},
	{"ID" : "403", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U610", "Parent" : "397"},
	{"ID" : "404", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U611", "Parent" : "397"},
	{"ID" : "405", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U612", "Parent" : "397"},
	{"ID" : "406", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U613", "Parent" : "397"},
	{"ID" : "407", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U614", "Parent" : "397"},
	{"ID" : "408", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U615", "Parent" : "397"},
	{"ID" : "409", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U616", "Parent" : "397"},
	{"ID" : "410", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U617", "Parent" : "397"},
	{"ID" : "411", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U618", "Parent" : "397"},
	{"ID" : "412", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U619", "Parent" : "397"},
	{"ID" : "413", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U620", "Parent" : "397"},
	{"ID" : "414", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U621", "Parent" : "397"},
	{"ID" : "415", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U622", "Parent" : "397"},
	{"ID" : "416", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U623", "Parent" : "397"},
	{"ID" : "417", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U624", "Parent" : "397"},
	{"ID" : "418", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fsqrt_32ns_32ns_32_4_no_dsp_1_U625", "Parent" : "397"},
	{"ID" : "419", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.sparsemux_7_2_32_1_1_U626", "Parent" : "397"},
	{"ID" : "420", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.flow_control_loop_pipe_sequential_init_U", "Parent" : "397"},
	{"ID" : "421", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.frp_pipeline_valid_U", "Parent" : "397"},
	{"ID" : "422", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_0_U", "Parent" : "397"},
	{"ID" : "423", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_1_U", "Parent" : "397"},
	{"ID" : "424", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_2_U", "Parent" : "397"},
	{"ID" : "425", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_3_U", "Parent" : "397"},
	{"ID" : "426", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_4_U", "Parent" : "397"},
	{"ID" : "427", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_1_U", "Parent" : "397"},
	{"ID" : "428", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_2_U", "Parent" : "397"},
	{"ID" : "429", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_U", "Parent" : "397"},
	{"ID" : "430", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273", "Parent" : "389", "Child" : ["431", "432", "433", "434", "435", "436", "437", "438"],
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
			{"Name" : "mul_ln819", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "mul_ln819_1", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "431", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fadd_32ns_32ns_32_2_full_dsp_1_U647", "Parent" : "430"},
	{"ID" : "432", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.faddfsub_32ns_32ns_32_2_full_dsp_1_U648", "Parent" : "430"},
	{"ID" : "433", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fadd_32ns_32ns_32_2_full_dsp_1_U649", "Parent" : "430"},
	{"ID" : "434", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U654", "Parent" : "430"},
	{"ID" : "435", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U655", "Parent" : "430"},
	{"ID" : "436", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U656", "Parent" : "430"},
	{"ID" : "437", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U657", "Parent" : "430"},
	{"ID" : "438", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "430"},
	{"ID" : "439", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Parent" : "389", "Child" : ["440"],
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
			{"Name" : "mul_ln833", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "440", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295.flow_control_loop_pipe_sequential_init_U", "Parent" : "439"},
	{"ID" : "441", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U682", "Parent" : "389"},
	{"ID" : "442", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U683", "Parent" : "389"},
	{"ID" : "443", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U684", "Parent" : "389"},
	{"ID" : "444", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U685", "Parent" : "389"},
	{"ID" : "445", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U686", "Parent" : "389"},
	{"ID" : "446", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U687", "Parent" : "389"},
	{"ID" : "447", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U688", "Parent" : "389"},
	{"ID" : "448", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "389"},
	{"ID" : "449", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "389"},
	{"ID" : "450", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "389"},
	{"ID" : "451", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "389"},
	{"ID" : "452", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "389"},
	{"ID" : "453", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "389"},
	{"ID" : "454", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "389"},
	{"ID" : "455", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "389"},
	{"ID" : "456", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0", "Parent" : "387", "Child" : ["457", "458", "459", "460", "461", "463", "483"],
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
		"StartSource" : "388",
		"StartFifo" : "start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["388"], "DependentChan" : "511", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "461", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["485"], "DependentChan" : "512", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "483", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Port" : "matrixInverseRStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "457", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.A_re_U", "Parent" : "456"},
	{"ID" : "458", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.A_im_U", "Parent" : "456"},
	{"ID" : "459", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.B_re_U", "Parent" : "456"},
	{"ID" : "460", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.B_im_U", "Parent" : "456"},
	{"ID" : "461", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Parent" : "456", "Child" : ["462"],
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
	{"ID" : "462", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40.flow_control_loop_pipe_sequential_init_U", "Parent" : "461"},
	{"ID" : "463", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50", "Parent" : "456", "Child" : ["464", "465", "466", "469"],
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
					{"ID" : "466", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110", "Port" : "A_re", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "469", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Port" : "B_re", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "469", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Port" : "B_im", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}],
		"Loop" : [
			{"Name" : "a_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state3"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "a_col_b_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state5"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "464", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_re_U", "Parent" : "463"},
	{"ID" : "465", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_im_U", "Parent" : "463"},
	{"ID" : "466", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110", "Parent" : "463", "Child" : ["467", "468"],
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
	{"ID" : "467", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110.fdiv_32ns_32ns_32_5_no_dsp_1_U708", "Parent" : "466"},
	{"ID" : "468", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110.flow_control_loop_pipe_sequential_init_U", "Parent" : "466"},
	{"ID" : "469", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Parent" : "463", "Child" : ["470", "471", "472", "473", "474", "475", "476", "477", "478", "479", "480", "481", "482"],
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
	{"ID" : "470", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.column_multiplier_im_U", "Parent" : "469"},
	{"ID" : "471", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.column_multiplier_re_U", "Parent" : "469"},
	{"ID" : "472", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.row_sum_im_U", "Parent" : "469"},
	{"ID" : "473", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.row_sum_re_U", "Parent" : "469"},
	{"ID" : "474", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fsub_32ns_32ns_32_2_full_dsp_1_U712", "Parent" : "469"},
	{"ID" : "475", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_2_full_dsp_1_U713", "Parent" : "469"},
	{"ID" : "476", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_2_full_dsp_1_U714", "Parent" : "469"},
	{"ID" : "477", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_2_full_dsp_1_U715", "Parent" : "469"},
	{"ID" : "478", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_2_max_dsp_1_U716", "Parent" : "469"},
	{"ID" : "479", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_2_max_dsp_1_U717", "Parent" : "469"},
	{"ID" : "480", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_2_max_dsp_1_U718", "Parent" : "469"},
	{"ID" : "481", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_2_max_dsp_1_U719", "Parent" : "469"},
	{"ID" : "482", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "469"},
	{"ID" : "483", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Parent" : "456", "Child" : ["484"],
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
	{"ID" : "484", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58.flow_control_loop_pipe_sequential_init_U", "Parent" : "483"},
	{"ID" : "485", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0", "Parent" : "387", "Child" : ["486", "487", "488", "489", "490", "491", "492", "494", "496", "508"],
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
		"StartSource" : "388",
		"StartFifo" : "start_for_matrixMultiply_2_U0_U",
		"Port" : [
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["456"], "DependentChan" : "512", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "492", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Port" : "matrixInverseRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["388"], "DependentChan" : "510", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "494", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["515"], "DependentChan" : "560", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "508", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Port" : "matrixInverseAStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "486", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.A_re_U", "Parent" : "485"},
	{"ID" : "487", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.A_im_U", "Parent" : "485"},
	{"ID" : "488", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.B_re_U", "Parent" : "485"},
	{"ID" : "489", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.B_im_U", "Parent" : "485"},
	{"ID" : "490", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.C_re_U", "Parent" : "485"},
	{"ID" : "491", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.C_im_U", "Parent" : "485"},
	{"ID" : "492", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Parent" : "485", "Child" : ["493"],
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
	{"ID" : "493", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52.flow_control_loop_pipe_sequential_init_U", "Parent" : "492"},
	{"ID" : "494", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Parent" : "485", "Child" : ["495"],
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
	{"ID" : "495", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "494"},
	{"ID" : "496", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70", "Parent" : "485", "Child" : ["497", "498", "499", "500", "501", "502", "503", "504", "505", "506", "507"],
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
	{"ID" : "497", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_re_U", "Parent" : "496"},
	{"ID" : "498", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_im_U", "Parent" : "496"},
	{"ID" : "499", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fsub_32ns_32ns_32_2_full_dsp_1_U752", "Parent" : "496"},
	{"ID" : "500", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U753", "Parent" : "496"},
	{"ID" : "501", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U754", "Parent" : "496"},
	{"ID" : "502", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_2_full_dsp_1_U755", "Parent" : "496"},
	{"ID" : "503", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U756", "Parent" : "496"},
	{"ID" : "504", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U757", "Parent" : "496"},
	{"ID" : "505", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U758", "Parent" : "496"},
	{"ID" : "506", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_2_max_dsp_1_U759", "Parent" : "496"},
	{"ID" : "507", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.flow_control_loop_pipe_sequential_init_U", "Parent" : "496"},
	{"ID" : "508", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Parent" : "485", "Child" : ["509"],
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
	{"ID" : "509", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.flow_control_loop_pipe_sequential_init_U", "Parent" : "508"},
	{"ID" : "510", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U", "Parent" : "387"},
	{"ID" : "511", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U", "Parent" : "387"},
	{"ID" : "512", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U", "Parent" : "387"},
	{"ID" : "513", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U", "Parent" : "387"},
	{"ID" : "514", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U", "Parent" : "387"},
	{"ID" : "515", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0", "Parent" : "386", "Child" : ["516", "517", "518", "519", "520", "521", "522", "523", "524", "525", "526", "527", "528", "529", "530", "532", "534", "558"],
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
		"StartSource" : "387",
		"StartFifo" : "start_for_matrixMultiply_4_U0_U",
		"Port" : [
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["387","485"], "DependentChan" : "560", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "530", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Port" : "matrixInverseAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["370"], "DependentChan" : "743", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "532", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Port" : "matrixLeastSquaresBStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["562"], "DependentChan" : "745", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "558", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Port" : "matrixPsiStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "516", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.A_re_U", "Parent" : "515"},
	{"ID" : "517", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.A_re_1_U", "Parent" : "515"},
	{"ID" : "518", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.A_re_2_U", "Parent" : "515"},
	{"ID" : "519", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.A_im_U", "Parent" : "515"},
	{"ID" : "520", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.A_im_1_U", "Parent" : "515"},
	{"ID" : "521", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.A_im_2_U", "Parent" : "515"},
	{"ID" : "522", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.B_re_U", "Parent" : "515"},
	{"ID" : "523", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.B_re_1_U", "Parent" : "515"},
	{"ID" : "524", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.B_re_2_U", "Parent" : "515"},
	{"ID" : "525", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.B_im_U", "Parent" : "515"},
	{"ID" : "526", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.B_im_1_U", "Parent" : "515"},
	{"ID" : "527", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.B_im_2_U", "Parent" : "515"},
	{"ID" : "528", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.C_re_U", "Parent" : "515"},
	{"ID" : "529", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.C_im_U", "Parent" : "515"},
	{"ID" : "530", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Parent" : "515", "Child" : ["531"],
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
	{"ID" : "531", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.flow_control_loop_pipe_sequential_init_U", "Parent" : "530"},
	{"ID" : "532", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Parent" : "515", "Child" : ["533"],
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
	{"ID" : "533", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.flow_control_loop_pipe_sequential_init_U", "Parent" : "532"},
	{"ID" : "534", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114", "Parent" : "515", "Child" : ["535", "536", "537", "538", "539", "540", "541", "542", "543", "544", "545", "546", "547", "548", "549", "550", "551", "552", "553", "554", "555", "556", "557"],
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
	{"ID" : "535", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U795", "Parent" : "534"},
	{"ID" : "536", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U796", "Parent" : "534"},
	{"ID" : "537", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U797", "Parent" : "534"},
	{"ID" : "538", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U798", "Parent" : "534"},
	{"ID" : "539", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U799", "Parent" : "534"},
	{"ID" : "540", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U800", "Parent" : "534"},
	{"ID" : "541", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U801", "Parent" : "534"},
	{"ID" : "542", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U802", "Parent" : "534"},
	{"ID" : "543", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U803", "Parent" : "534"},
	{"ID" : "544", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U804", "Parent" : "534"},
	{"ID" : "545", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U805", "Parent" : "534"},
	{"ID" : "546", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U806", "Parent" : "534"},
	{"ID" : "547", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U807", "Parent" : "534"},
	{"ID" : "548", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U808", "Parent" : "534"},
	{"ID" : "549", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U809", "Parent" : "534"},
	{"ID" : "550", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U810", "Parent" : "534"},
	{"ID" : "551", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U811", "Parent" : "534"},
	{"ID" : "552", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U812", "Parent" : "534"},
	{"ID" : "553", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U813", "Parent" : "534"},
	{"ID" : "554", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U814", "Parent" : "534"},
	{"ID" : "555", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U815", "Parent" : "534"},
	{"ID" : "556", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U816", "Parent" : "534"},
	{"ID" : "557", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.flow_control_loop_pipe_sequential_init_U", "Parent" : "534"},
	{"ID" : "558", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Parent" : "515", "Child" : ["559"],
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
	{"ID" : "559", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "558"},
	{"ID" : "560", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.matrixInverseAStrm_U", "Parent" : "386"},
	{"ID" : "561", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.least_squares_3_U0.start_for_matrixMultiply_4_U0_U", "Parent" : "386"},
	{"ID" : "562", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0", "Parent" : "0", "Child" : ["563", "565", "682", "684", "686", "687"],
		"CDFG" : "qr_iteration_3_default_qr_iteration_traits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "30446", "EstimateLatencyMax" : "44126",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "386",
		"StartFifo" : "start_for_qr_iteration_3_default_qr_iteration_traits_U0_U",
		"Port" : [
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["386","515"], "DependentChan" : "745", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "563", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_81_1_VITIS_LOOP_82_2_fu_72", "Port" : "matrixPsiStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["688"], "DependentChan" : "746", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "682", "SubInstance" : "grp_qr_iteration_Pipeline_VITIS_LOOP_99_5_VITIS_LOOP_100_6_fu_93", "Port" : "matrixTempPhiStrm", "Inst_start_state" : "4", "Inst_end_state" : "8"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "565", "SubInstance" : "grp_qr_single_iteration_3_s_fu_79", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "565", "SubInstance" : "grp_qr_single_iteration_3_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "565", "SubInstance" : "grp_qr_single_iteration_3_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "565", "SubInstance" : "grp_qr_single_iteration_3_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "8", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "563", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_81_1_VITIS_LOOP_82_2_fu_72", "Parent" : "562", "Child" : ["564"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_81_1_VITIS_LOOP_82_2",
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
			{"Name" : "VITIS_LOOP_81_1_VITIS_LOOP_82_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "564", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_81_1_VITIS_LOOP_82_2_fu_72.flow_control_loop_pipe_sequential_init_U", "Parent" : "563"},
	{"ID" : "565", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79", "Parent" : "562", "Child" : ["566", "634", "679", "680", "681"],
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
			{"ID" : "566", "Name" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0"}],
		"OutputProcess" : [
			{"ID" : "634", "Name" : "matrixMultiply_3_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "566", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "634", "SubInstance" : "matrixMultiply_3_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "566", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "566", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "566", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "566", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]}]},
	{"ID" : "566", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Parent" : "565", "Child" : ["567"],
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
					{"ID" : "567", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["634"], "DependentChan" : "679", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["634"], "DependentChan" : "680", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "567", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "567", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "566", "Child" : ["568", "569", "570", "571", "572", "573", "575", "608", "617", "619", "620", "621", "622", "623", "624", "625", "626", "627", "628", "629", "630", "631", "632", "633"],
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
					{"ID" : "573", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "617", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "617", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "575", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "575", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "575", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "568", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_2_U", "Parent" : "567"},
	{"ID" : "569", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "567"},
	{"ID" : "570", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "567"},
	{"ID" : "571", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "567"},
	{"ID" : "572", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "567"},
	{"ID" : "573", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Parent" : "567", "Child" : ["574"],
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
	{"ID" : "574", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236.flow_control_loop_pipe_sequential_init_U", "Parent" : "573"},
	{"ID" : "575", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Parent" : "567", "Child" : ["576", "577", "578", "579", "580", "581", "582", "583", "584", "585", "586", "587", "588", "589", "590", "591", "592", "593", "594", "595", "596", "597", "598", "599", "600", "601", "602", "603", "604", "605", "606", "607"],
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
			{"Name" : "sext_ln762", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "576", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2_U", "Parent" : "575"},
	{"ID" : "577", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2_U", "Parent" : "575"},
	{"ID" : "578", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2_U", "Parent" : "575"},
	{"ID" : "579", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U860", "Parent" : "575"},
	{"ID" : "580", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U861", "Parent" : "575"},
	{"ID" : "581", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U862", "Parent" : "575"},
	{"ID" : "582", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U863", "Parent" : "575"},
	{"ID" : "583", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U864", "Parent" : "575"},
	{"ID" : "584", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U865", "Parent" : "575"},
	{"ID" : "585", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_5_no_dsp_1_U866", "Parent" : "575"},
	{"ID" : "586", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U867", "Parent" : "575"},
	{"ID" : "587", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U868", "Parent" : "575"},
	{"ID" : "588", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U869", "Parent" : "575"},
	{"ID" : "589", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U870", "Parent" : "575"},
	{"ID" : "590", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U871", "Parent" : "575"},
	{"ID" : "591", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U872", "Parent" : "575"},
	{"ID" : "592", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U873", "Parent" : "575"},
	{"ID" : "593", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U874", "Parent" : "575"},
	{"ID" : "594", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U875", "Parent" : "575"},
	{"ID" : "595", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_1_no_dsp_1_U876", "Parent" : "575"},
	{"ID" : "596", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fsqrt_32ns_32ns_32_4_no_dsp_1_U877", "Parent" : "575"},
	{"ID" : "597", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.sparsemux_7_2_32_1_1_U878", "Parent" : "575"},
	{"ID" : "598", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.flow_control_loop_pipe_sequential_init_U", "Parent" : "575"},
	{"ID" : "599", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.frp_pipeline_valid_U", "Parent" : "575"},
	{"ID" : "600", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_0_U", "Parent" : "575"},
	{"ID" : "601", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_1_U", "Parent" : "575"},
	{"ID" : "602", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_2_U", "Parent" : "575"},
	{"ID" : "603", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_3_U", "Parent" : "575"},
	{"ID" : "604", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_4_U", "Parent" : "575"},
	{"ID" : "605", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_1_U", "Parent" : "575"},
	{"ID" : "606", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_2_U", "Parent" : "575"},
	{"ID" : "607", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_U", "Parent" : "575"},
	{"ID" : "608", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273", "Parent" : "567", "Child" : ["609", "610", "611", "612", "613", "614", "615", "616"],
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
			{"Name" : "mul_ln819", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "mul_ln819_2", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "609", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_2_full_dsp_1_U896", "Parent" : "608"},
	{"ID" : "610", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.faddfsub_32ns_32ns_32_2_full_dsp_1_U897", "Parent" : "608"},
	{"ID" : "611", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_2_full_dsp_1_U898", "Parent" : "608"},
	{"ID" : "612", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U903", "Parent" : "608"},
	{"ID" : "613", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U904", "Parent" : "608"},
	{"ID" : "614", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U905", "Parent" : "608"},
	{"ID" : "615", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_2_max_dsp_1_U906", "Parent" : "608"},
	{"ID" : "616", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "608"},
	{"ID" : "617", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Parent" : "567", "Child" : ["618"],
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
			{"Name" : "zext_ln826", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mul_ln839", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "618", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.flow_control_loop_pipe_sequential_init_U", "Parent" : "617"},
	{"ID" : "619", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U932", "Parent" : "567"},
	{"ID" : "620", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U933", "Parent" : "567"},
	{"ID" : "621", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U934", "Parent" : "567"},
	{"ID" : "622", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U935", "Parent" : "567"},
	{"ID" : "623", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U936", "Parent" : "567"},
	{"ID" : "624", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U937", "Parent" : "567"},
	{"ID" : "625", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U938", "Parent" : "567"},
	{"ID" : "626", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "567"},
	{"ID" : "627", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "567"},
	{"ID" : "628", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "567"},
	{"ID" : "629", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "567"},
	{"ID" : "630", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "567"},
	{"ID" : "631", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "567"},
	{"ID" : "632", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "567"},
	{"ID" : "633", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "567"},
	{"ID" : "634", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0", "Parent" : "565", "Child" : ["635", "636", "637", "638", "639", "640", "641", "642", "643", "644", "645", "646", "647", "648", "649", "651", "653", "677"],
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
		"StartSource" : "566",
		"StartFifo" : "start_for_matrixMultiply_3_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["566"], "DependentChan" : "680", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "649", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["566"], "DependentChan" : "679", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "651", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "677", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "635", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_re_U", "Parent" : "634"},
	{"ID" : "636", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_re_1_U", "Parent" : "634"},
	{"ID" : "637", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_re_2_U", "Parent" : "634"},
	{"ID" : "638", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_im_U", "Parent" : "634"},
	{"ID" : "639", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_im_1_U", "Parent" : "634"},
	{"ID" : "640", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.A_im_2_U", "Parent" : "634"},
	{"ID" : "641", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_re_U", "Parent" : "634"},
	{"ID" : "642", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_re_1_U", "Parent" : "634"},
	{"ID" : "643", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_re_2_U", "Parent" : "634"},
	{"ID" : "644", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_im_U", "Parent" : "634"},
	{"ID" : "645", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_im_1_U", "Parent" : "634"},
	{"ID" : "646", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.B_im_2_U", "Parent" : "634"},
	{"ID" : "647", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.C_re_U", "Parent" : "634"},
	{"ID" : "648", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.C_im_U", "Parent" : "634"},
	{"ID" : "649", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Parent" : "634", "Child" : ["650"],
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
	{"ID" : "650", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.flow_control_loop_pipe_sequential_init_U", "Parent" : "649"},
	{"ID" : "651", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Parent" : "634", "Child" : ["652"],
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
	{"ID" : "652", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.flow_control_loop_pipe_sequential_init_U", "Parent" : "651"},
	{"ID" : "653", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114", "Parent" : "634", "Child" : ["654", "655", "656", "657", "658", "659", "660", "661", "662", "663", "664", "665", "666", "667", "668", "669", "670", "671", "672", "673", "674", "675", "676"],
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
	{"ID" : "654", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U968", "Parent" : "653"},
	{"ID" : "655", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U969", "Parent" : "653"},
	{"ID" : "656", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U970", "Parent" : "653"},
	{"ID" : "657", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U971", "Parent" : "653"},
	{"ID" : "658", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_2_full_dsp_1_U972", "Parent" : "653"},
	{"ID" : "659", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U973", "Parent" : "653"},
	{"ID" : "660", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U974", "Parent" : "653"},
	{"ID" : "661", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U975", "Parent" : "653"},
	{"ID" : "662", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U976", "Parent" : "653"},
	{"ID" : "663", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_2_full_dsp_1_U977", "Parent" : "653"},
	{"ID" : "664", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U978", "Parent" : "653"},
	{"ID" : "665", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U979", "Parent" : "653"},
	{"ID" : "666", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U980", "Parent" : "653"},
	{"ID" : "667", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U981", "Parent" : "653"},
	{"ID" : "668", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U982", "Parent" : "653"},
	{"ID" : "669", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U983", "Parent" : "653"},
	{"ID" : "670", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U984", "Parent" : "653"},
	{"ID" : "671", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U985", "Parent" : "653"},
	{"ID" : "672", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U986", "Parent" : "653"},
	{"ID" : "673", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U987", "Parent" : "653"},
	{"ID" : "674", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U988", "Parent" : "653"},
	{"ID" : "675", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_2_max_dsp_1_U989", "Parent" : "653"},
	{"ID" : "676", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.flow_control_loop_pipe_sequential_init_U", "Parent" : "653"},
	{"ID" : "677", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Parent" : "634", "Child" : ["678"],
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
	{"ID" : "678", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "677"},
	{"ID" : "679", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixQStrm_U", "Parent" : "565"},
	{"ID" : "680", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.matrixRStrm_U", "Parent" : "565"},
	{"ID" : "681", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_single_iteration_3_s_fu_79.start_for_matrixMultiply_3_U0_U", "Parent" : "565"},
	{"ID" : "682", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_99_5_VITIS_LOOP_100_6_fu_93", "Parent" : "562", "Child" : ["683"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_99_5_VITIS_LOOP_100_6",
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
			{"Name" : "VITIS_LOOP_99_5_VITIS_LOOP_100_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "683", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_99_5_VITIS_LOOP_100_6_fu_93.flow_control_loop_pipe_sequential_init_U", "Parent" : "682"},
	{"ID" : "684", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_91_3_VITIS_LOOP_92_4_fu_100", "Parent" : "562", "Child" : ["685"],
		"CDFG" : "qr_iteration_Pipeline_VITIS_LOOP_91_3_VITIS_LOOP_92_4",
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
			{"Name" : "VITIS_LOOP_91_3_VITIS_LOOP_92_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "685", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.grp_qr_iteration_Pipeline_VITIS_LOOP_91_3_VITIS_LOOP_92_4_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "684"},
	{"ID" : "686", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.matrixTinStrm_fifo_U", "Parent" : "562"},
	{"ID" : "687", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_3_default_qr_iteration_traits_U0.matrixToutStrm_fifo_U", "Parent" : "562"},
	{"ID" : "688", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.clip_to_zero_3_U0", "Parent" : "0", "Child" : ["689", "690", "691"],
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
		"StartSource" : "562",
		"StartFifo" : "start_for_clip_to_zero_3_U0_U",
		"Port" : [
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["562"], "DependentChan" : "746", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixTempPhiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["692"], "DependentChan" : "747", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixPhiStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_72_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "689", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.clip_to_zero_3_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U1024", "Parent" : "688"},
	{"ID" : "690", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.clip_to_zero_3_U0.fcmp_32ns_32ns_1_1_no_dsp_1_U1025", "Parent" : "688"},
	{"ID" : "691", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.clip_to_zero_3_U0.flow_control_loop_pipe_U", "Parent" : "688"},
	{"ID" : "692", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0", "Parent" : "0", "Child" : ["693", "694", "695", "696", "698", "706", "714", "720", "726", "728", "729", "730", "731"],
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
		"StartSource" : "1",
		"StartFifo" : "start_for_retrieve_doas_3_U0_U",
		"Port" : [
			{"Name" : "args_Delta", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["1"], "DependentChan" : "733", "DependentChanDepth" : "11", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_Delta_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "args_frequency", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["1"], "DependentChan" : "734", "DependentChanDepth" : "11", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_frequency_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "args_c", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["1"], "DependentChan" : "735", "DependentChanDepth" : "11", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["688"], "DependentChan" : "747", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "696", "SubInstance" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185", "Port" : "matrixPhiStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "726", "SubInstance" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229", "Port" : "vectorDoAsStrm", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "706", "SubInstance" : "grp_atan2_cordic_float_s_fu_203", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "5", "Inst_end_state" : "6"},
					{"ID" : "698", "SubInstance" : "grp_atan2_cordic_float_s_fu_193", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "714", "SubInstance" : "grp_generic_asin_float_s_fu_215", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "13", "Inst_end_state" : "14"},
					{"ID" : "720", "SubInstance" : "grp_generic_asin_float_s_fu_222", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "12", "Inst_end_state" : "13"}]}]},
	{"ID" : "693", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.Phasors_re_U", "Parent" : "692"},
	{"ID" : "694", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.Phasors_im_U", "Parent" : "692"},
	{"ID" : "695", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.DoAs_U", "Parent" : "692"},
	{"ID" : "696", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185", "Parent" : "692", "Child" : ["697"],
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
	{"ID" : "697", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185.flow_control_loop_pipe_sequential_init_U", "Parent" : "696"},
	{"ID" : "698", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193", "Parent" : "692", "Child" : ["699", "704", "705"],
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
					{"ID" : "699", "SubInstance" : "grp_atan2_generic_float_s_fu_158", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}]},
	{"ID" : "699", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158", "Parent" : "698", "Child" : ["700", "703"],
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
					{"ID" : "700", "SubInstance" : "grp_atan2_generic_float_Pipeline_1_fu_120", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "700", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120", "Parent" : "699", "Child" : ["701", "702"],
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
	{"ID" : "701", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.cordic_ctab_table_128_U", "Parent" : "700"},
	{"ID" : "702", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "700"},
	{"ID" : "703", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.grp_atan2_generic_float_s_fu_158.fdiv_32ns_32ns_32_5_no_dsp_1_U1035", "Parent" : "699"},
	{"ID" : "704", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.fsub_32ns_32ns_32_2_full_dsp_1_U1038", "Parent" : "698"},
	{"ID" : "705", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_193.fcmp_32ns_32ns_1_1_no_dsp_1_U1039", "Parent" : "698"},
	{"ID" : "706", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203", "Parent" : "692", "Child" : ["707", "712", "713"],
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
					{"ID" : "707", "SubInstance" : "grp_atan2_generic_float_s_fu_158", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}]},
	{"ID" : "707", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158", "Parent" : "706", "Child" : ["708", "711"],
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
					{"ID" : "708", "SubInstance" : "grp_atan2_generic_float_Pipeline_1_fu_120", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "708", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120", "Parent" : "707", "Child" : ["709", "710"],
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
	{"ID" : "709", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.cordic_ctab_table_128_U", "Parent" : "708"},
	{"ID" : "710", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "708"},
	{"ID" : "711", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.grp_atan2_generic_float_s_fu_158.fdiv_32ns_32ns_32_5_no_dsp_1_U1035", "Parent" : "707"},
	{"ID" : "712", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.fsub_32ns_32ns_32_2_full_dsp_1_U1038", "Parent" : "706"},
	{"ID" : "713", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_203.fcmp_32ns_32ns_1_1_no_dsp_1_U1039", "Parent" : "706"},
	{"ID" : "714", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215", "Parent" : "692", "Child" : ["715", "718", "719"],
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
					{"ID" : "715", "SubInstance" : "grp_generic_asin_float_Pipeline_1_fu_169", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "715", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.grp_generic_asin_float_Pipeline_1_fu_169", "Parent" : "714", "Child" : ["716", "717"],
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
	{"ID" : "716", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.grp_generic_asin_float_Pipeline_1_fu_169.cordic_apfixed_circ_table_arctan_128_U", "Parent" : "715"},
	{"ID" : "717", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.grp_generic_asin_float_Pipeline_1_fu_169.flow_control_loop_pipe_sequential_init_U", "Parent" : "715"},
	{"ID" : "718", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.fpext_32ns_64_1_no_dsp_1_U1044", "Parent" : "714"},
	{"ID" : "719", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_215.sparsemux_11_4_55_1_1_U1045", "Parent" : "714"},
	{"ID" : "720", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222", "Parent" : "692", "Child" : ["721", "724", "725"],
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
					{"ID" : "721", "SubInstance" : "grp_generic_asin_float_Pipeline_1_fu_169", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "721", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.grp_generic_asin_float_Pipeline_1_fu_169", "Parent" : "720", "Child" : ["722", "723"],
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
	{"ID" : "722", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.grp_generic_asin_float_Pipeline_1_fu_169.cordic_apfixed_circ_table_arctan_128_U", "Parent" : "721"},
	{"ID" : "723", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.grp_generic_asin_float_Pipeline_1_fu_169.flow_control_loop_pipe_sequential_init_U", "Parent" : "721"},
	{"ID" : "724", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.fpext_32ns_64_1_no_dsp_1_U1044", "Parent" : "720"},
	{"ID" : "725", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_222.sparsemux_11_4_55_1_1_U1045", "Parent" : "720"},
	{"ID" : "726", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229", "Parent" : "692", "Child" : ["727"],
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
	{"ID" : "727", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229.flow_control_loop_pipe_sequential_init_U", "Parent" : "726"},
	{"ID" : "728", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.fmul_32ns_32ns_32_2_max_dsp_1_U1050", "Parent" : "692"},
	{"ID" : "729", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.fmul_32ns_32ns_32_2_max_dsp_1_U1051", "Parent" : "692"},
	{"ID" : "730", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U1052", "Parent" : "692"},
	{"ID" : "731", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.retrieve_doas_3_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U1053", "Parent" : "692"},
	{"ID" : "732", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.esprit_Block_entry_split_split_split_split_split_split_split_split_split_split_s_U0", "Parent" : "0",
		"CDFG" : "esprit_Block_entry_split_split_split_split_split_split_split_split_split_split_s",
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
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["369"], "DependentChan" : "740", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "numberSources", "Type" : "None", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "2", "DependentChanType" : "1"}]},
	{"ID" : "733", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.args_Delta_c_U", "Parent" : "0"},
	{"ID" : "734", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.args_frequency_c_U", "Parent" : "0"},
	{"ID" : "735", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.args_c_c_U", "Parent" : "0"},
	{"ID" : "736", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixCovarianceStrm_U", "Parent" : "0"},
	{"ID" : "737", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.vectorCovarianceEigvalsStrm_U", "Parent" : "0"},
	{"ID" : "738", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixCovarianceEigvecsStrm_U", "Parent" : "0"},
	{"ID" : "739", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.number_sources_U", "Parent" : "0"},
	{"ID" : "740", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.number_sources_load_loc_c_channel_U", "Parent" : "0"},
	{"ID" : "741", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.number_sources_load_loc_c2_channel_U", "Parent" : "0"},
	{"ID" : "742", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixTempLeastSquaresAStrm_U", "Parent" : "0"},
	{"ID" : "743", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixLeastSquaresBStrm_U", "Parent" : "0"},
	{"ID" : "744", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixLeastSquaresAStrm_U", "Parent" : "0"},
	{"ID" : "745", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixPsiStrm_U", "Parent" : "0"},
	{"ID" : "746", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixTempPhiStrm_U", "Parent" : "0"},
	{"ID" : "747", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixPhiStrm_U", "Parent" : "0"},
	{"ID" : "748", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_retrieve_doas_3_U0_U", "Parent" : "0"},
	{"ID" : "749", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_qr_iteration_4_default_qr_iteration_traits_U0_U", "Parent" : "0"},
	{"ID" : "750", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_mdl_4_default_mdl_traits_U0_U", "Parent" : "0"},
	{"ID" : "751", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_diagonal_loading_3_U0_U", "Parent" : "0"},
	{"ID" : "752", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_least_squares_3_U0_U", "Parent" : "0"},
	{"ID" : "753", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_qr_iteration_3_default_qr_iteration_traits_U0_U", "Parent" : "0"},
	{"ID" : "754", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_clip_to_zero_3_U0_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	esprit_4_s {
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
	qr_iteration_4_default_qr_iteration_traits_s {
		matrixCovarianceStrm {Type I LastRead 1 FirstWrite -1}
		vectorCovarianceEigvalsStrm {Type O LastRead -1 FirstWrite 1}
		matrixCovarianceEigvecsStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_Pipeline_VITIS_LOOP_177_1_VITIS_LOOP_178_2 {
		matrixUinStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_188_3_VITIS_LOOP_189_4 {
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
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin {
		zext_ln819 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 5}
		zext_ln819_1 {Type I LastRead 0 FirstWrite -1}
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
		zext_ln826 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		zext_ln839 {Type I LastRead 0 FirstWrite -1}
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
	qr_iteration_Pipeline_VITIS_LOOP_207_7_VITIS_LOOP_208_8 {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}
		matrixCovarianceEigvecsStrm {Type O LastRead -1 FirstWrite 1}
		vectorCovarianceEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_198_5_VITIS_LOOP_199_6 {
		matrixToutStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}
		matrixUoutStrm {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm {Type O LastRead -1 FirstWrite 1}}
	mdl_4_default_mdl_traits_s {
		vectorCovarianceEigvalsStrm {Type I LastRead 1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_47_1 {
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
	mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_1 {
		noise_eigvals_0 {Type I LastRead 0 FirstWrite -1}
		sum_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_16 {
		noise_eigvals_1 {Type I LastRead 0 FirstWrite -1}
		sum_2_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_18 {
		noise_eigvals_2 {Type I LastRead 0 FirstWrite -1}
		sum_4_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_1 {
		noise_eigvals_0 {Type I LastRead 0 FirstWrite -1}
		product_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_17 {
		noise_eigvals_1 {Type I LastRead 0 FirstWrite -1}
		product_2_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_19 {
		noise_eigvals_2 {Type I LastRead 0 FirstWrite -1}
		product_5_out {Type O LastRead -1 FirstWrite 1}}
	mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_28_1 {
		mdl_costs {Type I LastRead 2 FirstWrite -1}
		min_idx_out {Type O LastRead -1 FirstWrite 1}}
	esprit_4_Block_entry_split_split_split_split_split_proc {
		p_read {Type I LastRead 0 FirstWrite -1}}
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
		sext_ln762 {Type I LastRead 0 FirstWrite -1}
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
		mul_ln819 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 5}
		mul_ln819_1 {Type I LastRead 0 FirstWrite -1}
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
		mul_ln833 {Type I LastRead 0 FirstWrite -1}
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
	qr_iteration_3_default_qr_iteration_traits_s {
		matrixPsiStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempPhiStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_Pipeline_VITIS_LOOP_81_1_VITIS_LOOP_82_2 {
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
		sext_ln762 {Type I LastRead 0 FirstWrite -1}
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
		mul_ln819 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 5}
		mul_ln819_2 {Type I LastRead 0 FirstWrite -1}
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
		zext_ln826 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		mul_ln839 {Type I LastRead 0 FirstWrite -1}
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
	qr_iteration_Pipeline_VITIS_LOOP_99_5_VITIS_LOOP_100_6 {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempPhiStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_Pipeline_VITIS_LOOP_91_3_VITIS_LOOP_92_4 {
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
	esprit_Block_entry_split_split_split_split_split_split_split_split_split_split_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		numberSources {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "40563", "Max" : "82863"}
	, {"Name" : "Interval", "Min" : "40562", "Max" : "82862"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	p_read { ap_none {  { p_read in_data 0 32 }  { p_read_ap_vld in_vld 0 1 } } }
	p_read1 { ap_none {  { p_read1 in_data 0 32 }  { p_read1_ap_vld in_vld 0 1 } } }
	p_read2 { ap_none {  { p_read2 in_data 0 32 }  { p_read2_ap_vld in_vld 0 1 } } }
	vectorXStrm { ap_fifo {  { vectorXStrm_dout fifo_data_in 0 64 }  { vectorXStrm_empty_n fifo_status 0 1 }  { vectorXStrm_read fifo_port_we 1 1 } } }
	vectorDoAsStrm { ap_fifo {  { vectorDoAsStrm_din fifo_data_in 1 32 }  { vectorDoAsStrm_full_n fifo_status 0 1 }  { vectorDoAsStrm_write fifo_port_we 1 1 } } }
	numberSources { ap_none {  { numberSources out_data 1 32 }  { numberSources_ap_vld out_vld 1 1 } } }
}
