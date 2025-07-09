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
	{ mux_case_3215512 float 32 regular  }
	{ mux_case_2214505 float 32 regular  }
	{ mux_case_1213498 float 32 regular  }
	{ mux_case_0212493 float 32 regular  }
	{ mux_case_3211486 float 32 regular  }
	{ mux_case_2210479 float 32 regular  }
	{ mux_case_1209472 float 32 regular  }
	{ mux_case_0208467 float 32 regular  }
	{ mux_case_0352_reload float 32 regular  }
	{ mux_case_1356_reload float 32 regular  }
	{ mux_case_2362_reload float 32 regular  }
	{ mux_case_3368_reload float 32 regular  }
	{ mux_case_0172374_reload float 32 regular  }
	{ mux_case_1173378_reload float 32 regular  }
	{ mux_case_2174384_reload float 32 regular  }
	{ mux_case_3175390_reload float 32 regular  }
	{ mux_case_0176396 float 32 regular  }
	{ mux_case_1177400 float 32 regular  }
	{ mux_case_2178406 float 32 regular  }
	{ mux_case_3179412 float 32 regular  }
	{ mux_case_0180418 float 32 regular  }
	{ mux_case_1181422 float 32 regular  }
	{ mux_case_2182428 float 32 regular  }
	{ mux_case_3183434 float 32 regular  }
	{ conv float 32 regular  }
	{ mux_case_3215510_out float 32 regular {pointer 1}  }
	{ mux_case_2214503_out float 32 regular {pointer 1}  }
	{ mux_case_1213496_out float 32 regular {pointer 1}  }
	{ mux_case_0212491_out float 32 regular {pointer 1}  }
	{ mux_case_3211484_out float 32 regular {pointer 1}  }
	{ mux_case_2210477_out float 32 regular {pointer 1}  }
	{ mux_case_1209470_out float 32 regular {pointer 1}  }
	{ mux_case_0208465_out float 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "mux_case_3215512", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2214505", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1213498", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0212493", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3211486", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2210479", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1209472", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0208467", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0352_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1356_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2362_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3368_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0172374_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1173378_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2174384_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3175390_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0176396", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1177400", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2178406", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3179412", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0180418", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1181422", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2182428", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3183434", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "conv", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3215510_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_2214503_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_1213496_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_0212491_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_3211484_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_2210477_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_1209470_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_0208465_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 75
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mux_case_3215512 sc_in sc_lv 32 signal 0 } 
	{ mux_case_2214505 sc_in sc_lv 32 signal 1 } 
	{ mux_case_1213498 sc_in sc_lv 32 signal 2 } 
	{ mux_case_0212493 sc_in sc_lv 32 signal 3 } 
	{ mux_case_3211486 sc_in sc_lv 32 signal 4 } 
	{ mux_case_2210479 sc_in sc_lv 32 signal 5 } 
	{ mux_case_1209472 sc_in sc_lv 32 signal 6 } 
	{ mux_case_0208467 sc_in sc_lv 32 signal 7 } 
	{ mux_case_0352_reload sc_in sc_lv 32 signal 8 } 
	{ mux_case_1356_reload sc_in sc_lv 32 signal 9 } 
	{ mux_case_2362_reload sc_in sc_lv 32 signal 10 } 
	{ mux_case_3368_reload sc_in sc_lv 32 signal 11 } 
	{ mux_case_0172374_reload sc_in sc_lv 32 signal 12 } 
	{ mux_case_1173378_reload sc_in sc_lv 32 signal 13 } 
	{ mux_case_2174384_reload sc_in sc_lv 32 signal 14 } 
	{ mux_case_3175390_reload sc_in sc_lv 32 signal 15 } 
	{ mux_case_0176396 sc_in sc_lv 32 signal 16 } 
	{ mux_case_1177400 sc_in sc_lv 32 signal 17 } 
	{ mux_case_2178406 sc_in sc_lv 32 signal 18 } 
	{ mux_case_3179412 sc_in sc_lv 32 signal 19 } 
	{ mux_case_0180418 sc_in sc_lv 32 signal 20 } 
	{ mux_case_1181422 sc_in sc_lv 32 signal 21 } 
	{ mux_case_2182428 sc_in sc_lv 32 signal 22 } 
	{ mux_case_3183434 sc_in sc_lv 32 signal 23 } 
	{ conv sc_in sc_lv 32 signal 24 } 
	{ mux_case_3215510_out sc_out sc_lv 32 signal 25 } 
	{ mux_case_3215510_out_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ mux_case_2214503_out sc_out sc_lv 32 signal 26 } 
	{ mux_case_2214503_out_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ mux_case_1213496_out sc_out sc_lv 32 signal 27 } 
	{ mux_case_1213496_out_ap_vld sc_out sc_logic 1 outvld 27 } 
	{ mux_case_0212491_out sc_out sc_lv 32 signal 28 } 
	{ mux_case_0212491_out_ap_vld sc_out sc_logic 1 outvld 28 } 
	{ mux_case_3211484_out sc_out sc_lv 32 signal 29 } 
	{ mux_case_3211484_out_ap_vld sc_out sc_logic 1 outvld 29 } 
	{ mux_case_2210477_out sc_out sc_lv 32 signal 30 } 
	{ mux_case_2210477_out_ap_vld sc_out sc_logic 1 outvld 30 } 
	{ mux_case_1209470_out sc_out sc_lv 32 signal 31 } 
	{ mux_case_1209470_out_ap_vld sc_out sc_logic 1 outvld 31 } 
	{ mux_case_0208465_out sc_out sc_lv 32 signal 32 } 
	{ mux_case_0208465_out_ap_vld sc_out sc_logic 1 outvld 32 } 
	{ grp_fu_2013_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2013_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2013_p_opcode sc_out sc_lv 2 signal -1 } 
	{ grp_fu_2013_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_2013_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_2017_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2017_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2017_p_opcode sc_out sc_lv 2 signal -1 } 
	{ grp_fu_2017_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_2017_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_2021_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2021_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2021_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_2021_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_2021_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_2025_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2025_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2025_p_opcode sc_out sc_lv 1 signal -1 } 
	{ grp_fu_2025_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_2025_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_2029_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2029_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2029_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_2029_p_ce sc_out sc_logic 1 signal -1 } 
	{ grp_fu_2033_p_din0 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2033_p_din1 sc_out sc_lv 32 signal -1 } 
	{ grp_fu_2033_p_dout0 sc_in sc_lv 32 signal -1 } 
	{ grp_fu_2033_p_ce sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "mux_case_3215512", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3215512", "role": "default" }} , 
 	{ "name": "mux_case_2214505", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2214505", "role": "default" }} , 
 	{ "name": "mux_case_1213498", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1213498", "role": "default" }} , 
 	{ "name": "mux_case_0212493", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0212493", "role": "default" }} , 
 	{ "name": "mux_case_3211486", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3211486", "role": "default" }} , 
 	{ "name": "mux_case_2210479", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2210479", "role": "default" }} , 
 	{ "name": "mux_case_1209472", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1209472", "role": "default" }} , 
 	{ "name": "mux_case_0208467", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0208467", "role": "default" }} , 
 	{ "name": "mux_case_0352_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0352_reload", "role": "default" }} , 
 	{ "name": "mux_case_1356_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1356_reload", "role": "default" }} , 
 	{ "name": "mux_case_2362_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2362_reload", "role": "default" }} , 
 	{ "name": "mux_case_3368_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3368_reload", "role": "default" }} , 
 	{ "name": "mux_case_0172374_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0172374_reload", "role": "default" }} , 
 	{ "name": "mux_case_1173378_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1173378_reload", "role": "default" }} , 
 	{ "name": "mux_case_2174384_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2174384_reload", "role": "default" }} , 
 	{ "name": "mux_case_3175390_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3175390_reload", "role": "default" }} , 
 	{ "name": "mux_case_0176396", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0176396", "role": "default" }} , 
 	{ "name": "mux_case_1177400", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1177400", "role": "default" }} , 
 	{ "name": "mux_case_2178406", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2178406", "role": "default" }} , 
 	{ "name": "mux_case_3179412", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3179412", "role": "default" }} , 
 	{ "name": "mux_case_0180418", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0180418", "role": "default" }} , 
 	{ "name": "mux_case_1181422", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1181422", "role": "default" }} , 
 	{ "name": "mux_case_2182428", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2182428", "role": "default" }} , 
 	{ "name": "mux_case_3183434", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3183434", "role": "default" }} , 
 	{ "name": "conv", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "conv", "role": "default" }} , 
 	{ "name": "mux_case_3215510_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3215510_out", "role": "default" }} , 
 	{ "name": "mux_case_3215510_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_3215510_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_2214503_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2214503_out", "role": "default" }} , 
 	{ "name": "mux_case_2214503_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_2214503_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_1213496_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1213496_out", "role": "default" }} , 
 	{ "name": "mux_case_1213496_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_1213496_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_0212491_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0212491_out", "role": "default" }} , 
 	{ "name": "mux_case_0212491_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_0212491_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_3211484_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3211484_out", "role": "default" }} , 
 	{ "name": "mux_case_3211484_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_3211484_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_2210477_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2210477_out", "role": "default" }} , 
 	{ "name": "mux_case_2210477_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_2210477_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_1209470_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1209470_out", "role": "default" }} , 
 	{ "name": "mux_case_1209470_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_1209470_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_0208465_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0208465_out", "role": "default" }} , 
 	{ "name": "mux_case_0208465_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_0208465_out", "role": "ap_vld" }} , 
 	{ "name": "grp_fu_2013_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2013_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_2013_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2013_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_2013_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "grp_fu_2013_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_2013_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2013_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_2013_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2013_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_2017_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2017_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_2017_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2017_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_2017_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "grp_fu_2017_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_2017_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2017_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_2017_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2017_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_2021_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2021_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_2021_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2021_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_2021_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2021_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_2021_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2021_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_2021_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2021_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_2025_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2025_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_2025_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2025_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_2025_p_opcode", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2025_p_opcode", "role": "default" }} , 
 	{ "name": "grp_fu_2025_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2025_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_2025_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2025_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_2029_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2029_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_2029_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2029_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_2029_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2029_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_2029_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2029_p_ce", "role": "default" }} , 
 	{ "name": "grp_fu_2033_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2033_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_2033_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2033_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_2033_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_fu_2033_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_2033_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_2033_p_ce", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U33", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U34", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U35", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U36", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		mux_case_0208465_out {Type O LastRead -1 FirstWrite 7}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "13", "Max" : "13"}
	, {"Name" : "Interval", "Min" : "13", "Max" : "13"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	mux_case_3215512 { ap_none {  { mux_case_3215512 in_data 0 32 } } }
	mux_case_2214505 { ap_none {  { mux_case_2214505 in_data 0 32 } } }
	mux_case_1213498 { ap_none {  { mux_case_1213498 in_data 0 32 } } }
	mux_case_0212493 { ap_none {  { mux_case_0212493 in_data 0 32 } } }
	mux_case_3211486 { ap_none {  { mux_case_3211486 in_data 0 32 } } }
	mux_case_2210479 { ap_none {  { mux_case_2210479 in_data 0 32 } } }
	mux_case_1209472 { ap_none {  { mux_case_1209472 in_data 0 32 } } }
	mux_case_0208467 { ap_none {  { mux_case_0208467 in_data 0 32 } } }
	mux_case_0352_reload { ap_none {  { mux_case_0352_reload in_data 0 32 } } }
	mux_case_1356_reload { ap_none {  { mux_case_1356_reload in_data 0 32 } } }
	mux_case_2362_reload { ap_none {  { mux_case_2362_reload in_data 0 32 } } }
	mux_case_3368_reload { ap_none {  { mux_case_3368_reload in_data 0 32 } } }
	mux_case_0172374_reload { ap_none {  { mux_case_0172374_reload in_data 0 32 } } }
	mux_case_1173378_reload { ap_none {  { mux_case_1173378_reload in_data 0 32 } } }
	mux_case_2174384_reload { ap_none {  { mux_case_2174384_reload in_data 0 32 } } }
	mux_case_3175390_reload { ap_none {  { mux_case_3175390_reload in_data 0 32 } } }
	mux_case_0176396 { ap_none {  { mux_case_0176396 in_data 0 32 } } }
	mux_case_1177400 { ap_none {  { mux_case_1177400 in_data 0 32 } } }
	mux_case_2178406 { ap_none {  { mux_case_2178406 in_data 0 32 } } }
	mux_case_3179412 { ap_none {  { mux_case_3179412 in_data 0 32 } } }
	mux_case_0180418 { ap_none {  { mux_case_0180418 in_data 0 32 } } }
	mux_case_1181422 { ap_none {  { mux_case_1181422 in_data 0 32 } } }
	mux_case_2182428 { ap_none {  { mux_case_2182428 in_data 0 32 } } }
	mux_case_3183434 { ap_none {  { mux_case_3183434 in_data 0 32 } } }
	conv { ap_none {  { conv in_data 0 32 } } }
	mux_case_3215510_out { ap_vld {  { mux_case_3215510_out out_data 1 32 }  { mux_case_3215510_out_ap_vld out_vld 1 1 } } }
	mux_case_2214503_out { ap_vld {  { mux_case_2214503_out out_data 1 32 }  { mux_case_2214503_out_ap_vld out_vld 1 1 } } }
	mux_case_1213496_out { ap_vld {  { mux_case_1213496_out out_data 1 32 }  { mux_case_1213496_out_ap_vld out_vld 1 1 } } }
	mux_case_0212491_out { ap_vld {  { mux_case_0212491_out out_data 1 32 }  { mux_case_0212491_out_ap_vld out_vld 1 1 } } }
	mux_case_3211484_out { ap_vld {  { mux_case_3211484_out out_data 1 32 }  { mux_case_3211484_out_ap_vld out_vld 1 1 } } }
	mux_case_2210477_out { ap_vld {  { mux_case_2210477_out out_data 1 32 }  { mux_case_2210477_out_ap_vld out_vld 1 1 } } }
	mux_case_1209470_out { ap_vld {  { mux_case_1209470_out out_data 1 32 }  { mux_case_1209470_out_ap_vld out_vld 1 1 } } }
	mux_case_0208465_out { ap_vld {  { mux_case_0208465_out out_data 1 32 }  { mux_case_0208465_out_ap_vld out_vld 1 1 } } }
}
