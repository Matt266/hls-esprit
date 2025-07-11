set moduleName mdl_4_s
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
set C_modelName {mdl<4>}
set C_modelType { int 64 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ args_num_snapshots int 32 regular {fifo 0}  }
	{ vectorCovarianceEigvalsStrm int 64 regular {fifo 0 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "args_num_snapshots", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "vectorCovarianceEigvalsStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "ap_return", "interface" : "wire", "bitwidth" : 64} ]}
# RTL Port declarations: 
set portNum 19
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ args_num_snapshots_dout sc_in sc_lv 32 signal 0 } 
	{ args_num_snapshots_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ args_num_snapshots_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ args_num_snapshots_empty_n sc_in sc_logic 1 signal 0 } 
	{ args_num_snapshots_read sc_out sc_logic 1 signal 0 } 
	{ vectorCovarianceEigvalsStrm_dout sc_in sc_lv 64 signal 1 } 
	{ vectorCovarianceEigvalsStrm_num_data_valid sc_in sc_lv 3 signal 1 } 
	{ vectorCovarianceEigvalsStrm_fifo_cap sc_in sc_lv 3 signal 1 } 
	{ vectorCovarianceEigvalsStrm_empty_n sc_in sc_logic 1 signal 1 } 
	{ vectorCovarianceEigvalsStrm_read sc_out sc_logic 1 signal 1 } 
	{ ap_return_0 sc_out sc_lv 32 signal -1 } 
	{ ap_return_1 sc_out sc_lv 32 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "args_num_snapshots_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "args_num_snapshots", "role": "dout" }} , 
 	{ "name": "args_num_snapshots_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "args_num_snapshots", "role": "num_data_valid" }} , 
 	{ "name": "args_num_snapshots_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "args_num_snapshots", "role": "fifo_cap" }} , 
 	{ "name": "args_num_snapshots_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_num_snapshots", "role": "empty_n" }} , 
 	{ "name": "args_num_snapshots_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "args_num_snapshots", "role": "read" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "dout" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "num_data_valid" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "fifo_cap" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "empty_n" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "read" }} , 
 	{ "name": "ap_return_0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ap_return_0", "role": "default" }} , 
 	{ "name": "ap_return_1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ap_return_1", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "114", "118"],
		"CDFG" : "mdl_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "80", "EstimateLatencyMax" : "80",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "args_num_snapshots", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_num_snapshots_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_mdl_4_Pipeline_VITIS_LOOP_87_1_fu_78", "Port" : "vectorCovarianceEigvalsStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_mdl_4_Pipeline_VITIS_LOOP_87_1_fu_78", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_87_1",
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
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorCovarianceEigvalsStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "cond9_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cond7_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cond5_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cond3_i_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_87_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_mdl_4_Pipeline_VITIS_LOOP_87_1_fu_78.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88", "Parent" : "0", "Child" : ["4", "8", "11", "14", "17", "20", "22", "43", "64", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "62", "EstimateLatencyMax" : "62",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "numberSnapshots", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "22", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "64", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "22", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "64", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "22", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "64", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "22", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "64", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "22", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "64", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "22", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "64", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "22", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "64", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126", "Parent" : "3", "Child" : ["5", "6", "7"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1",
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
			{"Name" : "eigvals_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "sum_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_11_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "3", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "5", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126.fadd_32ns_32ns_32_4_full_dsp_1_U526", "Parent" : "4"},
	{"ID" : "6", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126.sparsemux_9_2_32_1_1_U527", "Parent" : "4"},
	{"ID" : "7", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126.flow_control_loop_pipe_sequential_init_U", "Parent" : "4"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1_fu_139", "Parent" : "3", "Child" : ["9", "10"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1",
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
			{"Name" : "eigvals_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "product_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_21_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "9", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1_fu_139.sparsemux_9_2_32_1_1_U534", "Parent" : "8"},
	{"ID" : "10", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1_fu_139.flow_control_loop_pipe_sequential_init_U", "Parent" : "8"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16_fu_152", "Parent" : "3", "Child" : ["12", "13"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16",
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
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "sum_2_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_11_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "3", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16_fu_152.sparsemux_7_2_32_1_1_x_U576", "Parent" : "11"},
	{"ID" : "13", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16_fu_152.flow_control_loop_pipe_sequential_init_U", "Parent" : "11"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17_fu_163", "Parent" : "3", "Child" : ["15", "16"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17",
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
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "product_2_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_21_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "15", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17_fu_163.sparsemux_7_2_32_1_1_x_U583", "Parent" : "14"},
	{"ID" : "16", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17_fu_163.flow_control_loop_pipe_sequential_init_U", "Parent" : "14"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18_fu_174", "Parent" : "3", "Child" : ["18", "19"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18",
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
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "sum_4_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_11_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "3", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18_fu_174.fadd_32ns_32ns_32_4_full_dsp_1_U588", "Parent" : "17"},
	{"ID" : "19", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18_fu_174.flow_control_loop_pipe_sequential_init_U", "Parent" : "17"},
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19_fu_183", "Parent" : "3", "Child" : ["21"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19",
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
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "product_4_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_21_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "21", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19_fu_183.flow_control_loop_pipe_sequential_init_U", "Parent" : "20"},
	{"ID" : "22", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192", "Parent" : "3", "Child" : ["23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "11", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "23", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "22"},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "22"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "22"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "22"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "22"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "22"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "22"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_6ns_41ns_47_1_0_U540", "Parent" : "22"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_6ns_44ns_50_1_0_U541", "Parent" : "22"},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_9s_45ns_52_1_0_U542", "Parent" : "22"},
	{"ID" : "33", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_10s_36s_36_1_0_U543", "Parent" : "22"},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_23ns_23ns_46_1_0_U544", "Parent" : "22"},
	{"ID" : "35", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_42s_25s_66_1_0_U545", "Parent" : "22"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_25ns_6ns_31_1_0_U546", "Parent" : "22"},
	{"ID" : "37", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_39ns_4ns_43_1_0_U547", "Parent" : "22"},
	{"ID" : "38", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.sparsemux_7_2_1_1_0_U548", "Parent" : "22"},
	{"ID" : "39", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.sparsemux_7_2_1_1_0_U549", "Parent" : "22"},
	{"ID" : "40", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mul_18ns_18ns_36_1_0_U550", "Parent" : "22"},
	{"ID" : "41", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.sparsemux_19_8_32_1_0_U551", "Parent" : "22"},
	{"ID" : "42", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_192.mac_muladd_13s_12ns_16s_25_4_0_U552", "Parent" : "22"},
	{"ID" : "43", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215", "Parent" : "3", "Child" : ["44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "11", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "44", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "43"},
	{"ID" : "45", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "43"},
	{"ID" : "46", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "43"},
	{"ID" : "47", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "43"},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "43"},
	{"ID" : "49", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "43"},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "43"},
	{"ID" : "51", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_6ns_41ns_47_1_0_U540", "Parent" : "43"},
	{"ID" : "52", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_6ns_44ns_50_1_0_U541", "Parent" : "43"},
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_9s_45ns_52_1_0_U542", "Parent" : "43"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_10s_36s_36_1_0_U543", "Parent" : "43"},
	{"ID" : "55", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_23ns_23ns_46_1_0_U544", "Parent" : "43"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_42s_25s_66_1_0_U545", "Parent" : "43"},
	{"ID" : "57", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_25ns_6ns_31_1_0_U546", "Parent" : "43"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_39ns_4ns_43_1_0_U547", "Parent" : "43"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.sparsemux_7_2_1_1_0_U548", "Parent" : "43"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.sparsemux_7_2_1_1_0_U549", "Parent" : "43"},
	{"ID" : "61", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mul_18ns_18ns_36_1_0_U550", "Parent" : "43"},
	{"ID" : "62", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.sparsemux_19_8_32_1_0_U551", "Parent" : "43"},
	{"ID" : "63", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_215.mac_muladd_13s_12ns_16s_25_4_0_U552", "Parent" : "43"},
	{"ID" : "64", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236", "Parent" : "3", "Child" : ["65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "11", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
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
	{"ID" : "65", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "64"},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "64"},
	{"ID" : "67", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "64"},
	{"ID" : "68", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "64"},
	{"ID" : "69", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "64"},
	{"ID" : "70", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "64"},
	{"ID" : "71", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "64"},
	{"ID" : "72", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_6ns_41ns_47_1_0_U540", "Parent" : "64"},
	{"ID" : "73", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_6ns_44ns_50_1_0_U541", "Parent" : "64"},
	{"ID" : "74", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_9s_45ns_52_1_0_U542", "Parent" : "64"},
	{"ID" : "75", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_10s_36s_36_1_0_U543", "Parent" : "64"},
	{"ID" : "76", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_23ns_23ns_46_1_0_U544", "Parent" : "64"},
	{"ID" : "77", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_42s_25s_66_1_0_U545", "Parent" : "64"},
	{"ID" : "78", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_25ns_6ns_31_1_0_U546", "Parent" : "64"},
	{"ID" : "79", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_39ns_4ns_43_1_0_U547", "Parent" : "64"},
	{"ID" : "80", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.sparsemux_7_2_1_1_0_U548", "Parent" : "64"},
	{"ID" : "81", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.sparsemux_7_2_1_1_0_U549", "Parent" : "64"},
	{"ID" : "82", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mul_18ns_18ns_36_1_0_U550", "Parent" : "64"},
	{"ID" : "83", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.sparsemux_19_8_32_1_0_U551", "Parent" : "64"},
	{"ID" : "84", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.grp_pow_generic_float_s_fu_236.mac_muladd_13s_12ns_16s_25_4_0_U552", "Parent" : "64"},
	{"ID" : "85", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fadd_32ns_32ns_32_4_full_dsp_1_U596", "Parent" : "3"},
	{"ID" : "86", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fmul_32ns_32ns_32_3_max_dsp_1_U597", "Parent" : "3"},
	{"ID" : "87", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fmul_32ns_32ns_32_3_max_dsp_1_U598", "Parent" : "3"},
	{"ID" : "88", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fmul_32ns_32ns_32_3_max_dsp_1_U599", "Parent" : "3"},
	{"ID" : "89", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fdiv_32ns_32ns_32_9_no_dsp_1_U600", "Parent" : "3"},
	{"ID" : "90", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fdiv_32ns_32ns_32_9_no_dsp_1_U601", "Parent" : "3"},
	{"ID" : "91", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fdiv_32ns_32ns_32_9_no_dsp_1_U602", "Parent" : "3"},
	{"ID" : "92", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.sitofp_32ns_32_4_no_dsp_1_U603", "Parent" : "3"},
	{"ID" : "93", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.sitofp_32ns_32_4_no_dsp_1_U604", "Parent" : "3"},
	{"ID" : "94", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.sitofp_32ns_32_4_no_dsp_1_U605", "Parent" : "3"},
	{"ID" : "95", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fptrunc_64ns_32_2_no_dsp_1_U606", "Parent" : "3"},
	{"ID" : "96", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fptrunc_64ns_32_2_no_dsp_1_U607", "Parent" : "3"},
	{"ID" : "97", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fptrunc_64ns_32_2_no_dsp_1_U608", "Parent" : "3"},
	{"ID" : "98", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fptrunc_64ns_32_2_no_dsp_1_U609", "Parent" : "3"},
	{"ID" : "99", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fpext_32ns_64_2_no_dsp_1_U610", "Parent" : "3"},
	{"ID" : "100", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fpext_32ns_64_2_no_dsp_1_U611", "Parent" : "3"},
	{"ID" : "101", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fpext_32ns_64_2_no_dsp_1_U612", "Parent" : "3"},
	{"ID" : "102", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.fpext_32ns_64_2_no_dsp_1_U613", "Parent" : "3"},
	{"ID" : "103", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.flog_32ns_32ns_32_9_full_dsp_1_U614", "Parent" : "3"},
	{"ID" : "104", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.flog_32ns_32ns_32_9_full_dsp_1_U615", "Parent" : "3"},
	{"ID" : "105", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.flog_32ns_32ns_32_9_full_dsp_1_U616", "Parent" : "3"},
	{"ID" : "106", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.dadd_64ns_64ns_64_5_full_dsp_1_U617", "Parent" : "3"},
	{"ID" : "107", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.dadd_64ns_64ns_64_5_full_dsp_1_U618", "Parent" : "3"},
	{"ID" : "108", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.dadd_64ns_64ns_64_5_full_dsp_1_U619", "Parent" : "3"},
	{"ID" : "109", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.dadd_64ns_64ns_64_5_full_dsp_1_U620", "Parent" : "3"},
	{"ID" : "110", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.dmul_64ns_64ns_64_5_max_dsp_1_U621", "Parent" : "3"},
	{"ID" : "111", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.dmul_64ns_64ns_64_5_max_dsp_1_U622", "Parent" : "3"},
	{"ID" : "112", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.dmul_64ns_64ns_64_5_max_dsp_1_U623", "Parent" : "3"},
	{"ID" : "113", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88.dmul_64ns_64ns_64_5_max_dsp_1_U624", "Parent" : "3"},
	{"ID" : "114", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_mdl_4_Pipeline_VITIS_LOOP_30_1_fu_111", "Parent" : "0", "Child" : ["115", "116", "117"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_30_1",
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
			{"Name" : "costs_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "costs_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "costs_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "costs", "Type" : "None", "Direction" : "I"},
			{"Name" : "min_idx_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_30_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "115", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_mdl_4_Pipeline_VITIS_LOOP_30_1_fu_111.sparsemux_7_2_32_1_1_x0_U636", "Parent" : "114"},
	{"ID" : "116", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_mdl_4_Pipeline_VITIS_LOOP_30_1_fu_111.sparsemux_9_2_32_1_1_U637", "Parent" : "114"},
	{"ID" : "117", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_mdl_4_Pipeline_VITIS_LOOP_30_1_fu_111.flow_control_loop_pipe_sequential_init_U", "Parent" : "114"},
	{"ID" : "118", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_2_no_dsp_1_U644", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	mdl_4_s {
		args_num_snapshots {Type I LastRead 0 FirstWrite -1}
		vectorCovarianceEigvalsStrm {Type I LastRead 1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	mdl_4_Pipeline_VITIS_LOOP_87_1 {
		vectorCovarianceEigvalsStrm {Type I LastRead 1 FirstWrite -1}
		cond9_i_out {Type O LastRead -1 FirstWrite 1}
		cond7_i_out {Type O LastRead -1 FirstWrite 1}
		cond5_i_out {Type O LastRead -1 FirstWrite 1}
		cond3_i_out {Type O LastRead -1 FirstWrite 1}}
	unrolled_mdl_cost_impl_4_0_1_2_3_s {
		numberSnapshots {Type I LastRead 18 FirstWrite -1}
		eigvals_0_val {Type I LastRead 0 FirstWrite -1}
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1 {
		eigvals_0_val {Type I LastRead 0 FirstWrite -1}
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		sum_out {Type O LastRead -1 FirstWrite 1}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1 {
		eigvals_0_val {Type I LastRead 0 FirstWrite -1}
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		product_out {Type O LastRead -1 FirstWrite 0}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16 {
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		sum_2_out {Type O LastRead -1 FirstWrite 1}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17 {
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		product_2_out {Type O LastRead -1 FirstWrite 0}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18 {
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		sum_4_out {Type O LastRead -1 FirstWrite 1}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19 {
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		product_4_out {Type O LastRead -1 FirstWrite 0}}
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
	mdl_4_Pipeline_VITIS_LOOP_30_1 {
		costs_1 {Type I LastRead 0 FirstWrite -1}
		costs_2 {Type I LastRead 0 FirstWrite -1}
		costs_3 {Type I LastRead 0 FirstWrite -1}
		costs {Type I LastRead 0 FirstWrite -1}
		min_idx_out {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "80", "Max" : "80"}
	, {"Name" : "Interval", "Min" : "80", "Max" : "80"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	args_num_snapshots { ap_fifo {  { args_num_snapshots_dout fifo_data_in 0 32 }  { args_num_snapshots_num_data_valid fifo_status_num_data_valid 0 3 }  { args_num_snapshots_fifo_cap fifo_update 0 3 }  { args_num_snapshots_empty_n fifo_status 0 1 }  { args_num_snapshots_read fifo_port_we 1 1 } } }
	vectorCovarianceEigvalsStrm { ap_fifo {  { vectorCovarianceEigvalsStrm_dout fifo_data_in 0 64 }  { vectorCovarianceEigvalsStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { vectorCovarianceEigvalsStrm_fifo_cap fifo_update 0 3 }  { vectorCovarianceEigvalsStrm_empty_n fifo_status 0 1 }  { vectorCovarianceEigvalsStrm_read fifo_port_we 1 1 } } }
}
