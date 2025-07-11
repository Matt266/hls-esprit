set moduleName qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i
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
set C_modelName {qrf_alt<true,3,3,qrfTraits,x_complex,x_complex >_Pipeline_col_copy_r_i}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict r_i_re { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict r_i_im { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict q_i_re { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict q_i_im { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ empty_49 int 4 regular  }
	{ r_i_re float 32 regular {array 9 { 0 3 } 0 1 }  }
	{ r_i_im float 32 regular {array 9 { 0 3 } 0 1 }  }
	{ matrixLeastSquaresAStrm int 64 regular {fifo 0 volatile }  }
	{ q_i_re float 32 regular {array 9 { 0 3 } 0 1 }  }
	{ q_i_im float 32 regular {array 9 { 0 3 } 0 1 }  }
	{ r int 2 regular  }
	{ empty int 4 regular  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "empty_49", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "r_i_re", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "r_i_im", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "matrixLeastSquaresAStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "q_i_re", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "q_i_im", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "r", "interface" : "wire", "bitwidth" : 2, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 30
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixLeastSquaresAStrm_dout sc_in sc_lv 64 signal 3 } 
	{ matrixLeastSquaresAStrm_num_data_valid sc_in sc_lv 5 signal 3 } 
	{ matrixLeastSquaresAStrm_fifo_cap sc_in sc_lv 5 signal 3 } 
	{ matrixLeastSquaresAStrm_empty_n sc_in sc_logic 1 signal 3 } 
	{ matrixLeastSquaresAStrm_read sc_out sc_logic 1 signal 3 } 
	{ empty_49 sc_in sc_lv 4 signal 0 } 
	{ r_i_re_address0 sc_out sc_lv 4 signal 1 } 
	{ r_i_re_ce0 sc_out sc_logic 1 signal 1 } 
	{ r_i_re_we0 sc_out sc_logic 1 signal 1 } 
	{ r_i_re_d0 sc_out sc_lv 32 signal 1 } 
	{ r_i_im_address0 sc_out sc_lv 4 signal 2 } 
	{ r_i_im_ce0 sc_out sc_logic 1 signal 2 } 
	{ r_i_im_we0 sc_out sc_logic 1 signal 2 } 
	{ r_i_im_d0 sc_out sc_lv 32 signal 2 } 
	{ q_i_re_address0 sc_out sc_lv 4 signal 4 } 
	{ q_i_re_ce0 sc_out sc_logic 1 signal 4 } 
	{ q_i_re_we0 sc_out sc_logic 1 signal 4 } 
	{ q_i_re_d0 sc_out sc_lv 32 signal 4 } 
	{ q_i_im_address0 sc_out sc_lv 4 signal 5 } 
	{ q_i_im_ce0 sc_out sc_logic 1 signal 5 } 
	{ q_i_im_we0 sc_out sc_logic 1 signal 5 } 
	{ q_i_im_d0 sc_out sc_lv 32 signal 5 } 
	{ r sc_in sc_lv 2 signal 6 } 
	{ empty sc_in sc_lv 4 signal 7 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixLeastSquaresAStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixLeastSquaresAStrm", "role": "dout" }} , 
 	{ "name": "matrixLeastSquaresAStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixLeastSquaresAStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixLeastSquaresAStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixLeastSquaresAStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixLeastSquaresAStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLeastSquaresAStrm", "role": "empty_n" }} , 
 	{ "name": "matrixLeastSquaresAStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLeastSquaresAStrm", "role": "read" }} , 
 	{ "name": "empty_49", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "empty_49", "role": "default" }} , 
 	{ "name": "r_i_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_re", "role": "address0" }} , 
 	{ "name": "r_i_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_re", "role": "ce0" }} , 
 	{ "name": "r_i_re_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_re", "role": "we0" }} , 
 	{ "name": "r_i_re_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_re", "role": "d0" }} , 
 	{ "name": "r_i_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_im", "role": "address0" }} , 
 	{ "name": "r_i_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_im", "role": "ce0" }} , 
 	{ "name": "r_i_im_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_im", "role": "we0" }} , 
 	{ "name": "r_i_im_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_im", "role": "d0" }} , 
 	{ "name": "q_i_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "q_i_re", "role": "address0" }} , 
 	{ "name": "q_i_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_re", "role": "ce0" }} , 
 	{ "name": "q_i_re_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_re", "role": "we0" }} , 
 	{ "name": "q_i_re_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_re", "role": "d0" }} , 
 	{ "name": "q_i_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "q_i_im", "role": "address0" }} , 
 	{ "name": "q_i_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_im", "role": "ce0" }} , 
 	{ "name": "q_i_im_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_im", "role": "we0" }} , 
 	{ "name": "q_i_im_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_im", "role": "d0" }} , 
 	{ "name": "r", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "r", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "empty", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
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
			{"Name" : "empty_49", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i {
		empty_49 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "5", "Max" : "5"}
	, {"Name" : "Interval", "Min" : "5", "Max" : "5"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	empty_49 { ap_none {  { empty_49 in_data 0 4 } } }
	r_i_re { ap_memory {  { r_i_re_address0 mem_address 1 4 }  { r_i_re_ce0 mem_ce 1 1 }  { r_i_re_we0 mem_we 1 1 }  { r_i_re_d0 mem_din 1 32 } } }
	r_i_im { ap_memory {  { r_i_im_address0 mem_address 1 4 }  { r_i_im_ce0 mem_ce 1 1 }  { r_i_im_we0 mem_we 1 1 }  { r_i_im_d0 mem_din 1 32 } } }
	matrixLeastSquaresAStrm { ap_fifo {  { matrixLeastSquaresAStrm_dout fifo_data_in 0 64 }  { matrixLeastSquaresAStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixLeastSquaresAStrm_fifo_cap fifo_update 0 5 }  { matrixLeastSquaresAStrm_empty_n fifo_status 0 1 }  { matrixLeastSquaresAStrm_read fifo_port_we 1 1 } } }
	q_i_re { ap_memory {  { q_i_re_address0 mem_address 1 4 }  { q_i_re_ce0 mem_ce 1 1 }  { q_i_re_we0 mem_we 1 1 }  { q_i_re_d0 mem_din 1 32 } } }
	q_i_im { ap_memory {  { q_i_im_address0 mem_address 1 4 }  { q_i_im_ce0 mem_ce 1 1 }  { q_i_im_we0 mem_we 1 1 }  { q_i_im_d0 mem_din 1 32 } } }
	r { ap_none {  { r in_data 0 2 } } }
	empty { ap_none {  { empty in_data 0 4 } } }
}
