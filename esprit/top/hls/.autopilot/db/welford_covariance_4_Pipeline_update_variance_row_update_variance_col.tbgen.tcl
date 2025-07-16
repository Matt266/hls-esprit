set moduleName welford_covariance_4_Pipeline_update_variance_row_update_variance_col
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
set C_modelName {welford_covariance<4>_Pipeline_update_variance_row_update_variance_col}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ R_re float 32 regular {pointer 2}  }
	{ R_im float 32 regular {pointer 2}  }
	{ mux_case_0352_i_reload float 32 regular  }
	{ mux_case_1356_i_reload float 32 regular  }
	{ mux_case_2362_i_reload float 32 regular  }
	{ mux_case_3368_i_reload float 32 regular  }
	{ mux_case_0172374_i_reload float 32 regular  }
	{ mux_case_1173378_i_reload float 32 regular  }
	{ mux_case_2174384_i_reload float 32 regular  }
	{ mux_case_3175390_i_reload float 32 regular  }
	{ mux_case_0176396_i float 32 regular  }
	{ mux_case_1177400_i float 32 regular  }
	{ mux_case_2178406_i float 32 regular  }
	{ mux_case_3179412_i float 32 regular  }
	{ mux_case_0180418_i float 32 regular  }
	{ mux_case_1181422_i float 32 regular  }
	{ mux_case_2182428_i float 32 regular  }
	{ mux_case_3183434_i float 32 regular  }
	{ R_im_15 float 32 regular {pointer 2}  }
	{ R_im_14 float 32 regular {pointer 2}  }
	{ R_im_13 float 32 regular {pointer 2}  }
	{ R_im_12 float 32 regular {pointer 2}  }
	{ R_im_11 float 32 regular {pointer 2}  }
	{ R_im_10 float 32 regular {pointer 2}  }
	{ R_im_9 float 32 regular {pointer 2}  }
	{ R_im_8 float 32 regular {pointer 2}  }
	{ R_im_7 float 32 regular {pointer 2}  }
	{ R_im_6 float 32 regular {pointer 2}  }
	{ R_im_5 float 32 regular {pointer 2}  }
	{ R_im_4 float 32 regular {pointer 2}  }
	{ R_im_3 float 32 regular {pointer 2}  }
	{ R_im_2 float 32 regular {pointer 2}  }
	{ R_im_1 float 32 regular {pointer 2}  }
	{ R_re_15 float 32 regular {pointer 2}  }
	{ R_re_14 float 32 regular {pointer 2}  }
	{ R_re_13 float 32 regular {pointer 2}  }
	{ R_re_12 float 32 regular {pointer 2}  }
	{ R_re_11 float 32 regular {pointer 2}  }
	{ R_re_10 float 32 regular {pointer 2}  }
	{ R_re_9 float 32 regular {pointer 2}  }
	{ R_re_8 float 32 regular {pointer 2}  }
	{ R_re_7 float 32 regular {pointer 2}  }
	{ R_re_6 float 32 regular {pointer 2}  }
	{ R_re_5 float 32 regular {pointer 2}  }
	{ R_re_4 float 32 regular {pointer 2}  }
	{ R_re_3 float 32 regular {pointer 2}  }
	{ R_re_2 float 32 regular {pointer 2}  }
	{ R_re_1 float 32 regular {pointer 2}  }
	{ mux_case_0208465_i_reload float 32 regular  }
	{ mux_case_1209470_i_reload float 32 regular  }
	{ mux_case_2210477_i_reload float 32 regular  }
	{ mux_case_3211484_i_reload float 32 regular  }
	{ mux_case_0212491_i_reload float 32 regular  }
	{ mux_case_1213496_i_reload float 32 regular  }
	{ mux_case_2214503_i_reload float 32 regular  }
	{ mux_case_3215510_i_reload float 32 regular  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "R_re", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "mux_case_0352_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1356_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2362_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3368_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0172374_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1173378_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2174384_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3175390_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0176396_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1177400_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2178406_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3179412_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0180418_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1181422_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2182428_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3183434_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "R_im_15", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_14", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_13", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_12", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_11", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_10", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_9", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_8", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_7", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_6", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_5", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_4", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_3", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_im_1", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_15", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_14", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_13", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_12", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_11", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_10", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_9", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_8", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_7", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_6", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_5", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_4", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_3", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "R_re_1", "interface" : "wire", "bitwidth" : 32, "direction" : "READWRITE"} , 
 	{ "Name" : "mux_case_0208465_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1209470_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2210477_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3211484_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0212491_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1213496_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2214503_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3215510_i_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 146
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ R_re_i sc_in sc_lv 32 signal 0 } 
	{ R_re_o sc_out sc_lv 32 signal 0 } 
	{ R_re_o_ap_vld sc_out sc_logic 1 outvld 0 } 
	{ R_im_i sc_in sc_lv 32 signal 1 } 
	{ R_im_o sc_out sc_lv 32 signal 1 } 
	{ R_im_o_ap_vld sc_out sc_logic 1 outvld 1 } 
	{ mux_case_0352_i_reload sc_in sc_lv 32 signal 2 } 
	{ mux_case_1356_i_reload sc_in sc_lv 32 signal 3 } 
	{ mux_case_2362_i_reload sc_in sc_lv 32 signal 4 } 
	{ mux_case_3368_i_reload sc_in sc_lv 32 signal 5 } 
	{ mux_case_0172374_i_reload sc_in sc_lv 32 signal 6 } 
	{ mux_case_1173378_i_reload sc_in sc_lv 32 signal 7 } 
	{ mux_case_2174384_i_reload sc_in sc_lv 32 signal 8 } 
	{ mux_case_3175390_i_reload sc_in sc_lv 32 signal 9 } 
	{ mux_case_0176396_i sc_in sc_lv 32 signal 10 } 
	{ mux_case_1177400_i sc_in sc_lv 32 signal 11 } 
	{ mux_case_2178406_i sc_in sc_lv 32 signal 12 } 
	{ mux_case_3179412_i sc_in sc_lv 32 signal 13 } 
	{ mux_case_0180418_i sc_in sc_lv 32 signal 14 } 
	{ mux_case_1181422_i sc_in sc_lv 32 signal 15 } 
	{ mux_case_2182428_i sc_in sc_lv 32 signal 16 } 
	{ mux_case_3183434_i sc_in sc_lv 32 signal 17 } 
	{ R_im_15_i sc_in sc_lv 32 signal 18 } 
	{ R_im_15_o sc_out sc_lv 32 signal 18 } 
	{ R_im_15_o_ap_vld sc_out sc_logic 1 outvld 18 } 
	{ R_im_14_i sc_in sc_lv 32 signal 19 } 
	{ R_im_14_o sc_out sc_lv 32 signal 19 } 
	{ R_im_14_o_ap_vld sc_out sc_logic 1 outvld 19 } 
	{ R_im_13_i sc_in sc_lv 32 signal 20 } 
	{ R_im_13_o sc_out sc_lv 32 signal 20 } 
	{ R_im_13_o_ap_vld sc_out sc_logic 1 outvld 20 } 
	{ R_im_12_i sc_in sc_lv 32 signal 21 } 
	{ R_im_12_o sc_out sc_lv 32 signal 21 } 
	{ R_im_12_o_ap_vld sc_out sc_logic 1 outvld 21 } 
	{ R_im_11_i sc_in sc_lv 32 signal 22 } 
	{ R_im_11_o sc_out sc_lv 32 signal 22 } 
	{ R_im_11_o_ap_vld sc_out sc_logic 1 outvld 22 } 
	{ R_im_10_i sc_in sc_lv 32 signal 23 } 
	{ R_im_10_o sc_out sc_lv 32 signal 23 } 
	{ R_im_10_o_ap_vld sc_out sc_logic 1 outvld 23 } 
	{ R_im_9_i sc_in sc_lv 32 signal 24 } 
	{ R_im_9_o sc_out sc_lv 32 signal 24 } 
	{ R_im_9_o_ap_vld sc_out sc_logic 1 outvld 24 } 
	{ R_im_8_i sc_in sc_lv 32 signal 25 } 
	{ R_im_8_o sc_out sc_lv 32 signal 25 } 
	{ R_im_8_o_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ R_im_7_i sc_in sc_lv 32 signal 26 } 
	{ R_im_7_o sc_out sc_lv 32 signal 26 } 
	{ R_im_7_o_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ R_im_6_i sc_in sc_lv 32 signal 27 } 
	{ R_im_6_o sc_out sc_lv 32 signal 27 } 
	{ R_im_6_o_ap_vld sc_out sc_logic 1 outvld 27 } 
	{ R_im_5_i sc_in sc_lv 32 signal 28 } 
	{ R_im_5_o sc_out sc_lv 32 signal 28 } 
	{ R_im_5_o_ap_vld sc_out sc_logic 1 outvld 28 } 
	{ R_im_4_i sc_in sc_lv 32 signal 29 } 
	{ R_im_4_o sc_out sc_lv 32 signal 29 } 
	{ R_im_4_o_ap_vld sc_out sc_logic 1 outvld 29 } 
	{ R_im_3_i sc_in sc_lv 32 signal 30 } 
	{ R_im_3_o sc_out sc_lv 32 signal 30 } 
	{ R_im_3_o_ap_vld sc_out sc_logic 1 outvld 30 } 
	{ R_im_2_i sc_in sc_lv 32 signal 31 } 
	{ R_im_2_o sc_out sc_lv 32 signal 31 } 
	{ R_im_2_o_ap_vld sc_out sc_logic 1 outvld 31 } 
	{ R_im_1_i sc_in sc_lv 32 signal 32 } 
	{ R_im_1_o sc_out sc_lv 32 signal 32 } 
	{ R_im_1_o_ap_vld sc_out sc_logic 1 outvld 32 } 
	{ R_re_15_i sc_in sc_lv 32 signal 33 } 
	{ R_re_15_o sc_out sc_lv 32 signal 33 } 
	{ R_re_15_o_ap_vld sc_out sc_logic 1 outvld 33 } 
	{ R_re_14_i sc_in sc_lv 32 signal 34 } 
	{ R_re_14_o sc_out sc_lv 32 signal 34 } 
	{ R_re_14_o_ap_vld sc_out sc_logic 1 outvld 34 } 
	{ R_re_13_i sc_in sc_lv 32 signal 35 } 
	{ R_re_13_o sc_out sc_lv 32 signal 35 } 
	{ R_re_13_o_ap_vld sc_out sc_logic 1 outvld 35 } 
	{ R_re_12_i sc_in sc_lv 32 signal 36 } 
	{ R_re_12_o sc_out sc_lv 32 signal 36 } 
	{ R_re_12_o_ap_vld sc_out sc_logic 1 outvld 36 } 
	{ R_re_11_i sc_in sc_lv 32 signal 37 } 
	{ R_re_11_o sc_out sc_lv 32 signal 37 } 
	{ R_re_11_o_ap_vld sc_out sc_logic 1 outvld 37 } 
	{ R_re_10_i sc_in sc_lv 32 signal 38 } 
	{ R_re_10_o sc_out sc_lv 32 signal 38 } 
	{ R_re_10_o_ap_vld sc_out sc_logic 1 outvld 38 } 
	{ R_re_9_i sc_in sc_lv 32 signal 39 } 
	{ R_re_9_o sc_out sc_lv 32 signal 39 } 
	{ R_re_9_o_ap_vld sc_out sc_logic 1 outvld 39 } 
	{ R_re_8_i sc_in sc_lv 32 signal 40 } 
	{ R_re_8_o sc_out sc_lv 32 signal 40 } 
	{ R_re_8_o_ap_vld sc_out sc_logic 1 outvld 40 } 
	{ R_re_7_i sc_in sc_lv 32 signal 41 } 
	{ R_re_7_o sc_out sc_lv 32 signal 41 } 
	{ R_re_7_o_ap_vld sc_out sc_logic 1 outvld 41 } 
	{ R_re_6_i sc_in sc_lv 32 signal 42 } 
	{ R_re_6_o sc_out sc_lv 32 signal 42 } 
	{ R_re_6_o_ap_vld sc_out sc_logic 1 outvld 42 } 
	{ R_re_5_i sc_in sc_lv 32 signal 43 } 
	{ R_re_5_o sc_out sc_lv 32 signal 43 } 
	{ R_re_5_o_ap_vld sc_out sc_logic 1 outvld 43 } 
	{ R_re_4_i sc_in sc_lv 32 signal 44 } 
	{ R_re_4_o sc_out sc_lv 32 signal 44 } 
	{ R_re_4_o_ap_vld sc_out sc_logic 1 outvld 44 } 
	{ R_re_3_i sc_in sc_lv 32 signal 45 } 
	{ R_re_3_o sc_out sc_lv 32 signal 45 } 
	{ R_re_3_o_ap_vld sc_out sc_logic 1 outvld 45 } 
	{ R_re_2_i sc_in sc_lv 32 signal 46 } 
	{ R_re_2_o sc_out sc_lv 32 signal 46 } 
	{ R_re_2_o_ap_vld sc_out sc_logic 1 outvld 46 } 
	{ R_re_1_i sc_in sc_lv 32 signal 47 } 
	{ R_re_1_o sc_out sc_lv 32 signal 47 } 
	{ R_re_1_o_ap_vld sc_out sc_logic 1 outvld 47 } 
	{ mux_case_0208465_i_reload sc_in sc_lv 32 signal 48 } 
	{ mux_case_1209470_i_reload sc_in sc_lv 32 signal 49 } 
	{ mux_case_2210477_i_reload sc_in sc_lv 32 signal 50 } 
	{ mux_case_3211484_i_reload sc_in sc_lv 32 signal 51 } 
	{ mux_case_0212491_i_reload sc_in sc_lv 32 signal 52 } 
	{ mux_case_1213496_i_reload sc_in sc_lv 32 signal 53 } 
	{ mux_case_2214503_i_reload sc_in sc_lv 32 signal 54 } 
	{ mux_case_3215510_i_reload sc_in sc_lv 32 signal 55 } 
	{ grp_fu_1983_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1983_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1983_p_opcode sc_out sc_lv 2 signal -1 } 
	{ grp_fu_1983_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_1983_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_1987_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1987_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1987_p_opcode sc_out sc_lv 2 signal -1 } 
	{ grp_fu_1987_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_1987_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_1991_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1991_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1991_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_1991_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_1991_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_1995_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1995_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_1995_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_1995_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_1995_p_ce sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "R_re_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re", "role": "i" }} , 
 	{ "name": "R_re_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re", "role": "o" }} , 
 	{ "name": "R_re_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im", "role": "i" }} , 
 	{ "name": "R_im_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im", "role": "o" }} , 
 	{ "name": "R_im_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im", "role": "o_ap_vld" }} , 
 	{ "name": "mux_case_0352_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0352_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_1356_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1356_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_2362_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2362_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_3368_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3368_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_0172374_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0172374_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_1173378_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1173378_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_2174384_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2174384_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_3175390_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3175390_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_0176396_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0176396_i", "role": "default" }} , 
 	{ "name": "mux_case_1177400_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1177400_i", "role": "default" }} , 
 	{ "name": "mux_case_2178406_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2178406_i", "role": "default" }} , 
 	{ "name": "mux_case_3179412_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3179412_i", "role": "default" }} , 
 	{ "name": "mux_case_0180418_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0180418_i", "role": "default" }} , 
 	{ "name": "mux_case_1181422_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1181422_i", "role": "default" }} , 
 	{ "name": "mux_case_2182428_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2182428_i", "role": "default" }} , 
 	{ "name": "mux_case_3183434_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3183434_i", "role": "default" }} , 
 	{ "name": "R_im_15_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_15", "role": "i" }} , 
 	{ "name": "R_im_15_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_15", "role": "o" }} , 
 	{ "name": "R_im_15_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_15", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_14_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_14", "role": "i" }} , 
 	{ "name": "R_im_14_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_14", "role": "o" }} , 
 	{ "name": "R_im_14_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_14", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_13_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_13", "role": "i" }} , 
 	{ "name": "R_im_13_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_13", "role": "o" }} , 
 	{ "name": "R_im_13_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_13", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_12_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_12", "role": "i" }} , 
 	{ "name": "R_im_12_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_12", "role": "o" }} , 
 	{ "name": "R_im_12_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_12", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_11_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_11", "role": "i" }} , 
 	{ "name": "R_im_11_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_11", "role": "o" }} , 
 	{ "name": "R_im_11_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_11", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_10_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_10", "role": "i" }} , 
 	{ "name": "R_im_10_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_10", "role": "o" }} , 
 	{ "name": "R_im_10_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_10", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_9_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_9", "role": "i" }} , 
 	{ "name": "R_im_9_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_9", "role": "o" }} , 
 	{ "name": "R_im_9_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_9", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_8_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_8", "role": "i" }} , 
 	{ "name": "R_im_8_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_8", "role": "o" }} , 
 	{ "name": "R_im_8_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_8", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_7_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_7", "role": "i" }} , 
 	{ "name": "R_im_7_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_7", "role": "o" }} , 
 	{ "name": "R_im_7_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_7", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_6_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_6", "role": "i" }} , 
 	{ "name": "R_im_6_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_6", "role": "o" }} , 
 	{ "name": "R_im_6_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_6", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_5_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_5", "role": "i" }} , 
 	{ "name": "R_im_5_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_5", "role": "o" }} , 
 	{ "name": "R_im_5_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_5", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_4_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_4", "role": "i" }} , 
 	{ "name": "R_im_4_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_4", "role": "o" }} , 
 	{ "name": "R_im_4_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_4", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_3_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_3", "role": "i" }} , 
 	{ "name": "R_im_3_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_3", "role": "o" }} , 
 	{ "name": "R_im_3_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_3", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_2_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_2", "role": "i" }} , 
 	{ "name": "R_im_2_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_2", "role": "o" }} , 
 	{ "name": "R_im_2_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_2", "role": "o_ap_vld" }} , 
 	{ "name": "R_im_1_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_1", "role": "i" }} , 
 	{ "name": "R_im_1_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_im_1", "role": "o" }} , 
 	{ "name": "R_im_1_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_im_1", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_15_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_15", "role": "i" }} , 
 	{ "name": "R_re_15_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_15", "role": "o" }} , 
 	{ "name": "R_re_15_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_15", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_14_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_14", "role": "i" }} , 
 	{ "name": "R_re_14_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_14", "role": "o" }} , 
 	{ "name": "R_re_14_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_14", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_13_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_13", "role": "i" }} , 
 	{ "name": "R_re_13_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_13", "role": "o" }} , 
 	{ "name": "R_re_13_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_13", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_12_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_12", "role": "i" }} , 
 	{ "name": "R_re_12_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_12", "role": "o" }} , 
 	{ "name": "R_re_12_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_12", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_11_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_11", "role": "i" }} , 
 	{ "name": "R_re_11_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_11", "role": "o" }} , 
 	{ "name": "R_re_11_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_11", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_10_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_10", "role": "i" }} , 
 	{ "name": "R_re_10_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_10", "role": "o" }} , 
 	{ "name": "R_re_10_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_10", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_9_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_9", "role": "i" }} , 
 	{ "name": "R_re_9_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_9", "role": "o" }} , 
 	{ "name": "R_re_9_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_9", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_8_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_8", "role": "i" }} , 
 	{ "name": "R_re_8_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_8", "role": "o" }} , 
 	{ "name": "R_re_8_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_8", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_7_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_7", "role": "i" }} , 
 	{ "name": "R_re_7_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_7", "role": "o" }} , 
 	{ "name": "R_re_7_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_7", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_6_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_6", "role": "i" }} , 
 	{ "name": "R_re_6_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_6", "role": "o" }} , 
 	{ "name": "R_re_6_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_6", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_5_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_5", "role": "i" }} , 
 	{ "name": "R_re_5_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_5", "role": "o" }} , 
 	{ "name": "R_re_5_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_5", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_4_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_4", "role": "i" }} , 
 	{ "name": "R_re_4_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_4", "role": "o" }} , 
 	{ "name": "R_re_4_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_4", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_3_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_3", "role": "i" }} , 
 	{ "name": "R_re_3_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_3", "role": "o" }} , 
 	{ "name": "R_re_3_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_3", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_2_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_2", "role": "i" }} , 
 	{ "name": "R_re_2_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_2", "role": "o" }} , 
 	{ "name": "R_re_2_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_2", "role": "o_ap_vld" }} , 
 	{ "name": "R_re_1_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_1", "role": "i" }} , 
 	{ "name": "R_re_1_o", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "R_re_1", "role": "o" }} , 
 	{ "name": "R_re_1_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "R_re_1", "role": "o_ap_vld" }} , 
 	{ "name": "mux_case_0208465_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0208465_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_1209470_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1209470_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_2210477_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2210477_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_3211484_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3211484_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_0212491_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0212491_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_1213496_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1213496_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_2214503_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2214503_i_reload", "role": "default" }} , 
 	{ "name": "mux_case_3215510_i_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3215510_i_reload", "role": "default" }} , 
 	{ "name": "grp_fu_1983_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1983_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_1983_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1983_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_1983_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "grp_fu_1983_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_1983_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1983_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_1983_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1983_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_1987_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1987_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_1987_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1987_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_1987_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "grp_fu_1987_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_1987_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1987_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_1987_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1987_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_1991_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1991_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_1991_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1991_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_1991_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1991_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_1991_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1991_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_1991_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1991_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_1995_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1995_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_1995_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1995_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_1995_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1995_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_1995_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1995_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_1995_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1995_p_ce", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27"],
		"CDFG" : "welford_covariance_4_Pipeline_update_variance_row_update_variance_col",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "32", "EstimateLatencyMax" : "32",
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
			{"Name" : "mux_case_0352_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1356_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2362_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3368_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0172374_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1173378_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2174384_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3175390_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0176396_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1177400_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2178406_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3179412_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0180418_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1181422_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2182428_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3183434_i", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "mux_case_0208465_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209470_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210477_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211484_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212491_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213496_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214503_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_i_reload", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_variance_row_update_variance_col", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter15", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter15", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U108", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U109", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U110", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U111", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U112", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U113", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U114", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U115", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U116", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U117", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U118", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U119", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U120", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U121", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U122", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U123", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U124", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U125", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U126", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U127", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U128", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U129", "Parent" : "0"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U130", "Parent" : "0"},
	{"ID" : "24", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U131", "Parent" : "0"},
	{"ID" : "25", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U132", "Parent" : "0"},
	{"ID" : "26", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U133", "Parent" : "0"},
	{"ID" : "27", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	welford_covariance_4_Pipeline_update_variance_row_update_variance_col {
		R_re {Type IO LastRead 0 FirstWrite 15}
		R_im {Type IO LastRead 0 FirstWrite 15}
		mux_case_0352_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1356_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2362_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3368_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0172374_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1173378_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2174384_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3175390_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0176396_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1177400_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2178406_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3179412_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0180418_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1181422_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2182428_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3183434_i {Type I LastRead 0 FirstWrite -1}
		R_im_15 {Type IO LastRead 0 FirstWrite 15}
		R_im_14 {Type IO LastRead 0 FirstWrite 15}
		R_im_13 {Type IO LastRead 0 FirstWrite 15}
		R_im_12 {Type IO LastRead 0 FirstWrite 15}
		R_im_11 {Type IO LastRead 0 FirstWrite 15}
		R_im_10 {Type IO LastRead 0 FirstWrite 15}
		R_im_9 {Type IO LastRead 0 FirstWrite 15}
		R_im_8 {Type IO LastRead 0 FirstWrite 15}
		R_im_7 {Type IO LastRead 0 FirstWrite 15}
		R_im_6 {Type IO LastRead 0 FirstWrite 15}
		R_im_5 {Type IO LastRead 0 FirstWrite 15}
		R_im_4 {Type IO LastRead 0 FirstWrite 15}
		R_im_3 {Type IO LastRead 0 FirstWrite 15}
		R_im_2 {Type IO LastRead 0 FirstWrite 15}
		R_im_1 {Type IO LastRead 0 FirstWrite 15}
		R_re_15 {Type IO LastRead 0 FirstWrite 15}
		R_re_14 {Type IO LastRead 0 FirstWrite 15}
		R_re_13 {Type IO LastRead 0 FirstWrite 15}
		R_re_12 {Type IO LastRead 0 FirstWrite 15}
		R_re_11 {Type IO LastRead 0 FirstWrite 15}
		R_re_10 {Type IO LastRead 0 FirstWrite 15}
		R_re_9 {Type IO LastRead 0 FirstWrite 15}
		R_re_8 {Type IO LastRead 0 FirstWrite 15}
		R_re_7 {Type IO LastRead 0 FirstWrite 15}
		R_re_6 {Type IO LastRead 0 FirstWrite 15}
		R_re_5 {Type IO LastRead 0 FirstWrite 15}
		R_re_4 {Type IO LastRead 0 FirstWrite 15}
		R_re_3 {Type IO LastRead 0 FirstWrite 15}
		R_re_2 {Type IO LastRead 0 FirstWrite 15}
		R_re_1 {Type IO LastRead 0 FirstWrite 15}
		mux_case_0208465_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1209470_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2210477_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3211484_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0212491_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1213496_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2214503_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_i_reload {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "32", "Max" : "32"}
	, {"Name" : "Interval", "Min" : "32", "Max" : "32"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	R_re { ap_ovld {  { R_re_i in_data 0 32 }  { R_re_o out_data 1 32 }  { R_re_o_ap_vld out_vld 1 1 } } }
	R_im { ap_ovld {  { R_im_i in_data 0 32 }  { R_im_o out_data 1 32 }  { R_im_o_ap_vld out_vld 1 1 } } }
	mux_case_0352_i_reload { ap_none {  { mux_case_0352_i_reload in_data 0 32 } } }
	mux_case_1356_i_reload { ap_none {  { mux_case_1356_i_reload in_data 0 32 } } }
	mux_case_2362_i_reload { ap_none {  { mux_case_2362_i_reload in_data 0 32 } } }
	mux_case_3368_i_reload { ap_none {  { mux_case_3368_i_reload in_data 0 32 } } }
	mux_case_0172374_i_reload { ap_none {  { mux_case_0172374_i_reload in_data 0 32 } } }
	mux_case_1173378_i_reload { ap_none {  { mux_case_1173378_i_reload in_data 0 32 } } }
	mux_case_2174384_i_reload { ap_none {  { mux_case_2174384_i_reload in_data 0 32 } } }
	mux_case_3175390_i_reload { ap_none {  { mux_case_3175390_i_reload in_data 0 32 } } }
	mux_case_0176396_i { ap_none {  { mux_case_0176396_i in_data 0 32 } } }
	mux_case_1177400_i { ap_none {  { mux_case_1177400_i in_data 0 32 } } }
	mux_case_2178406_i { ap_none {  { mux_case_2178406_i in_data 0 32 } } }
	mux_case_3179412_i { ap_none {  { mux_case_3179412_i in_data 0 32 } } }
	mux_case_0180418_i { ap_none {  { mux_case_0180418_i in_data 0 32 } } }
	mux_case_1181422_i { ap_none {  { mux_case_1181422_i in_data 0 32 } } }
	mux_case_2182428_i { ap_none {  { mux_case_2182428_i in_data 0 32 } } }
	mux_case_3183434_i { ap_none {  { mux_case_3183434_i in_data 0 32 } } }
	R_im_15 { ap_ovld {  { R_im_15_i in_data 0 32 }  { R_im_15_o out_data 1 32 }  { R_im_15_o_ap_vld out_vld 1 1 } } }
	R_im_14 { ap_ovld {  { R_im_14_i in_data 0 32 }  { R_im_14_o out_data 1 32 }  { R_im_14_o_ap_vld out_vld 1 1 } } }
	R_im_13 { ap_ovld {  { R_im_13_i in_data 0 32 }  { R_im_13_o out_data 1 32 }  { R_im_13_o_ap_vld out_vld 1 1 } } }
	R_im_12 { ap_ovld {  { R_im_12_i in_data 0 32 }  { R_im_12_o out_data 1 32 }  { R_im_12_o_ap_vld out_vld 1 1 } } }
	R_im_11 { ap_ovld {  { R_im_11_i in_data 0 32 }  { R_im_11_o out_data 1 32 }  { R_im_11_o_ap_vld out_vld 1 1 } } }
	R_im_10 { ap_ovld {  { R_im_10_i in_data 0 32 }  { R_im_10_o out_data 1 32 }  { R_im_10_o_ap_vld out_vld 1 1 } } }
	R_im_9 { ap_ovld {  { R_im_9_i in_data 0 32 }  { R_im_9_o out_data 1 32 }  { R_im_9_o_ap_vld out_vld 1 1 } } }
	R_im_8 { ap_ovld {  { R_im_8_i in_data 0 32 }  { R_im_8_o out_data 1 32 }  { R_im_8_o_ap_vld out_vld 1 1 } } }
	R_im_7 { ap_ovld {  { R_im_7_i in_data 0 32 }  { R_im_7_o out_data 1 32 }  { R_im_7_o_ap_vld out_vld 1 1 } } }
	R_im_6 { ap_ovld {  { R_im_6_i in_data 0 32 }  { R_im_6_o out_data 1 32 }  { R_im_6_o_ap_vld out_vld 1 1 } } }
	R_im_5 { ap_ovld {  { R_im_5_i in_data 0 32 }  { R_im_5_o out_data 1 32 }  { R_im_5_o_ap_vld out_vld 1 1 } } }
	R_im_4 { ap_ovld {  { R_im_4_i in_data 0 32 }  { R_im_4_o out_data 1 32 }  { R_im_4_o_ap_vld out_vld 1 1 } } }
	R_im_3 { ap_ovld {  { R_im_3_i in_data 0 32 }  { R_im_3_o out_data 1 32 }  { R_im_3_o_ap_vld out_vld 1 1 } } }
	R_im_2 { ap_ovld {  { R_im_2_i in_data 0 32 }  { R_im_2_o out_data 1 32 }  { R_im_2_o_ap_vld out_vld 1 1 } } }
	R_im_1 { ap_ovld {  { R_im_1_i in_data 0 32 }  { R_im_1_o out_data 1 32 }  { R_im_1_o_ap_vld out_vld 1 1 } } }
	R_re_15 { ap_ovld {  { R_re_15_i in_data 0 32 }  { R_re_15_o out_data 1 32 }  { R_re_15_o_ap_vld out_vld 1 1 } } }
	R_re_14 { ap_ovld {  { R_re_14_i in_data 0 32 }  { R_re_14_o out_data 1 32 }  { R_re_14_o_ap_vld out_vld 1 1 } } }
	R_re_13 { ap_ovld {  { R_re_13_i in_data 0 32 }  { R_re_13_o out_data 1 32 }  { R_re_13_o_ap_vld out_vld 1 1 } } }
	R_re_12 { ap_ovld {  { R_re_12_i in_data 0 32 }  { R_re_12_o out_data 1 32 }  { R_re_12_o_ap_vld out_vld 1 1 } } }
	R_re_11 { ap_ovld {  { R_re_11_i in_data 0 32 }  { R_re_11_o out_data 1 32 }  { R_re_11_o_ap_vld out_vld 1 1 } } }
	R_re_10 { ap_ovld {  { R_re_10_i in_data 0 32 }  { R_re_10_o out_data 1 32 }  { R_re_10_o_ap_vld out_vld 1 1 } } }
	R_re_9 { ap_ovld {  { R_re_9_i in_data 0 32 }  { R_re_9_o out_data 1 32 }  { R_re_9_o_ap_vld out_vld 1 1 } } }
	R_re_8 { ap_ovld {  { R_re_8_i in_data 0 32 }  { R_re_8_o out_data 1 32 }  { R_re_8_o_ap_vld out_vld 1 1 } } }
	R_re_7 { ap_ovld {  { R_re_7_i in_data 0 32 }  { R_re_7_o out_data 1 32 }  { R_re_7_o_ap_vld out_vld 1 1 } } }
	R_re_6 { ap_ovld {  { R_re_6_i in_data 0 32 }  { R_re_6_o out_data 1 32 }  { R_re_6_o_ap_vld out_vld 1 1 } } }
	R_re_5 { ap_ovld {  { R_re_5_i in_data 0 32 }  { R_re_5_o out_data 1 32 }  { R_re_5_o_ap_vld out_vld 1 1 } } }
	R_re_4 { ap_ovld {  { R_re_4_i in_data 0 32 }  { R_re_4_o out_data 1 32 }  { R_re_4_o_ap_vld out_vld 1 1 } } }
	R_re_3 { ap_ovld {  { R_re_3_i in_data 0 32 }  { R_re_3_o out_data 1 32 }  { R_re_3_o_ap_vld out_vld 1 1 } } }
	R_re_2 { ap_ovld {  { R_re_2_i in_data 0 32 }  { R_re_2_o out_data 1 32 }  { R_re_2_o_ap_vld out_vld 1 1 } } }
	R_re_1 { ap_ovld {  { R_re_1_i in_data 0 32 }  { R_re_1_o out_data 1 32 }  { R_re_1_o_ap_vld out_vld 1 1 } } }
	mux_case_0208465_i_reload { ap_none {  { mux_case_0208465_i_reload in_data 0 32 } } }
	mux_case_1209470_i_reload { ap_none {  { mux_case_1209470_i_reload in_data 0 32 } } }
	mux_case_2210477_i_reload { ap_none {  { mux_case_2210477_i_reload in_data 0 32 } } }
	mux_case_3211484_i_reload { ap_none {  { mux_case_3211484_i_reload in_data 0 32 } } }
	mux_case_0212491_i_reload { ap_none {  { mux_case_0212491_i_reload in_data 0 32 } } }
	mux_case_1213496_i_reload { ap_none {  { mux_case_1213496_i_reload in_data 0 32 } } }
	mux_case_2214503_i_reload { ap_none {  { mux_case_2214503_i_reload in_data 0 32 } } }
	mux_case_3215510_i_reload { ap_none {  { mux_case_3215510_i_reload in_data 0 32 } } }
}
