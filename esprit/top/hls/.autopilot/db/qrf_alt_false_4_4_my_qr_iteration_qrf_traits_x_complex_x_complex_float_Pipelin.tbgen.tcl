set moduleName qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin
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
set C_modelName {qrf_alt<false,4,4,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict q_i_re { MEM_WIDTH 32 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict q_i_im { MEM_WIDTH 32 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict r_i_re { MEM_WIDTH 32 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict r_i_im { MEM_WIDTH 32 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ zext_ln842 int 4 regular  }
	{ q_i_re float 32 regular {array 16 { 2 2 } 1 1 }  }
	{ zext_ln842_1 int 4 regular  }
	{ q_i_im float 32 regular {array 16 { 2 2 } 1 1 }  }
	{ G_delay_re float 32 regular  }
	{ G_delay_im float 32 regular  }
	{ G_delay_re_10 float 32 regular  }
	{ G_delay_im_10 float 32 regular  }
	{ G_delay_re_11 float 32 regular  }
	{ G_delay_im_11 float 32 regular  }
	{ G_delay_re_12 float 32 regular  }
	{ G_delay_im_12 float 32 regular  }
	{ r_i_re float 32 regular {array 16 { 2 2 } 1 1 }  }
	{ r_i_im float 32 regular {array 16 { 2 2 } 1 1 }  }
	{ rot_col int 32 regular  }
	{ empty float 32 regular  }
	{ cmp60 int 1 regular  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "zext_ln842", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "q_i_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "zext_ln842_1", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "q_i_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "G_delay_re", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "G_delay_im", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "G_delay_re_10", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "G_delay_im_10", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "G_delay_re_11", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "G_delay_im_11", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "G_delay_re_12", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "G_delay_im_12", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "r_i_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "r_i_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "rot_col", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "cmp60", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 90
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ zext_ln842 sc_in sc_lv 4 signal 0 } 
	{ q_i_re_address0 sc_out sc_lv 4 signal 1 } 
	{ q_i_re_ce0 sc_out sc_logic 1 signal 1 } 
	{ q_i_re_we0 sc_out sc_logic 1 signal 1 } 
	{ q_i_re_d0 sc_out sc_lv 32 signal 1 } 
	{ q_i_re_q0 sc_in sc_lv 32 signal 1 } 
	{ q_i_re_address1 sc_out sc_lv 4 signal 1 } 
	{ q_i_re_ce1 sc_out sc_logic 1 signal 1 } 
	{ q_i_re_we1 sc_out sc_logic 1 signal 1 } 
	{ q_i_re_d1 sc_out sc_lv 32 signal 1 } 
	{ q_i_re_q1 sc_in sc_lv 32 signal 1 } 
	{ zext_ln842_1 sc_in sc_lv 4 signal 2 } 
	{ q_i_im_address0 sc_out sc_lv 4 signal 3 } 
	{ q_i_im_ce0 sc_out sc_logic 1 signal 3 } 
	{ q_i_im_we0 sc_out sc_logic 1 signal 3 } 
	{ q_i_im_d0 sc_out sc_lv 32 signal 3 } 
	{ q_i_im_q0 sc_in sc_lv 32 signal 3 } 
	{ q_i_im_address1 sc_out sc_lv 4 signal 3 } 
	{ q_i_im_ce1 sc_out sc_logic 1 signal 3 } 
	{ q_i_im_we1 sc_out sc_logic 1 signal 3 } 
	{ q_i_im_d1 sc_out sc_lv 32 signal 3 } 
	{ q_i_im_q1 sc_in sc_lv 32 signal 3 } 
	{ G_delay_re sc_in sc_lv 32 signal 4 } 
	{ G_delay_im sc_in sc_lv 32 signal 5 } 
	{ G_delay_re_10 sc_in sc_lv 32 signal 6 } 
	{ G_delay_im_10 sc_in sc_lv 32 signal 7 } 
	{ G_delay_re_11 sc_in sc_lv 32 signal 8 } 
	{ G_delay_im_11 sc_in sc_lv 32 signal 9 } 
	{ G_delay_re_12 sc_in sc_lv 32 signal 10 } 
	{ G_delay_im_12 sc_in sc_lv 32 signal 11 } 
	{ r_i_re_address0 sc_out sc_lv 4 signal 12 } 
	{ r_i_re_ce0 sc_out sc_logic 1 signal 12 } 
	{ r_i_re_we0 sc_out sc_logic 1 signal 12 } 
	{ r_i_re_d0 sc_out sc_lv 32 signal 12 } 
	{ r_i_re_q0 sc_in sc_lv 32 signal 12 } 
	{ r_i_re_address1 sc_out sc_lv 4 signal 12 } 
	{ r_i_re_ce1 sc_out sc_logic 1 signal 12 } 
	{ r_i_re_we1 sc_out sc_logic 1 signal 12 } 
	{ r_i_re_d1 sc_out sc_lv 32 signal 12 } 
	{ r_i_re_q1 sc_in sc_lv 32 signal 12 } 
	{ r_i_im_address0 sc_out sc_lv 4 signal 13 } 
	{ r_i_im_ce0 sc_out sc_logic 1 signal 13 } 
	{ r_i_im_we0 sc_out sc_logic 1 signal 13 } 
	{ r_i_im_d0 sc_out sc_lv 32 signal 13 } 
	{ r_i_im_q0 sc_in sc_lv 32 signal 13 } 
	{ r_i_im_address1 sc_out sc_lv 4 signal 13 } 
	{ r_i_im_ce1 sc_out sc_logic 1 signal 13 } 
	{ r_i_im_we1 sc_out sc_logic 1 signal 13 } 
	{ r_i_im_d1 sc_out sc_lv 32 signal 13 } 
	{ r_i_im_q1 sc_in sc_lv 32 signal 13 } 
	{ rot_col sc_in sc_lv 32 signal 14 } 
	{ empty sc_in sc_lv 32 signal 15 } 
	{ cmp60 sc_in sc_lv 1 signal 16 } 
	{ grp_fu_828_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_828_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_828_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_828_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_828_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_832_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_832_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_832_p_opcode sc_out sc_lv 2 signal -1 } 
	{ grp_fu_832_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_832_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_836_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_836_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_836_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_836_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_836_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_840_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_840_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_840_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_840_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_844_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_844_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_844_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_844_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_848_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_848_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_848_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_848_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_852_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_852_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_852_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_852_p_ce sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "zext_ln842", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "zext_ln842", "role": "default" }} , 
 	{ "name": "q_i_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "q_i_re", "role": "address0" }} , 
 	{ "name": "q_i_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_re", "role": "ce0" }} , 
 	{ "name": "q_i_re_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_re", "role": "we0" }} , 
 	{ "name": "q_i_re_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_re", "role": "d0" }} , 
 	{ "name": "q_i_re_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_re", "role": "q0" }} , 
 	{ "name": "q_i_re_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "q_i_re", "role": "address1" }} , 
 	{ "name": "q_i_re_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_re", "role": "ce1" }} , 
 	{ "name": "q_i_re_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_re", "role": "we1" }} , 
 	{ "name": "q_i_re_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_re", "role": "d1" }} , 
 	{ "name": "q_i_re_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_re", "role": "q1" }} , 
 	{ "name": "zext_ln842_1", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "zext_ln842_1", "role": "default" }} , 
 	{ "name": "q_i_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "q_i_im", "role": "address0" }} , 
 	{ "name": "q_i_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_im", "role": "ce0" }} , 
 	{ "name": "q_i_im_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_im", "role": "we0" }} , 
 	{ "name": "q_i_im_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_im", "role": "d0" }} , 
 	{ "name": "q_i_im_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_im", "role": "q0" }} , 
 	{ "name": "q_i_im_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "q_i_im", "role": "address1" }} , 
 	{ "name": "q_i_im_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_im", "role": "ce1" }} , 
 	{ "name": "q_i_im_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "q_i_im", "role": "we1" }} , 
 	{ "name": "q_i_im_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_im", "role": "d1" }} , 
 	{ "name": "q_i_im_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "q_i_im", "role": "q1" }} , 
 	{ "name": "G_delay_re", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "G_delay_re", "role": "default" }} , 
 	{ "name": "G_delay_im", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "G_delay_im", "role": "default" }} , 
 	{ "name": "G_delay_re_10", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "G_delay_re_10", "role": "default" }} , 
 	{ "name": "G_delay_im_10", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "G_delay_im_10", "role": "default" }} , 
 	{ "name": "G_delay_re_11", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "G_delay_re_11", "role": "default" }} , 
 	{ "name": "G_delay_im_11", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "G_delay_im_11", "role": "default" }} , 
 	{ "name": "G_delay_re_12", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "G_delay_re_12", "role": "default" }} , 
 	{ "name": "G_delay_im_12", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "G_delay_im_12", "role": "default" }} , 
 	{ "name": "r_i_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_re", "role": "address0" }} , 
 	{ "name": "r_i_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_re", "role": "ce0" }} , 
 	{ "name": "r_i_re_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_re", "role": "we0" }} , 
 	{ "name": "r_i_re_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_re", "role": "d0" }} , 
 	{ "name": "r_i_re_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_re", "role": "q0" }} , 
 	{ "name": "r_i_re_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_re", "role": "address1" }} , 
 	{ "name": "r_i_re_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_re", "role": "ce1" }} , 
 	{ "name": "r_i_re_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_re", "role": "we1" }} , 
 	{ "name": "r_i_re_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_re", "role": "d1" }} , 
 	{ "name": "r_i_re_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_re", "role": "q1" }} , 
 	{ "name": "r_i_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_im", "role": "address0" }} , 
 	{ "name": "r_i_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_im", "role": "ce0" }} , 
 	{ "name": "r_i_im_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_im", "role": "we0" }} , 
 	{ "name": "r_i_im_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_im", "role": "d0" }} , 
 	{ "name": "r_i_im_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_im", "role": "q0" }} , 
 	{ "name": "r_i_im_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_im", "role": "address1" }} , 
 	{ "name": "r_i_im_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_im", "role": "ce1" }} , 
 	{ "name": "r_i_im_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_im", "role": "we1" }} , 
 	{ "name": "r_i_im_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_im", "role": "d1" }} , 
 	{ "name": "r_i_im_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_im", "role": "q1" }} , 
 	{ "name": "rot_col", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "rot_col", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "cmp60", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "cmp60", "role": "default" }} , 
 	{ "name": "grp_fu_828_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_828_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_828_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_828_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_828_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_828_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_828_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_828_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_828_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_828_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_832_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_832_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_832_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_832_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_832_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "grp_fu_832_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_832_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_832_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_832_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_832_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_836_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_836_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_836_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_836_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_836_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_836_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_836_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_836_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_836_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_836_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_840_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_840_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_840_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_840_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_840_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_840_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_840_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_840_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_844_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_844_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_844_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_844_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_844_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_844_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_844_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_844_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_848_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_848_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_848_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_848_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_848_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_848_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_848_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_848_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_852_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_852_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_852_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_852_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_852_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_852_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_852_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_852_p_ce", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "23", "EstimateLatencyMax" : "23",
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
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter7", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter7", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U334", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.faddfsub_32ns_32ns_32_4_full_dsp_1_U335", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U336", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U337", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U338", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U339", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U340", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U341", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U342", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U347", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U348", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U349", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U350", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U351", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U352", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U353", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U354", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U355", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U356", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U357", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U358", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin {
		zext_ln842 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 13}
		zext_ln842_1 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 13}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_10 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_10 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_11 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_11 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_12 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_12 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 13}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "23", "Max" : "23"}
	, {"Name" : "Interval", "Min" : "23", "Max" : "23"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	zext_ln842 { ap_none {  { zext_ln842 in_data 0 4 } } }
	q_i_re { ap_memory {  { q_i_re_address0 mem_address 1 4 }  { q_i_re_ce0 mem_ce 1 1 }  { q_i_re_we0 mem_we 1 1 }  { q_i_re_d0 mem_din 1 32 }  { q_i_re_q0 mem_dout 0 32 }  { q_i_re_address1 MemPortADDR2 1 4 }  { q_i_re_ce1 MemPortCE2 1 1 }  { q_i_re_we1 MemPortWE2 1 1 }  { q_i_re_d1 MemPortDIN2 1 32 }  { q_i_re_q1 MemPortDOUT2 0 32 } } }
	zext_ln842_1 { ap_none {  { zext_ln842_1 in_data 0 4 } } }
	q_i_im { ap_memory {  { q_i_im_address0 mem_address 1 4 }  { q_i_im_ce0 mem_ce 1 1 }  { q_i_im_we0 mem_we 1 1 }  { q_i_im_d0 mem_din 1 32 }  { q_i_im_q0 mem_dout 0 32 }  { q_i_im_address1 MemPortADDR2 1 4 }  { q_i_im_ce1 MemPortCE2 1 1 }  { q_i_im_we1 MemPortWE2 1 1 }  { q_i_im_d1 MemPortDIN2 1 32 }  { q_i_im_q1 MemPortDOUT2 0 32 } } }
	G_delay_re { ap_none {  { G_delay_re in_data 0 32 } } }
	G_delay_im { ap_none {  { G_delay_im in_data 0 32 } } }
	G_delay_re_10 { ap_none {  { G_delay_re_10 in_data 0 32 } } }
	G_delay_im_10 { ap_none {  { G_delay_im_10 in_data 0 32 } } }
	G_delay_re_11 { ap_none {  { G_delay_re_11 in_data 0 32 } } }
	G_delay_im_11 { ap_none {  { G_delay_im_11 in_data 0 32 } } }
	G_delay_re_12 { ap_none {  { G_delay_re_12 in_data 0 32 } } }
	G_delay_im_12 { ap_none {  { G_delay_im_12 in_data 0 32 } } }
	r_i_re { ap_memory {  { r_i_re_address0 mem_address 1 4 }  { r_i_re_ce0 mem_ce 1 1 }  { r_i_re_we0 mem_we 1 1 }  { r_i_re_d0 mem_din 1 32 }  { r_i_re_q0 mem_dout 0 32 }  { r_i_re_address1 MemPortADDR2 1 4 }  { r_i_re_ce1 MemPortCE2 1 1 }  { r_i_re_we1 MemPortWE2 1 1 }  { r_i_re_d1 MemPortDIN2 1 32 }  { r_i_re_q1 MemPortDOUT2 0 32 } } }
	r_i_im { ap_memory {  { r_i_im_address0 mem_address 1 4 }  { r_i_im_ce0 mem_ce 1 1 }  { r_i_im_we0 mem_we 1 1 }  { r_i_im_d0 mem_din 1 32 }  { r_i_im_q0 mem_dout 0 32 }  { r_i_im_address1 MemPortADDR2 1 4 }  { r_i_im_ce1 MemPortCE2 1 1 }  { r_i_im_we1 MemPortWE2 1 1 }  { r_i_im_d1 MemPortDIN2 1 32 }  { r_i_im_q1 MemPortDOUT2 0 32 } } }
	rot_col { ap_none {  { rot_col in_data 0 32 } } }
	empty { ap_none {  { empty in_data 0 32 } } }
	cmp60 { ap_none {  { cmp60 in_data 0 1 } } }
}
