set moduleName welford_covariance_4_Pipeline_calc_mean_next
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
set C_modelName {welford_covariance<4>_Pipeline_calc_mean_next}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ mux_case_3215512_i float 32 regular  }
	{ mux_case_2214505_i float 32 regular  }
	{ mux_case_1213498_i float 32 regular  }
	{ mux_case_0212493_i float 32 regular  }
	{ mux_case_3211486_i float 32 regular  }
	{ mux_case_2210479_i float 32 regular  }
	{ mux_case_1209472_i float 32 regular  }
	{ mux_case_0208467_i float 32 regular  }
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
	{ conv_i float 32 regular  }
	{ mux_case_3215510_i_out float 32 regular {pointer 1}  }
	{ mux_case_2214503_i_out float 32 regular {pointer 1}  }
	{ mux_case_1213496_i_out float 32 regular {pointer 1}  }
	{ mux_case_0212491_i_out float 32 regular {pointer 1}  }
	{ mux_case_3211484_i_out float 32 regular {pointer 1}  }
	{ mux_case_2210477_i_out float 32 regular {pointer 1}  }
	{ mux_case_1209470_i_out float 32 regular {pointer 1}  }
	{ mux_case_0208465_i_out float 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "mux_case_3215512_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2214505_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1213498_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0212493_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3211486_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2210479_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1209472_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0208467_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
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
 	{ "Name" : "conv_i", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3215510_i_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_2214503_i_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_1213496_i_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_0212491_i_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_3211484_i_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_2210477_i_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_1209470_i_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_0208465_i_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 75
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mux_case_3215512_i sc_in sc_lv 32 signal 0 } 
	{ mux_case_2214505_i sc_in sc_lv 32 signal 1 } 
	{ mux_case_1213498_i sc_in sc_lv 32 signal 2 } 
	{ mux_case_0212493_i sc_in sc_lv 32 signal 3 } 
	{ mux_case_3211486_i sc_in sc_lv 32 signal 4 } 
	{ mux_case_2210479_i sc_in sc_lv 32 signal 5 } 
	{ mux_case_1209472_i sc_in sc_lv 32 signal 6 } 
	{ mux_case_0208467_i sc_in sc_lv 32 signal 7 } 
	{ mux_case_0352_i_reload sc_in sc_lv 32 signal 8 } 
	{ mux_case_1356_i_reload sc_in sc_lv 32 signal 9 } 
	{ mux_case_2362_i_reload sc_in sc_lv 32 signal 10 } 
	{ mux_case_3368_i_reload sc_in sc_lv 32 signal 11 } 
	{ mux_case_0172374_i_reload sc_in sc_lv 32 signal 12 } 
	{ mux_case_1173378_i_reload sc_in sc_lv 32 signal 13 } 
	{ mux_case_2174384_i_reload sc_in sc_lv 32 signal 14 } 
	{ mux_case_3175390_i_reload sc_in sc_lv 32 signal 15 } 
	{ mux_case_0176396_i sc_in sc_lv 32 signal 16 } 
	{ mux_case_1177400_i sc_in sc_lv 32 signal 17 } 
	{ mux_case_2178406_i sc_in sc_lv 32 signal 18 } 
	{ mux_case_3179412_i sc_in sc_lv 32 signal 19 } 
	{ mux_case_0180418_i sc_in sc_lv 32 signal 20 } 
	{ mux_case_1181422_i sc_in sc_lv 32 signal 21 } 
	{ mux_case_2182428_i sc_in sc_lv 32 signal 22 } 
	{ mux_case_3183434_i sc_in sc_lv 32 signal 23 } 
	{ conv_i sc_in sc_lv 32 signal 24 } 
	{ mux_case_3215510_i_out sc_out sc_lv 32 signal 25 } 
	{ mux_case_3215510_i_out_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ mux_case_2214503_i_out sc_out sc_lv 32 signal 26 } 
	{ mux_case_2214503_i_out_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ mux_case_1213496_i_out sc_out sc_lv 32 signal 27 } 
	{ mux_case_1213496_i_out_ap_vld sc_out sc_logic 1 outvld 27 } 
	{ mux_case_0212491_i_out sc_out sc_lv 32 signal 28 } 
	{ mux_case_0212491_i_out_ap_vld sc_out sc_logic 1 outvld 28 } 
	{ mux_case_3211484_i_out sc_out sc_lv 32 signal 29 } 
	{ mux_case_3211484_i_out_ap_vld sc_out sc_logic 1 outvld 29 } 
	{ mux_case_2210477_i_out sc_out sc_lv 32 signal 30 } 
	{ mux_case_2210477_i_out_ap_vld sc_out sc_logic 1 outvld 30 } 
	{ mux_case_1209470_i_out sc_out sc_lv 32 signal 31 } 
	{ mux_case_1209470_i_out_ap_vld sc_out sc_logic 1 outvld 31 } 
	{ mux_case_0208465_i_out sc_out sc_lv 32 signal 32 } 
	{ mux_case_0208465_i_out_ap_vld sc_out sc_logic 1 outvld 32 } 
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
 	{ "name": "mux_case_3215512_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3215512_i", "role": "default" }} , 
 	{ "name": "mux_case_2214505_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2214505_i", "role": "default" }} , 
 	{ "name": "mux_case_1213498_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1213498_i", "role": "default" }} , 
 	{ "name": "mux_case_0212493_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0212493_i", "role": "default" }} , 
 	{ "name": "mux_case_3211486_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3211486_i", "role": "default" }} , 
 	{ "name": "mux_case_2210479_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2210479_i", "role": "default" }} , 
 	{ "name": "mux_case_1209472_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1209472_i", "role": "default" }} , 
 	{ "name": "mux_case_0208467_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0208467_i", "role": "default" }} , 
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
 	{ "name": "conv_i", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "conv_i", "role": "default" }} , 
 	{ "name": "mux_case_3215510_i_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3215510_i_out", "role": "default" }} , 
 	{ "name": "mux_case_3215510_i_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_3215510_i_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_2214503_i_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2214503_i_out", "role": "default" }} , 
 	{ "name": "mux_case_2214503_i_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_2214503_i_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_1213496_i_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1213496_i_out", "role": "default" }} , 
 	{ "name": "mux_case_1213496_i_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_1213496_i_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_0212491_i_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0212491_i_out", "role": "default" }} , 
 	{ "name": "mux_case_0212491_i_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_0212491_i_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_3211484_i_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3211484_i_out", "role": "default" }} , 
 	{ "name": "mux_case_3211484_i_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_3211484_i_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_2210477_i_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2210477_i_out", "role": "default" }} , 
 	{ "name": "mux_case_2210477_i_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_2210477_i_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_1209470_i_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1209470_i_out", "role": "default" }} , 
 	{ "name": "mux_case_1209470_i_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_1209470_i_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_0208465_i_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0208465_i_out", "role": "default" }} , 
 	{ "name": "mux_case_0208465_i_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_0208465_i_out", "role": "ap_vld" }} , 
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
 	{ "name": "grp_fu_1995_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1995_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_1999_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1999_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_1999_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1999_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_1999_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_1999_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_1999_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_1999_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_2003_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2003_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_2003_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2003_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_2003_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2003_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_2003_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2003_p_ce", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5"],
		"CDFG" : "welford_covariance_4_Pipeline_calc_mean_next",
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
			{"Name" : "mux_case_3215512_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214505_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213498_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212493_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211486_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210479_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209472_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0208467_i", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "conv_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2214503_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1213496_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0212491_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3211484_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2210477_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1209470_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0208465_i_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "calc_mean_next", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter17", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter17", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U65", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U66", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U67", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U68", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	welford_covariance_4_Pipeline_calc_mean_next {
		mux_case_3215512_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2214505_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1213498_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0212493_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3211486_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2210479_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1209472_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0208467_i {Type I LastRead 0 FirstWrite -1}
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
		conv_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_2214503_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_1213496_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_0212491_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_3211484_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_2210477_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_1209470_i_out {Type O LastRead -1 FirstWrite 16}
		mux_case_0208465_i_out {Type O LastRead -1 FirstWrite 16}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "22", "Max" : "22"}
	, {"Name" : "Interval", "Min" : "22", "Max" : "22"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	mux_case_3215512_i { ap_none {  { mux_case_3215512_i in_data 0 32 } } }
	mux_case_2214505_i { ap_none {  { mux_case_2214505_i in_data 0 32 } } }
	mux_case_1213498_i { ap_none {  { mux_case_1213498_i in_data 0 32 } } }
	mux_case_0212493_i { ap_none {  { mux_case_0212493_i in_data 0 32 } } }
	mux_case_3211486_i { ap_none {  { mux_case_3211486_i in_data 0 32 } } }
	mux_case_2210479_i { ap_none {  { mux_case_2210479_i in_data 0 32 } } }
	mux_case_1209472_i { ap_none {  { mux_case_1209472_i in_data 0 32 } } }
	mux_case_0208467_i { ap_none {  { mux_case_0208467_i in_data 0 32 } } }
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
	conv_i { ap_none {  { conv_i in_data 0 32 } } }
	mux_case_3215510_i_out { ap_vld {  { mux_case_3215510_i_out out_data 1 32 }  { mux_case_3215510_i_out_ap_vld out_vld 1 1 } } }
	mux_case_2214503_i_out { ap_vld {  { mux_case_2214503_i_out out_data 1 32 }  { mux_case_2214503_i_out_ap_vld out_vld 1 1 } } }
	mux_case_1213496_i_out { ap_vld {  { mux_case_1213496_i_out out_data 1 32 }  { mux_case_1213496_i_out_ap_vld out_vld 1 1 } } }
	mux_case_0212491_i_out { ap_vld {  { mux_case_0212491_i_out out_data 1 32 }  { mux_case_0212491_i_out_ap_vld out_vld 1 1 } } }
	mux_case_3211484_i_out { ap_vld {  { mux_case_3211484_i_out out_data 1 32 }  { mux_case_3211484_i_out_ap_vld out_vld 1 1 } } }
	mux_case_2210477_i_out { ap_vld {  { mux_case_2210477_i_out out_data 1 32 }  { mux_case_2210477_i_out_ap_vld out_vld 1 1 } } }
	mux_case_1209470_i_out { ap_vld {  { mux_case_1209470_i_out out_data 1 32 }  { mux_case_1209470_i_out_ap_vld out_vld 1 1 } } }
	mux_case_0208465_i_out { ap_vld {  { mux_case_0208465_i_out out_data 1 32 }  { mux_case_0208465_i_out_ap_vld out_vld 1 1 } } }
}
