set moduleName qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3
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
set C_modelName {qrf_alt<false,3,3,my_qr_iteration_qrf_traits,x_complex,x_complex<float>>_Pipelin.3}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict r_i_re { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict r_i_im { MEM_WIDTH 32 MEM_SIZE 36 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ sext_ln785 int 32 regular  }
	{ CONFIG_BATCH_CNTS_2_load int 1 regular  }
	{ rotations_0 int 64 regular {fifo 1 volatile }  }
	{ rotations_1 int 64 regular {fifo 1 volatile }  }
	{ rotations_2 int 64 regular {fifo 1 volatile }  }
	{ rotations_3 int 64 regular {fifo 1 volatile }  }
	{ rotations_4 int 64 regular {fifo 1 volatile }  }
	{ to_rot int 32 regular {fifo 1 volatile }  }
	{ to_rot_1 int 32 regular {fifo 1 volatile }  }
	{ to_rot_2 int 32 regular {fifo 1 volatile }  }
	{ r_i_re float 32 regular {array 9 { 1 1 } 1 1 }  }
	{ r_i_im float 32 regular {array 9 { 1 1 } 1 1 }  }
	{ cmp60 int 1 regular  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "sext_ln785", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "CONFIG_BATCH_CNTS_2_load", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "rotations_0", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "rotations_1", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "rotations_2", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "rotations_3", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "rotations_4", "interface" : "fifo", "bitwidth" : 64, "direction" : "WRITEONLY"} , 
 	{ "Name" : "to_rot", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "to_rot_1", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "to_rot_2", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "r_i_re", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "r_i_im", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "cmp60", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 76
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ rotations_0_din sc_out sc_lv 64 signal 2 } 
	{ rotations_0_full_n sc_in sc_logic 1 signal 2 } 
	{ rotations_0_write sc_out sc_logic 1 signal 2 } 
	{ rotations_1_din sc_out sc_lv 64 signal 3 } 
	{ rotations_1_full_n sc_in sc_logic 1 signal 3 } 
	{ rotations_1_write sc_out sc_logic 1 signal 3 } 
	{ rotations_2_din sc_out sc_lv 64 signal 4 } 
	{ rotations_2_full_n sc_in sc_logic 1 signal 4 } 
	{ rotations_2_write sc_out sc_logic 1 signal 4 } 
	{ rotations_3_din sc_out sc_lv 64 signal 5 } 
	{ rotations_3_full_n sc_in sc_logic 1 signal 5 } 
	{ rotations_3_write sc_out sc_logic 1 signal 5 } 
	{ rotations_4_din sc_out sc_lv 64 signal 6 } 
	{ rotations_4_full_n sc_in sc_logic 1 signal 6 } 
	{ rotations_4_write sc_out sc_logic 1 signal 6 } 
	{ to_rot_din sc_out sc_lv 32 signal 7 } 
	{ to_rot_full_n sc_in sc_logic 1 signal 7 } 
	{ to_rot_write sc_out sc_logic 1 signal 7 } 
	{ to_rot_1_din sc_out sc_lv 32 signal 8 } 
	{ to_rot_1_full_n sc_in sc_logic 1 signal 8 } 
	{ to_rot_1_write sc_out sc_logic 1 signal 8 } 
	{ to_rot_2_din sc_out sc_lv 32 signal 9 } 
	{ to_rot_2_full_n sc_in sc_logic 1 signal 9 } 
	{ to_rot_2_write sc_out sc_logic 1 signal 9 } 
	{ sext_ln785 sc_in sc_lv 32 signal 0 } 
	{ CONFIG_BATCH_CNTS_2_load sc_in sc_lv 1 signal 1 } 
	{ r_i_re_address0 sc_out sc_lv 4 signal 10 } 
	{ r_i_re_ce0 sc_out sc_logic 1 signal 10 } 
	{ r_i_re_q0 sc_in sc_lv 32 signal 10 } 
	{ r_i_re_address1 sc_out sc_lv 4 signal 10 } 
	{ r_i_re_ce1 sc_out sc_logic 1 signal 10 } 
	{ r_i_re_q1 sc_in sc_lv 32 signal 10 } 
	{ r_i_im_address0 sc_out sc_lv 4 signal 11 } 
	{ r_i_im_ce0 sc_out sc_logic 1 signal 11 } 
	{ r_i_im_q0 sc_in sc_lv 32 signal 11 } 
	{ r_i_im_address1 sc_out sc_lv 4 signal 11 } 
	{ r_i_im_ce1 sc_out sc_logic 1 signal 11 } 
	{ r_i_im_q1 sc_in sc_lv 32 signal 11 } 
	{ cmp60 sc_in sc_lv 1 signal 12 } 
	{ grp_fu_823_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_823_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_823_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_823_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_823_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_827_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_827_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_827_p_opcode sc_out sc_lv 2 signal -1 } 
	{ grp_fu_827_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_827_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_831_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_831_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_831_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_831_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_831_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_835_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_835_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_835_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_835_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_839_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_839_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_839_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_839_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_843_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_843_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_843_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_843_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_847_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_847_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_847_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_847_p_ce sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "rotations_0_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "rotations_0", "role": "din" }} , 
 	{ "name": "rotations_0_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_0", "role": "full_n" }} , 
 	{ "name": "rotations_0_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_0", "role": "write" }} , 
 	{ "name": "rotations_1_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "rotations_1", "role": "din" }} , 
 	{ "name": "rotations_1_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_1", "role": "full_n" }} , 
 	{ "name": "rotations_1_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_1", "role": "write" }} , 
 	{ "name": "rotations_2_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "rotations_2", "role": "din" }} , 
 	{ "name": "rotations_2_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_2", "role": "full_n" }} , 
 	{ "name": "rotations_2_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_2", "role": "write" }} , 
 	{ "name": "rotations_3_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "rotations_3", "role": "din" }} , 
 	{ "name": "rotations_3_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_3", "role": "full_n" }} , 
 	{ "name": "rotations_3_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_3", "role": "write" }} , 
 	{ "name": "rotations_4_din", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "rotations_4", "role": "din" }} , 
 	{ "name": "rotations_4_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_4", "role": "full_n" }} , 
 	{ "name": "rotations_4_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "rotations_4", "role": "write" }} , 
 	{ "name": "to_rot_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "to_rot", "role": "din" }} , 
 	{ "name": "to_rot_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "to_rot", "role": "full_n" }} , 
 	{ "name": "to_rot_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "to_rot", "role": "write" }} , 
 	{ "name": "to_rot_1_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "to_rot_1", "role": "din" }} , 
 	{ "name": "to_rot_1_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "to_rot_1", "role": "full_n" }} , 
 	{ "name": "to_rot_1_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "to_rot_1", "role": "write" }} , 
 	{ "name": "to_rot_2_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "to_rot_2", "role": "din" }} , 
 	{ "name": "to_rot_2_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "to_rot_2", "role": "full_n" }} , 
 	{ "name": "to_rot_2_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "to_rot_2", "role": "write" }} , 
 	{ "name": "sext_ln785", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sext_ln785", "role": "default" }} , 
 	{ "name": "CONFIG_BATCH_CNTS_2_load", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "CONFIG_BATCH_CNTS_2_load", "role": "default" }} , 
 	{ "name": "r_i_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_re", "role": "address0" }} , 
 	{ "name": "r_i_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_re", "role": "ce0" }} , 
 	{ "name": "r_i_re_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_re", "role": "q0" }} , 
 	{ "name": "r_i_re_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_re", "role": "address1" }} , 
 	{ "name": "r_i_re_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_re", "role": "ce1" }} , 
 	{ "name": "r_i_re_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_re", "role": "q1" }} , 
 	{ "name": "r_i_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_im", "role": "address0" }} , 
 	{ "name": "r_i_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_im", "role": "ce0" }} , 
 	{ "name": "r_i_im_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_im", "role": "q0" }} , 
 	{ "name": "r_i_im_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "r_i_im", "role": "address1" }} , 
 	{ "name": "r_i_im_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "r_i_im", "role": "ce1" }} , 
 	{ "name": "r_i_im_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "r_i_im", "role": "q1" }} , 
 	{ "name": "cmp60", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "cmp60", "role": "default" }} , 
 	{ "name": "grp_fu_823_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_823_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_823_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_823_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_823_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_823_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_823_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_823_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_823_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_823_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_827_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_827_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_827_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_827_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_827_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "grp_fu_827_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_827_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_827_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_827_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_827_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_831_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_831_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_831_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_831_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_831_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_831_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_831_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_831_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_831_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_831_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_835_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_835_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_835_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_835_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_835_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_835_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_835_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_835_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_839_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_839_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_839_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_839_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_839_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_839_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_839_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_839_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_843_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_843_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_843_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_843_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_843_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_843_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_843_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_843_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_847_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_847_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_847_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_847_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_847_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_847_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_847_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_847_p_ce", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U859", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U860", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U861", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U862", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U863", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U864", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fdiv_32ns_32ns_32_5_no_dsp_1_U865", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U866", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U867", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U868", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U869", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U870", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U871", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U872", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U873", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U874", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fcmp_32ns_32ns_1_1_no_dsp_1_U875", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsqrt_32ns_32ns_32_4_no_dsp_1_U876", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_32_1_1_U877", "Parent" : "0"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"},
	{"ID" : "24", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.frp_pipeline_valid_U", "Parent" : "0"},
	{"ID" : "25", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pf_rotations_0_U", "Parent" : "0"},
	{"ID" : "26", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pf_rotations_1_U", "Parent" : "0"},
	{"ID" : "27", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pf_rotations_2_U", "Parent" : "0"},
	{"ID" : "28", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pf_rotations_3_U", "Parent" : "0"},
	{"ID" : "29", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pf_rotations_4_U", "Parent" : "0"},
	{"ID" : "30", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pf_to_rot_1_U", "Parent" : "0"},
	{"ID" : "31", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pf_to_rot_2_U", "Parent" : "0"},
	{"ID" : "32", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pf_to_rot_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "22", "Max" : "22"}
	, {"Name" : "Interval", "Min" : "22", "Max" : "22"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	sext_ln785 { ap_none {  { sext_ln785 in_data 0 32 } } }
	CONFIG_BATCH_CNTS_2_load { ap_none {  { CONFIG_BATCH_CNTS_2_load in_data 0 1 } } }
	rotations_0 { ap_fifo {  { rotations_0_din fifo_data_in 1 64 }  { rotations_0_full_n fifo_status 0 1 }  { rotations_0_write fifo_port_we 1 1 } } }
	rotations_1 { ap_fifo {  { rotations_1_din fifo_data_in 1 64 }  { rotations_1_full_n fifo_status 0 1 }  { rotations_1_write fifo_port_we 1 1 } } }
	rotations_2 { ap_fifo {  { rotations_2_din fifo_data_in 1 64 }  { rotations_2_full_n fifo_status 0 1 }  { rotations_2_write fifo_port_we 1 1 } } }
	rotations_3 { ap_fifo {  { rotations_3_din fifo_data_in 1 64 }  { rotations_3_full_n fifo_status 0 1 }  { rotations_3_write fifo_port_we 1 1 } } }
	rotations_4 { ap_fifo {  { rotations_4_din fifo_data_in 1 64 }  { rotations_4_full_n fifo_status 0 1 }  { rotations_4_write fifo_port_we 1 1 } } }
	to_rot { ap_fifo {  { to_rot_din fifo_data_in 1 32 }  { to_rot_full_n fifo_status 0 1 }  { to_rot_write fifo_port_we 1 1 } } }
	to_rot_1 { ap_fifo {  { to_rot_1_din fifo_data_in 1 32 }  { to_rot_1_full_n fifo_status 0 1 }  { to_rot_1_write fifo_port_we 1 1 } } }
	to_rot_2 { ap_fifo {  { to_rot_2_din fifo_data_in 1 32 }  { to_rot_2_full_n fifo_status 0 1 }  { to_rot_2_write fifo_port_we 1 1 } } }
	r_i_re { ap_memory {  { r_i_re_address0 mem_address 1 4 }  { r_i_re_ce0 mem_ce 1 1 }  { r_i_re_q0 mem_dout 0 32 }  { r_i_re_address1 MemPortADDR2 1 4 }  { r_i_re_ce1 MemPortCE2 1 1 }  { r_i_re_q1 MemPortDOUT2 0 32 } } }
	r_i_im { ap_memory {  { r_i_im_address0 mem_address 1 4 }  { r_i_im_ce0 mem_ce 1 1 }  { r_i_im_q0 mem_dout 0 32 }  { r_i_im_address1 MemPortADDR2 1 4 }  { r_i_im_ce1 MemPortCE2 1 1 }  { r_i_im_q1 MemPortDOUT2 0 32 } } }
	cmp60 { ap_none {  { cmp60 in_data 0 1 } } }
}
