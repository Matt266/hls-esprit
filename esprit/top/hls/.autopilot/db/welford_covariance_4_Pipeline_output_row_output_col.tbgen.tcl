set moduleName welford_covariance_4_Pipeline_output_row_output_col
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
set C_modelName {welford_covariance<4>_Pipeline_output_row_output_col}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ R_re_load float 32 regular  }
	{ R_re_1_load float 32 regular  }
	{ R_re_2_load float 32 regular  }
	{ R_re_3_load float 32 regular  }
	{ R_re_4_load float 32 regular  }
	{ R_re_5_load float 32 regular  }
	{ R_re_6_load float 32 regular  }
	{ R_re_7_load float 32 regular  }
	{ R_re_8_load float 32 regular  }
	{ R_re_9_load float 32 regular  }
	{ R_re_10_load float 32 regular  }
	{ R_re_11_load float 32 regular  }
	{ R_re_12_load float 32 regular  }
	{ R_re_13_load float 32 regular  }
	{ R_re_14_load float 32 regular  }
	{ R_re_15_load float 32 regular  }
	{ R_im_load float 32 regular  }
	{ R_im_1_load float 32 regular  }
	{ R_im_2_load float 32 regular  }
	{ R_im_3_load float 32 regular  }
	{ R_im_4_load float 32 regular  }
	{ R_im_5_load float 32 regular  }
	{ R_im_6_load float 32 regular  }
	{ R_im_7_load float 32 regular  }
	{ R_im_8_load float 32 regular  }
	{ R_im_9_load float 32 regular  }
	{ R_im_10_load float 32 regular  }
	{ R_im_11_load float 32 regular  }
	{ R_im_12_load float 32 regular  }
	{ R_im_13_load float 32 regular  }
	{ R_im_14_load float 32 regular  }
	{ R_im_15_load float 32 regular  }
	{ conv1_i float 32 regular  }
	{ matrixCovarianceStrm int 64 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "R_re_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_1_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_2_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_3_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_4_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_5_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_6_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_7_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_8_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_9_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_10_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_11_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_12_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_13_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_14_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_re_15_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_1_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_2_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_3_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_4_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_5_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_6_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_7_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_8_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_9_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_10_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_11_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_12_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_13_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_14_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_15_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "conv1_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "matrixCovarianceStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 52
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixCovarianceStrm_din sc_out sc_lv 64 signal 33 } 
	{ matrixCovarianceStrm_num_data_valid sc_in sc_lv 5 signal 33 } 
	{ matrixCovarianceStrm_fifo_cap sc_in sc_lv 5 signal 33 } 
	{ matrixCovarianceStrm_full_n sc_in sc_logic 1 signal 33 } 
	{ matrixCovarianceStrm_write sc_out sc_logic 1 signal 33 } 
	{ R_re_load sc_in sc_lv 32 signal 0 } 
	{ R_re_1_load sc_in sc_lv 32 signal 1 } 
	{ R_re_2_load sc_in sc_lv 32 signal 2 } 
	{ R_re_3_load sc_in sc_lv 32 signal 3 } 
	{ R_re_4_load sc_in sc_lv 32 signal 4 } 
	{ R_re_5_load sc_in sc_lv 32 signal 5 } 
	{ R_re_6_load sc_in sc_lv 32 signal 6 } 
	{ R_re_7_load sc_in sc_lv 32 signal 7 } 
	{ R_re_8_load sc_in sc_lv 32 signal 8 } 
	{ R_re_9_load sc_in sc_lv 32 signal 9 } 
	{ R_re_10_load sc_in sc_lv 32 signal 10 } 
	{ R_re_11_load sc_in sc_lv 32 signal 11 } 
	{ R_re_12_load sc_in sc_lv 32 signal 12 } 
	{ R_re_13_load sc_in sc_lv 32 signal 13 } 
	{ R_re_14_load sc_in sc_lv 32 signal 14 } 
	{ R_re_15_load sc_in sc_lv 32 signal 15 } 
	{ R_im_load sc_in sc_lv 32 signal 16 } 
	{ R_im_1_load sc_in sc_lv 32 signal 17 } 
	{ R_im_2_load sc_in sc_lv 32 signal 18 } 
	{ R_im_3_load sc_in sc_lv 32 signal 19 } 
	{ R_im_4_load sc_in sc_lv 32 signal 20 } 
	{ R_im_5_load sc_in sc_lv 32 signal 21 } 
	{ R_im_6_load sc_in sc_lv 32 signal 22 } 
	{ R_im_7_load sc_in sc_lv 32 signal 23 } 
	{ R_im_8_load sc_in sc_lv 32 signal 24 } 
	{ R_im_9_load sc_in sc_lv 32 signal 25 } 
	{ R_im_10_load sc_in sc_lv 32 signal 26 } 
	{ R_im_11_load sc_in sc_lv 32 signal 27 } 
	{ R_im_12_load sc_in sc_lv 32 signal 28 } 
	{ R_im_13_load sc_in sc_lv 32 signal 29 } 
	{ R_im_14_load sc_in sc_lv 32 signal 30 } 
	{ R_im_15_load sc_in sc_lv 32 signal 31 } 
	{ conv1_i sc_in sc_lv 32 signal 32 } 
	{ grp_fu_1999_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1999_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1999_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_1999_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_2003_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2003_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2003_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_2003_p_ce sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixCovarianceStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "din" }} , 
 	{ "name": "matrixCovarianceStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "num_data_valid" }} , 
 	{ "name": "matrixCovarianceStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "fifo_cap" }} , 
 	{ "name": "matrixCovarianceStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "full_n" }} , 
 	{ "name": "matrixCovarianceStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixCovarianceStrm", "role": "write" }} , 
 	{ "name": "R_re_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_load", "role": "default" }} , 
 	{ "name": "R_re_1_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_1_load", "role": "default" }} , 
 	{ "name": "R_re_2_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_2_load", "role": "default" }} , 
 	{ "name": "R_re_3_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_3_load", "role": "default" }} , 
 	{ "name": "R_re_4_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_4_load", "role": "default" }} , 
 	{ "name": "R_re_5_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_5_load", "role": "default" }} , 
 	{ "name": "R_re_6_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_6_load", "role": "default" }} , 
 	{ "name": "R_re_7_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_7_load", "role": "default" }} , 
 	{ "name": "R_re_8_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_8_load", "role": "default" }} , 
 	{ "name": "R_re_9_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_9_load", "role": "default" }} , 
 	{ "name": "R_re_10_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_10_load", "role": "default" }} , 
 	{ "name": "R_re_11_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_11_load", "role": "default" }} , 
 	{ "name": "R_re_12_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_12_load", "role": "default" }} , 
 	{ "name": "R_re_13_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_13_load", "role": "default" }} , 
 	{ "name": "R_re_14_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_14_load", "role": "default" }} , 
 	{ "name": "R_re_15_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_15_load", "role": "default" }} , 
 	{ "name": "R_im_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_load", "role": "default" }} , 
 	{ "name": "R_im_1_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_1_load", "role": "default" }} , 
 	{ "name": "R_im_2_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_2_load", "role": "default" }} , 
 	{ "name": "R_im_3_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_3_load", "role": "default" }} , 
 	{ "name": "R_im_4_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_4_load", "role": "default" }} , 
 	{ "name": "R_im_5_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_5_load", "role": "default" }} , 
 	{ "name": "R_im_6_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_6_load", "role": "default" }} , 
 	{ "name": "R_im_7_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_7_load", "role": "default" }} , 
 	{ "name": "R_im_8_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_8_load", "role": "default" }} , 
 	{ "name": "R_im_9_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_9_load", "role": "default" }} , 
 	{ "name": "R_im_10_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_10_load", "role": "default" }} , 
 	{ "name": "R_im_11_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_11_load", "role": "default" }} , 
 	{ "name": "R_im_12_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_12_load", "role": "default" }} , 
 	{ "name": "R_im_13_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_13_load", "role": "default" }} , 
 	{ "name": "R_im_14_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_14_load", "role": "default" }} , 
 	{ "name": "R_im_15_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_15_load", "role": "default" }} , 
 	{ "name": "conv1_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "conv1_i", "role": "default" }} , 
 	{ "name": "grp_fu_1999_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1999_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_1999_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1999_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_1999_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1999_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_1999_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1999_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_2003_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2003_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_2003_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2003_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_2003_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2003_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_2003_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2003_p_ce", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11"],
		"CDFG" : "welford_covariance_4_Pipeline_output_row_output_col",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "27", "EstimateLatencyMax" : "27",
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
			{"Name" : "conv1_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "output_row_output_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter10", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter10", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U212", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U213", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U214", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U215", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U216", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U217", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U218", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U219", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U220", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U221", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		conv1_i {Type I LastRead 0 FirstWrite -1}
		matrixCovarianceStrm {Type O LastRead -1 FirstWrite 10}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "27", "Max" : "27"}
	, {"Name" : "Interval", "Min" : "27", "Max" : "27"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	R_re_load { ap_none {  { R_re_load in_data 0 32 } } }
	R_re_1_load { ap_none {  { R_re_1_load in_data 0 32 } } }
	R_re_2_load { ap_none {  { R_re_2_load in_data 0 32 } } }
	R_re_3_load { ap_none {  { R_re_3_load in_data 0 32 } } }
	R_re_4_load { ap_none {  { R_re_4_load in_data 0 32 } } }
	R_re_5_load { ap_none {  { R_re_5_load in_data 0 32 } } }
	R_re_6_load { ap_none {  { R_re_6_load in_data 0 32 } } }
	R_re_7_load { ap_none {  { R_re_7_load in_data 0 32 } } }
	R_re_8_load { ap_none {  { R_re_8_load in_data 0 32 } } }
	R_re_9_load { ap_none {  { R_re_9_load in_data 0 32 } } }
	R_re_10_load { ap_none {  { R_re_10_load in_data 0 32 } } }
	R_re_11_load { ap_none {  { R_re_11_load in_data 0 32 } } }
	R_re_12_load { ap_none {  { R_re_12_load in_data 0 32 } } }
	R_re_13_load { ap_none {  { R_re_13_load in_data 0 32 } } }
	R_re_14_load { ap_none {  { R_re_14_load in_data 0 32 } } }
	R_re_15_load { ap_none {  { R_re_15_load in_data 0 32 } } }
	R_im_load { ap_none {  { R_im_load in_data 0 32 } } }
	R_im_1_load { ap_none {  { R_im_1_load in_data 0 32 } } }
	R_im_2_load { ap_none {  { R_im_2_load in_data 0 32 } } }
	R_im_3_load { ap_none {  { R_im_3_load in_data 0 32 } } }
	R_im_4_load { ap_none {  { R_im_4_load in_data 0 32 } } }
	R_im_5_load { ap_none {  { R_im_5_load in_data 0 32 } } }
	R_im_6_load { ap_none {  { R_im_6_load in_data 0 32 } } }
	R_im_7_load { ap_none {  { R_im_7_load in_data 0 32 } } }
	R_im_8_load { ap_none {  { R_im_8_load in_data 0 32 } } }
	R_im_9_load { ap_none {  { R_im_9_load in_data 0 32 } } }
	R_im_10_load { ap_none {  { R_im_10_load in_data 0 32 } } }
	R_im_11_load { ap_none {  { R_im_11_load in_data 0 32 } } }
	R_im_12_load { ap_none {  { R_im_12_load in_data 0 32 } } }
	R_im_13_load { ap_none {  { R_im_13_load in_data 0 32 } } }
	R_im_14_load { ap_none {  { R_im_14_load in_data 0 32 } } }
	R_im_15_load { ap_none {  { R_im_15_load in_data 0 32 } } }
	conv1_i { ap_none {  { conv1_i in_data 0 32 } } }
	matrixCovarianceStrm { ap_fifo {  { matrixCovarianceStrm_din fifo_data_in 1 64 }  { matrixCovarianceStrm_num_data_valid fifo_status_num_data_valid 0 5 }  { matrixCovarianceStrm_fifo_cap fifo_update 0 5 }  { matrixCovarianceStrm_full_n fifo_status 0 1 }  { matrixCovarianceStrm_write fifo_port_we 1 1 } } }
}
