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
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "62", "200", "201"],
		"CDFG" : "top",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "40545", "EstimateLatencyMax" : "82845",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "2", "Name" : "welford_covariance_4_U0"}],
		"OutputProcess" : [
			{"ID" : "62", "Name" : "qr_iteration_4_U0"}],
		"Port" : [
			{"Name" : "args_a", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_b", "Type" : "None", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "welford_covariance_4_U0", "Port" : "vectorXStrm"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_U0", "Port" : "vectorEigvalsStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "qr_iteration_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.control_s_axi_U", "Parent" : "0"},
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
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["62"], "DependentChan" : "200", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360", "Port" : "matrixRStrm", "Inst_start_state" : "2", "Inst_end_state" : "8"}]}],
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
			{"Name" : "mux_case_338255", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_237249", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_136243", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_035239", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3233", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2227", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1221", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0217", "Type" : "None", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorXStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "mux_case_338253_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_237247_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_136241_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_035237_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3231_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2225_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1219_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0215_out", "Type" : "Vld", "Direction" : "O"}],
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
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "output_row_output_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "6", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U170", "Parent" : "5"},
	{"ID" : "7", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U171", "Parent" : "5"},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U172", "Parent" : "5"},
	{"ID" : "9", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U173", "Parent" : "5"},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U174", "Parent" : "5"},
	{"ID" : "11", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U175", "Parent" : "5"},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U176", "Parent" : "5"},
	{"ID" : "13", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U177", "Parent" : "5"},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U178", "Parent" : "5"},
	{"ID" : "15", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360.sparsemux_9_2_32_1_1_U179", "Parent" : "5"},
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
			{"Name" : "mux_case_378375", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_277368", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_176361", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_075356", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_374349", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_273342", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_172335", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_071330", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0215_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1219_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2225_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3231_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_035237_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_136241_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_237247_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_338253_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_039259", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_140263", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_241269", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_342275", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_043281", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_144285", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_245291", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_346297", "Type" : "None", "Direction" : "I"},
			{"Name" : "conv", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_378373_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_277366_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_176359_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_075354_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_374347_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_273340_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_172333_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_071328_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "calc_mean_next", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter8", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter8", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U24", "Parent" : "17"},
	{"ID" : "19", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U25", "Parent" : "17"},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U26", "Parent" : "17"},
	{"ID" : "21", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398.sparsemux_9_2_32_1_1_U27", "Parent" : "17"},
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
			{"Name" : "mux_case_0215_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1219_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2225_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3231_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_035237_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_136241_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_237247_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_338253_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_039259", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_140263", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_241269", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_342275", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_043281", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_144285", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_245291", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_346297", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "mux_case_071328_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_172333_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_273340_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_374347_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_075354_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_176359_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_277366_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_378373_reload", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_variance_row_update_variance_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fsub_32ns_32ns_32_2_full_dsp_1_U66", "Parent" : "23"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U67", "Parent" : "23"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U68", "Parent" : "23"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fadd_32ns_32ns_32_2_full_dsp_1_U69", "Parent" : "23"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U70", "Parent" : "23"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U71", "Parent" : "23"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U72", "Parent" : "23"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.fmul_32ns_32ns_32_2_max_dsp_1_U73", "Parent" : "23"},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U74", "Parent" : "23"},
	{"ID" : "33", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U75", "Parent" : "23"},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U76", "Parent" : "23"},
	{"ID" : "35", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U77", "Parent" : "23"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U78", "Parent" : "23"},
	{"ID" : "37", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U79", "Parent" : "23"},
	{"ID" : "38", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U80", "Parent" : "23"},
	{"ID" : "39", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U81", "Parent" : "23"},
	{"ID" : "40", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U82", "Parent" : "23"},
	{"ID" : "41", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U83", "Parent" : "23"},
	{"ID" : "42", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U84", "Parent" : "23"},
	{"ID" : "43", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U85", "Parent" : "23"},
	{"ID" : "44", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U86", "Parent" : "23"},
	{"ID" : "45", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U87", "Parent" : "23"},
	{"ID" : "46", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U88", "Parent" : "23"},
	{"ID" : "47", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U89", "Parent" : "23"},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U90", "Parent" : "23"},
	{"ID" : "49", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435.sparsemux_9_2_32_1_1_U91", "Parent" : "23"},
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
			{"Name" : "mux_case_071328_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_172333_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_273340_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_374347_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_075354_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_176359_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_277366_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_378373_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_346298_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_245292_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_144286_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_043282_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_342276_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_241270_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_140264_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_039260_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "update_mean", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "52", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.sparsemux_9_2_32_1_1_U150", "Parent" : "51"},
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.sparsemux_9_2_32_1_1_U151", "Parent" : "51"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_495.flow_control_loop_pipe_sequential_init_U", "Parent" : "51"},
	{"ID" : "55", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.sitofp_32ns_32_2_no_dsp_1_U213", "Parent" : "2"},
	{"ID" : "56", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.fsub_32ns_32ns_32_2_full_dsp_1_U214", "Parent" : "2"},
	{"ID" : "57", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.fsub_32ns_32ns_32_2_full_dsp_1_U215", "Parent" : "2"},
	{"ID" : "58", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U216", "Parent" : "2"},
	{"ID" : "59", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.faddfsub_32ns_32ns_32_2_full_dsp_1_U217", "Parent" : "2"},
	{"ID" : "60", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U218", "Parent" : "2"},
	{"ID" : "61", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.welford_covariance_4_U0.fdiv_32ns_32ns_32_5_no_dsp_1_U219", "Parent" : "2"},
	{"ID" : "62", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0", "Parent" : "0", "Child" : ["63", "65", "194", "196", "198", "199"],
		"CDFG" : "qr_iteration_4_s",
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
		"StartFifo" : "start_for_qr_iteration_4_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "200", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "63", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "vectorEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "194", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93", "Port" : "vectorEigvalsStrm", "Inst_start_state" : "4", "Inst_end_state" : "8"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qr_single_iteration_4_s_fu_79", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qr_single_iteration_4_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qr_single_iteration_4_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "65", "SubInstance" : "grp_qr_single_iteration_4_s_fu_79", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "8", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "63", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72", "Parent" : "62", "Child" : ["64"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2",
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
			{"Name" : "VITIS_LOOP_77_1_VITIS_LOOP_78_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72.flow_control_loop_pipe_sequential_init_U", "Parent" : "63"},
	{"ID" : "65", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79", "Parent" : "62", "Child" : ["66", "134", "191", "192", "193"],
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
			{"ID" : "66", "Name" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0"}],
		"OutputProcess" : [
			{"ID" : "134", "Name" : "matrixMultiply_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "66", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "134", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "66", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "66", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "66", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "66", "SubInstance" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0", "Parent" : "65", "Child" : ["67"],
		"CDFG" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_s",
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
					{"ID" : "67", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["134"], "DependentChan" : "191", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["134"], "DependentChan" : "192", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "67", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26", "Parent" : "66", "Child" : ["68", "69", "70", "71", "72", "73", "75", "108", "117", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133"],
		"CDFG" : "qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s",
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
					{"ID" : "73", "SubInstance" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "117", "SubInstance" : "grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "117", "SubInstance" : "grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "75", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "75", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "75", "SubInstance" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "68", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_U", "Parent" : "67"},
	{"ID" : "69", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "67"},
	{"ID" : "70", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "67"},
	{"ID" : "71", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "67"},
	{"ID" : "72", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "67"},
	{"ID" : "73", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232", "Parent" : "67", "Child" : ["74"],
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
	{"ID" : "74", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "73"},
	{"ID" : "75", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245", "Parent" : "67", "Child" : ["76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107"],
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
	{"ID" : "76", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_U", "Parent" : "75"},
	{"ID" : "77", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_U", "Parent" : "75"},
	{"ID" : "78", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_U", "Parent" : "75"},
	{"ID" : "79", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U246", "Parent" : "75"},
	{"ID" : "80", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U247", "Parent" : "75"},
	{"ID" : "81", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U248", "Parent" : "75"},
	{"ID" : "82", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U249", "Parent" : "75"},
	{"ID" : "83", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U250", "Parent" : "75"},
	{"ID" : "84", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U251", "Parent" : "75"},
	{"ID" : "85", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fdiv_32ns_32ns_32_5_no_dsp_1_U252", "Parent" : "75"},
	{"ID" : "86", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U253", "Parent" : "75"},
	{"ID" : "87", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U254", "Parent" : "75"},
	{"ID" : "88", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U255", "Parent" : "75"},
	{"ID" : "89", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U256", "Parent" : "75"},
	{"ID" : "90", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U257", "Parent" : "75"},
	{"ID" : "91", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U258", "Parent" : "75"},
	{"ID" : "92", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U259", "Parent" : "75"},
	{"ID" : "93", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U260", "Parent" : "75"},
	{"ID" : "94", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U261", "Parent" : "75"},
	{"ID" : "95", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fcmp_32ns_32ns_1_1_no_dsp_1_U262", "Parent" : "75"},
	{"ID" : "96", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.fsqrt_32ns_32ns_32_4_no_dsp_1_U263", "Parent" : "75"},
	{"ID" : "97", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.sparsemux_7_2_32_1_1_U264", "Parent" : "75"},
	{"ID" : "98", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "75"},
	{"ID" : "99", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.frp_pipeline_valid_U", "Parent" : "75"},
	{"ID" : "100", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_0_U", "Parent" : "75"},
	{"ID" : "101", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_1_U", "Parent" : "75"},
	{"ID" : "102", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_2_U", "Parent" : "75"},
	{"ID" : "103", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_3_U", "Parent" : "75"},
	{"ID" : "104", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_rotations_4_U", "Parent" : "75"},
	{"ID" : "105", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_1_U", "Parent" : "75"},
	{"ID" : "106", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_2_U", "Parent" : "75"},
	{"ID" : "107", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_calc_rotations_fu_245.pf_to_rot_U", "Parent" : "75"},
	{"ID" : "108", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268", "Parent" : "67", "Child" : ["109", "110", "111", "112", "113", "114", "115", "116"],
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
	{"ID" : "109", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U288", "Parent" : "108"},
	{"ID" : "110", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.faddfsub_32ns_32ns_32_2_full_dsp_1_U289", "Parent" : "108"},
	{"ID" : "111", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fadd_32ns_32ns_32_2_full_dsp_1_U290", "Parent" : "108"},
	{"ID" : "112", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U295", "Parent" : "108"},
	{"ID" : "113", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U296", "Parent" : "108"},
	{"ID" : "114", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U297", "Parent" : "108"},
	{"ID" : "115", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.fmul_32ns_32ns_32_2_max_dsp_1_U298", "Parent" : "108"},
	{"ID" : "116", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "108"},
	{"ID" : "117", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_col_assign_loop_fu_290", "Parent" : "67", "Child" : ["118"],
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
	{"ID" : "118", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_Pipeline_col_assign_loop_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "117"},
	{"ID" : "119", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U324", "Parent" : "67"},
	{"ID" : "120", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fadd_32ns_32ns_32_2_full_dsp_1_U325", "Parent" : "67"},
	{"ID" : "121", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_2_full_dsp_1_U326", "Parent" : "67"},
	{"ID" : "122", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U327", "Parent" : "67"},
	{"ID" : "123", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U328", "Parent" : "67"},
	{"ID" : "124", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U329", "Parent" : "67"},
	{"ID" : "125", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_2_max_dsp_1_U330", "Parent" : "67"},
	{"ID" : "126", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "67"},
	{"ID" : "127", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "67"},
	{"ID" : "128", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "67"},
	{"ID" : "129", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "67"},
	{"ID" : "130", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "67"},
	{"ID" : "131", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "67"},
	{"ID" : "132", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "67"},
	{"ID" : "133", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "67"},
	{"ID" : "134", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0", "Parent" : "65", "Child" : ["135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "155", "157", "189"],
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
		"StartSource" : "66",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["66"], "DependentChan" : "192", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "153", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["66"], "DependentChan" : "191", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "155", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "189", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "135", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_re_U", "Parent" : "134"},
	{"ID" : "136", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_re_1_U", "Parent" : "134"},
	{"ID" : "137", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_re_2_U", "Parent" : "134"},
	{"ID" : "138", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_re_3_U", "Parent" : "134"},
	{"ID" : "139", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_im_U", "Parent" : "134"},
	{"ID" : "140", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_im_1_U", "Parent" : "134"},
	{"ID" : "141", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_im_2_U", "Parent" : "134"},
	{"ID" : "142", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.A_im_3_U", "Parent" : "134"},
	{"ID" : "143", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_re_U", "Parent" : "134"},
	{"ID" : "144", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_re_1_U", "Parent" : "134"},
	{"ID" : "145", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_re_2_U", "Parent" : "134"},
	{"ID" : "146", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_re_3_U", "Parent" : "134"},
	{"ID" : "147", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_im_U", "Parent" : "134"},
	{"ID" : "148", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_im_1_U", "Parent" : "134"},
	{"ID" : "149", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_im_2_U", "Parent" : "134"},
	{"ID" : "150", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.B_im_3_U", "Parent" : "134"},
	{"ID" : "151", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.C_re_U", "Parent" : "134"},
	{"ID" : "152", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.C_im_U", "Parent" : "134"},
	{"ID" : "153", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "134", "Child" : ["154"],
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
	{"ID" : "154", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "153"},
	{"ID" : "155", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "134", "Child" : ["156"],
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
	{"ID" : "156", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "155"},
	{"ID" : "157", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "134", "Child" : ["158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188"],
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
	{"ID" : "158", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U365", "Parent" : "157"},
	{"ID" : "159", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U366", "Parent" : "157"},
	{"ID" : "160", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U367", "Parent" : "157"},
	{"ID" : "161", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U368", "Parent" : "157"},
	{"ID" : "162", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U369", "Parent" : "157"},
	{"ID" : "163", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U370", "Parent" : "157"},
	{"ID" : "164", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_2_full_dsp_1_U371", "Parent" : "157"},
	{"ID" : "165", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U372", "Parent" : "157"},
	{"ID" : "166", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U373", "Parent" : "157"},
	{"ID" : "167", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U374", "Parent" : "157"},
	{"ID" : "168", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U375", "Parent" : "157"},
	{"ID" : "169", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U376", "Parent" : "157"},
	{"ID" : "170", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U377", "Parent" : "157"},
	{"ID" : "171", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_2_full_dsp_1_U378", "Parent" : "157"},
	{"ID" : "172", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U379", "Parent" : "157"},
	{"ID" : "173", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U380", "Parent" : "157"},
	{"ID" : "174", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U381", "Parent" : "157"},
	{"ID" : "175", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U382", "Parent" : "157"},
	{"ID" : "176", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U383", "Parent" : "157"},
	{"ID" : "177", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U384", "Parent" : "157"},
	{"ID" : "178", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U385", "Parent" : "157"},
	{"ID" : "179", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U386", "Parent" : "157"},
	{"ID" : "180", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U387", "Parent" : "157"},
	{"ID" : "181", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U388", "Parent" : "157"},
	{"ID" : "182", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U389", "Parent" : "157"},
	{"ID" : "183", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U390", "Parent" : "157"},
	{"ID" : "184", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U391", "Parent" : "157"},
	{"ID" : "185", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U392", "Parent" : "157"},
	{"ID" : "186", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U393", "Parent" : "157"},
	{"ID" : "187", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_2_max_dsp_1_U394", "Parent" : "157"},
	{"ID" : "188", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "157"},
	{"ID" : "189", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "134", "Child" : ["190"],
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
	{"ID" : "190", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "189"},
	{"ID" : "191", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixQStrm_U", "Parent" : "65"},
	{"ID" : "192", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.matrixRStrm_U", "Parent" : "65"},
	{"ID" : "193", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_79.start_for_matrixMultiply_U0_U", "Parent" : "65"},
	{"ID" : "194", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93", "Parent" : "62", "Child" : ["195"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6",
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
			{"Name" : "VITIS_LOOP_95_5_VITIS_LOOP_96_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "195", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93.flow_control_loop_pipe_sequential_init_U", "Parent" : "194"},
	{"ID" : "196", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_100", "Parent" : "62", "Child" : ["197"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4",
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
			{"Name" : "VITIS_LOOP_87_3_VITIS_LOOP_88_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "197", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "196"},
	{"ID" : "198", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.matrixTinStrm_fifo_U", "Parent" : "62"},
	{"ID" : "199", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.qr_iteration_4_U0.matrixToutStrm_fifo_U", "Parent" : "62"},
	{"ID" : "200", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.matrixRStrm_U", "Parent" : "0"},
	{"ID" : "201", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.start_for_qr_iteration_4_U0_U", "Parent" : "0"}]}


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
	welford_covariance_4_s {
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		matrixRStrm {Type O LastRead -1 FirstWrite 4}}
	welford_covariance_4_Pipeline_read_data_vector {
		mux_case_338255 {Type I LastRead 0 FirstWrite -1}
		mux_case_237249 {Type I LastRead 0 FirstWrite -1}
		mux_case_136243 {Type I LastRead 0 FirstWrite -1}
		mux_case_035239 {Type I LastRead 0 FirstWrite -1}
		mux_case_3233 {Type I LastRead 0 FirstWrite -1}
		mux_case_2227 {Type I LastRead 0 FirstWrite -1}
		mux_case_1221 {Type I LastRead 0 FirstWrite -1}
		mux_case_0217 {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		mux_case_338253_out {Type O LastRead -1 FirstWrite 0}
		mux_case_237247_out {Type O LastRead -1 FirstWrite 0}
		mux_case_136241_out {Type O LastRead -1 FirstWrite 0}
		mux_case_035237_out {Type O LastRead -1 FirstWrite 0}
		mux_case_3231_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2225_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1219_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0215_out {Type O LastRead -1 FirstWrite 0}}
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
		matrixRStrm {Type O LastRead -1 FirstWrite 4}}
	welford_covariance_4_Pipeline_calc_mean_next {
		mux_case_378375 {Type I LastRead 0 FirstWrite -1}
		mux_case_277368 {Type I LastRead 0 FirstWrite -1}
		mux_case_176361 {Type I LastRead 0 FirstWrite -1}
		mux_case_075356 {Type I LastRead 0 FirstWrite -1}
		mux_case_374349 {Type I LastRead 0 FirstWrite -1}
		mux_case_273342 {Type I LastRead 0 FirstWrite -1}
		mux_case_172335 {Type I LastRead 0 FirstWrite -1}
		mux_case_071330 {Type I LastRead 0 FirstWrite -1}
		mux_case_0215_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1219_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2225_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3231_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_035237_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_136241_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_237247_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_338253_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_039259 {Type I LastRead 0 FirstWrite -1}
		mux_case_140263 {Type I LastRead 0 FirstWrite -1}
		mux_case_241269 {Type I LastRead 0 FirstWrite -1}
		mux_case_342275 {Type I LastRead 0 FirstWrite -1}
		mux_case_043281 {Type I LastRead 0 FirstWrite -1}
		mux_case_144285 {Type I LastRead 0 FirstWrite -1}
		mux_case_245291 {Type I LastRead 0 FirstWrite -1}
		mux_case_346297 {Type I LastRead 0 FirstWrite -1}
		conv {Type I LastRead 0 FirstWrite -1}
		mux_case_378373_out {Type O LastRead -1 FirstWrite 7}
		mux_case_277366_out {Type O LastRead -1 FirstWrite 7}
		mux_case_176359_out {Type O LastRead -1 FirstWrite 7}
		mux_case_075354_out {Type O LastRead -1 FirstWrite 7}
		mux_case_374347_out {Type O LastRead -1 FirstWrite 7}
		mux_case_273340_out {Type O LastRead -1 FirstWrite 7}
		mux_case_172333_out {Type O LastRead -1 FirstWrite 7}
		mux_case_071328_out {Type O LastRead -1 FirstWrite 7}}
	welford_covariance_4_Pipeline_update_variance_row_update_variance_col {
		R_re {Type IO LastRead 0 FirstWrite 4}
		R_im {Type IO LastRead 0 FirstWrite 4}
		mux_case_0215_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1219_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2225_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3231_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_035237_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_136241_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_237247_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_338253_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_039259 {Type I LastRead 0 FirstWrite -1}
		mux_case_140263 {Type I LastRead 0 FirstWrite -1}
		mux_case_241269 {Type I LastRead 0 FirstWrite -1}
		mux_case_342275 {Type I LastRead 0 FirstWrite -1}
		mux_case_043281 {Type I LastRead 0 FirstWrite -1}
		mux_case_144285 {Type I LastRead 0 FirstWrite -1}
		mux_case_245291 {Type I LastRead 0 FirstWrite -1}
		mux_case_346297 {Type I LastRead 0 FirstWrite -1}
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
		mux_case_071328_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_172333_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_273340_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_374347_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_075354_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_176359_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_277366_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_378373_reload {Type I LastRead 0 FirstWrite -1}}
	welford_covariance_4_Pipeline_update_mean {
		mux_case_071328_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_172333_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_273340_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_374347_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_075354_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_176359_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_277366_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_378373_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_346298_out {Type O LastRead -1 FirstWrite 0}
		mux_case_245292_out {Type O LastRead -1 FirstWrite 0}
		mux_case_144286_out {Type O LastRead -1 FirstWrite 0}
		mux_case_043282_out {Type O LastRead -1 FirstWrite 0}
		mux_case_342276_out {Type O LastRead -1 FirstWrite 0}
		mux_case_241270_out {Type O LastRead -1 FirstWrite 0}
		mux_case_140264_out {Type O LastRead -1 FirstWrite 0}
		mux_case_039260_out {Type O LastRead -1 FirstWrite 0}}
	qr_iteration_4_s {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2 {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}
	qr_single_iteration_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s {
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
	qr_iteration_4_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6 {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		vectorEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4 {
		matrixToutStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "40545", "Max" : "82845"}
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
