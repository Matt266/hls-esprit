set moduleName mdl_4_Pipeline_VITIS_LOOP_88_1
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set C_modelName {mdl<4>_Pipeline_VITIS_LOOP_88_1}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ vectorCovarianceEigvalsStrm int 64 regular {fifo 0 volatile }  }
	{ eigvals_3_out float 32 regular {pointer 1}  }
	{ eigvals_2_out float 32 regular {pointer 1}  }
	{ eigvals_1_out float 32 regular {pointer 1}  }
	{ eigvals_out float 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "vectorCovarianceEigvalsStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "eigvals_3_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "eigvals_2_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "eigvals_1_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "eigvals_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 24
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ vectorCovarianceEigvalsStrm_dout sc_in sc_lv 64 signal 0 } 
	{ vectorCovarianceEigvalsStrm_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ vectorCovarianceEigvalsStrm_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ vectorCovarianceEigvalsStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ vectorCovarianceEigvalsStrm_read sc_out sc_logic 1 signal 0 } 
	{ eigvals_3_out sc_out sc_lv 32 signal 1 } 
	{ eigvals_3_out_ap_vld sc_out sc_logic 1 outvld 1 } 
	{ eigvals_2_out sc_out sc_lv 32 signal 2 } 
	{ eigvals_2_out_ap_vld sc_out sc_logic 1 outvld 2 } 
	{ eigvals_1_out sc_out sc_lv 32 signal 3 } 
	{ eigvals_1_out_ap_vld sc_out sc_logic 1 outvld 3 } 
	{ eigvals_out sc_out sc_lv 32 signal 4 } 
	{ eigvals_out_ap_vld sc_out sc_logic 1 outvld 4 } 
	{ grp_fu_127_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_127_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_127_p_opcode sc_out sc_lv 5 signal -1 } 
	{ grp_fu_127_p_dout0 sc_in sc_lv 1 signal -1 } 
	{ grp_fu_127_p_ce sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "dout" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "num_data_valid" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "fifo_cap" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "empty_n" }} , 
 	{ "name": "vectorCovarianceEigvalsStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "vectorCovarianceEigvalsStrm", "role": "read" }} , 
 	{ "name": "eigvals_3_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "eigvals_3_out", "role": "default" }} , 
 	{ "name": "eigvals_3_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "eigvals_3_out", "role": "ap_vld" }} , 
 	{ "name": "eigvals_2_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "eigvals_2_out", "role": "default" }} , 
 	{ "name": "eigvals_2_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "eigvals_2_out", "role": "ap_vld" }} , 
 	{ "name": "eigvals_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "eigvals_1_out", "role": "default" }} , 
 	{ "name": "eigvals_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "eigvals_1_out", "role": "ap_vld" }} , 
 	{ "name": "eigvals_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "eigvals_out", "role": "default" }} , 
 	{ "name": "eigvals_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "eigvals_out", "role": "ap_vld" }} , 
 	{ "name": "grp_fu_127_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_127_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_127_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_127_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_127_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "grp_fu_127_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_127_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_127_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_127_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_127_p_ce", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "mdl_4_Pipeline_VITIS_LOOP_88_1",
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
			{"Name" : "eigvals_3_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "eigvals_2_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "eigvals_1_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "eigvals_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_88_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	mdl_4_Pipeline_VITIS_LOOP_88_1 {
		vectorCovarianceEigvalsStrm {Type I LastRead 0 FirstWrite -1}
		eigvals_3_out {Type O LastRead -1 FirstWrite 1}
		eigvals_2_out {Type O LastRead -1 FirstWrite 1}
		eigvals_1_out {Type O LastRead -1 FirstWrite 1}
		eigvals_out {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "6", "Max" : "6"}
	, {"Name" : "Interval", "Min" : "6", "Max" : "6"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	vectorCovarianceEigvalsStrm { ap_fifo {  { vectorCovarianceEigvalsStrm_dout fifo_data_in 0 64 }  { vectorCovarianceEigvalsStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { vectorCovarianceEigvalsStrm_fifo_cap fifo_update 0 3 }  { vectorCovarianceEigvalsStrm_empty_n fifo_status 0 1 }  { vectorCovarianceEigvalsStrm_read fifo_port_we 1 1 } } }
	eigvals_3_out { ap_vld {  { eigvals_3_out out_data 1 32 }  { eigvals_3_out_ap_vld out_vld 1 1 } } }
	eigvals_2_out { ap_vld {  { eigvals_2_out out_data 1 32 }  { eigvals_2_out_ap_vld out_vld 1 1 } } }
	eigvals_1_out { ap_vld {  { eigvals_1_out out_data 1 32 }  { eigvals_1_out_ap_vld out_vld 1 1 } } }
	eigvals_out { ap_vld {  { eigvals_out out_data 1 32 }  { eigvals_out_ap_vld out_vld 1 1 } } }
}
