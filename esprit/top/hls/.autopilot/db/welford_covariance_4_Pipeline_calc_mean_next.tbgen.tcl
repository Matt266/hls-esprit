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
	{ mux_case_378375 float 32 regular  }
	{ mux_case_277368 float 32 regular  }
	{ mux_case_176361 float 32 regular  }
	{ mux_case_075356 float 32 regular  }
	{ mux_case_374349 float 32 regular  }
	{ mux_case_273342 float 32 regular  }
	{ mux_case_172335 float 32 regular  }
	{ mux_case_071330 float 32 regular  }
	{ mux_case_0215_reload float 32 regular  }
	{ mux_case_1219_reload float 32 regular  }
	{ mux_case_2225_reload float 32 regular  }
	{ mux_case_3231_reload float 32 regular  }
	{ mux_case_035237_reload float 32 regular  }
	{ mux_case_136241_reload float 32 regular  }
	{ mux_case_237247_reload float 32 regular  }
	{ mux_case_338253_reload float 32 regular  }
	{ mux_case_039259 float 32 regular  }
	{ mux_case_140263 float 32 regular  }
	{ mux_case_241269 float 32 regular  }
	{ mux_case_342275 float 32 regular  }
	{ mux_case_043281 float 32 regular  }
	{ mux_case_144285 float 32 regular  }
	{ mux_case_245291 float 32 regular  }
	{ mux_case_346297 float 32 regular  }
	{ conv float 32 regular  }
	{ mux_case_378373_out float 32 regular {pointer 1}  }
	{ mux_case_277366_out float 32 regular {pointer 1}  }
	{ mux_case_176359_out float 32 regular {pointer 1}  }
	{ mux_case_075354_out float 32 regular {pointer 1}  }
	{ mux_case_374347_out float 32 regular {pointer 1}  }
	{ mux_case_273340_out float 32 regular {pointer 1}  }
	{ mux_case_172333_out float 32 regular {pointer 1}  }
	{ mux_case_071328_out float 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "mux_case_378375", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_277368", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_176361", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_075356", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_374349", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_273342", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_172335", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_071330", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_0215_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_1219_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_2225_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_3231_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_035237_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_136241_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_237247_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_338253_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_039259", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_140263", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_241269", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_342275", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_043281", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_144285", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_245291", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_346297", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "conv", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mux_case_378373_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_277366_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_176359_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_075354_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_374347_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_273340_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_172333_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "mux_case_071328_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 75
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mux_case_378375 sc_in sc_lv 32 signal 0 } 
	{ mux_case_277368 sc_in sc_lv 32 signal 1 } 
	{ mux_case_176361 sc_in sc_lv 32 signal 2 } 
	{ mux_case_075356 sc_in sc_lv 32 signal 3 } 
	{ mux_case_374349 sc_in sc_lv 32 signal 4 } 
	{ mux_case_273342 sc_in sc_lv 32 signal 5 } 
	{ mux_case_172335 sc_in sc_lv 32 signal 6 } 
	{ mux_case_071330 sc_in sc_lv 32 signal 7 } 
	{ mux_case_0215_reload sc_in sc_lv 32 signal 8 } 
	{ mux_case_1219_reload sc_in sc_lv 32 signal 9 } 
	{ mux_case_2225_reload sc_in sc_lv 32 signal 10 } 
	{ mux_case_3231_reload sc_in sc_lv 32 signal 11 } 
	{ mux_case_035237_reload sc_in sc_lv 32 signal 12 } 
	{ mux_case_136241_reload sc_in sc_lv 32 signal 13 } 
	{ mux_case_237247_reload sc_in sc_lv 32 signal 14 } 
	{ mux_case_338253_reload sc_in sc_lv 32 signal 15 } 
	{ mux_case_039259 sc_in sc_lv 32 signal 16 } 
	{ mux_case_140263 sc_in sc_lv 32 signal 17 } 
	{ mux_case_241269 sc_in sc_lv 32 signal 18 } 
	{ mux_case_342275 sc_in sc_lv 32 signal 19 } 
	{ mux_case_043281 sc_in sc_lv 32 signal 20 } 
	{ mux_case_144285 sc_in sc_lv 32 signal 21 } 
	{ mux_case_245291 sc_in sc_lv 32 signal 22 } 
	{ mux_case_346297 sc_in sc_lv 32 signal 23 } 
	{ conv sc_in sc_lv 32 signal 24 } 
	{ mux_case_378373_out sc_out sc_lv 32 signal 25 } 
	{ mux_case_378373_out_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ mux_case_277366_out sc_out sc_lv 32 signal 26 } 
	{ mux_case_277366_out_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ mux_case_176359_out sc_out sc_lv 32 signal 27 } 
	{ mux_case_176359_out_ap_vld sc_out sc_logic 1 outvld 27 } 
	{ mux_case_075354_out sc_out sc_lv 32 signal 28 } 
	{ mux_case_075354_out_ap_vld sc_out sc_logic 1 outvld 28 } 
	{ mux_case_374347_out sc_out sc_lv 32 signal 29 } 
	{ mux_case_374347_out_ap_vld sc_out sc_logic 1 outvld 29 } 
	{ mux_case_273340_out sc_out sc_lv 32 signal 30 } 
	{ mux_case_273340_out_ap_vld sc_out sc_logic 1 outvld 30 } 
	{ mux_case_172333_out sc_out sc_lv 32 signal 31 } 
	{ mux_case_172333_out_ap_vld sc_out sc_logic 1 outvld 31 } 
	{ mux_case_071328_out sc_out sc_lv 32 signal 32 } 
	{ mux_case_071328_out_ap_vld sc_out sc_logic 1 outvld 32 } 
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
 	{ "name": "mux_case_378375", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_378375", "role": "default" }} , 
 	{ "name": "mux_case_277368", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_277368", "role": "default" }} , 
 	{ "name": "mux_case_176361", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_176361", "role": "default" }} , 
 	{ "name": "mux_case_075356", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_075356", "role": "default" }} , 
 	{ "name": "mux_case_374349", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_374349", "role": "default" }} , 
 	{ "name": "mux_case_273342", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_273342", "role": "default" }} , 
 	{ "name": "mux_case_172335", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_172335", "role": "default" }} , 
 	{ "name": "mux_case_071330", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_071330", "role": "default" }} , 
 	{ "name": "mux_case_0215_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_0215_reload", "role": "default" }} , 
 	{ "name": "mux_case_1219_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_1219_reload", "role": "default" }} , 
 	{ "name": "mux_case_2225_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_2225_reload", "role": "default" }} , 
 	{ "name": "mux_case_3231_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_3231_reload", "role": "default" }} , 
 	{ "name": "mux_case_035237_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_035237_reload", "role": "default" }} , 
 	{ "name": "mux_case_136241_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_136241_reload", "role": "default" }} , 
 	{ "name": "mux_case_237247_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_237247_reload", "role": "default" }} , 
 	{ "name": "mux_case_338253_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_338253_reload", "role": "default" }} , 
 	{ "name": "mux_case_039259", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_039259", "role": "default" }} , 
 	{ "name": "mux_case_140263", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_140263", "role": "default" }} , 
 	{ "name": "mux_case_241269", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_241269", "role": "default" }} , 
 	{ "name": "mux_case_342275", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_342275", "role": "default" }} , 
 	{ "name": "mux_case_043281", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_043281", "role": "default" }} , 
 	{ "name": "mux_case_144285", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_144285", "role": "default" }} , 
 	{ "name": "mux_case_245291", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_245291", "role": "default" }} , 
 	{ "name": "mux_case_346297", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_346297", "role": "default" }} , 
 	{ "name": "conv", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "conv", "role": "default" }} , 
 	{ "name": "mux_case_378373_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_378373_out", "role": "default" }} , 
 	{ "name": "mux_case_378373_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_378373_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_277366_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_277366_out", "role": "default" }} , 
 	{ "name": "mux_case_277366_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_277366_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_176359_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_176359_out", "role": "default" }} , 
 	{ "name": "mux_case_176359_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_176359_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_075354_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_075354_out", "role": "default" }} , 
 	{ "name": "mux_case_075354_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_075354_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_374347_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_374347_out", "role": "default" }} , 
 	{ "name": "mux_case_374347_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_374347_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_273340_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_273340_out", "role": "default" }} , 
 	{ "name": "mux_case_273340_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_273340_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_172333_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_172333_out", "role": "default" }} , 
 	{ "name": "mux_case_172333_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_172333_out", "role": "ap_vld" }} , 
 	{ "name": "mux_case_071328_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mux_case_071328_out", "role": "default" }} , 
 	{ "name": "mux_case_071328_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "mux_case_071328_out", "role": "ap_vld" }} , 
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U24", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U25", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U26", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_2_32_1_1_U27", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		mux_case_071328_out {Type O LastRead -1 FirstWrite 7}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "13", "Max" : "13"}
	, {"Name" : "Interval", "Min" : "13", "Max" : "13"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	mux_case_378375 { ap_none {  { mux_case_378375 in_data 0 32 } } }
	mux_case_277368 { ap_none {  { mux_case_277368 in_data 0 32 } } }
	mux_case_176361 { ap_none {  { mux_case_176361 in_data 0 32 } } }
	mux_case_075356 { ap_none {  { mux_case_075356 in_data 0 32 } } }
	mux_case_374349 { ap_none {  { mux_case_374349 in_data 0 32 } } }
	mux_case_273342 { ap_none {  { mux_case_273342 in_data 0 32 } } }
	mux_case_172335 { ap_none {  { mux_case_172335 in_data 0 32 } } }
	mux_case_071330 { ap_none {  { mux_case_071330 in_data 0 32 } } }
	mux_case_0215_reload { ap_none {  { mux_case_0215_reload in_data 0 32 } } }
	mux_case_1219_reload { ap_none {  { mux_case_1219_reload in_data 0 32 } } }
	mux_case_2225_reload { ap_none {  { mux_case_2225_reload in_data 0 32 } } }
	mux_case_3231_reload { ap_none {  { mux_case_3231_reload in_data 0 32 } } }
	mux_case_035237_reload { ap_none {  { mux_case_035237_reload in_data 0 32 } } }
	mux_case_136241_reload { ap_none {  { mux_case_136241_reload in_data 0 32 } } }
	mux_case_237247_reload { ap_none {  { mux_case_237247_reload in_data 0 32 } } }
	mux_case_338253_reload { ap_none {  { mux_case_338253_reload in_data 0 32 } } }
	mux_case_039259 { ap_none {  { mux_case_039259 in_data 0 32 } } }
	mux_case_140263 { ap_none {  { mux_case_140263 in_data 0 32 } } }
	mux_case_241269 { ap_none {  { mux_case_241269 in_data 0 32 } } }
	mux_case_342275 { ap_none {  { mux_case_342275 in_data 0 32 } } }
	mux_case_043281 { ap_none {  { mux_case_043281 in_data 0 32 } } }
	mux_case_144285 { ap_none {  { mux_case_144285 in_data 0 32 } } }
	mux_case_245291 { ap_none {  { mux_case_245291 in_data 0 32 } } }
	mux_case_346297 { ap_none {  { mux_case_346297 in_data 0 32 } } }
	conv { ap_none {  { conv in_data 0 32 } } }
	mux_case_378373_out { ap_vld {  { mux_case_378373_out out_data 1 32 }  { mux_case_378373_out_ap_vld out_vld 1 1 } } }
	mux_case_277366_out { ap_vld {  { mux_case_277366_out out_data 1 32 }  { mux_case_277366_out_ap_vld out_vld 1 1 } } }
	mux_case_176359_out { ap_vld {  { mux_case_176359_out out_data 1 32 }  { mux_case_176359_out_ap_vld out_vld 1 1 } } }
	mux_case_075354_out { ap_vld {  { mux_case_075354_out out_data 1 32 }  { mux_case_075354_out_ap_vld out_vld 1 1 } } }
	mux_case_374347_out { ap_vld {  { mux_case_374347_out out_data 1 32 }  { mux_case_374347_out_ap_vld out_vld 1 1 } } }
	mux_case_273340_out { ap_vld {  { mux_case_273340_out out_data 1 32 }  { mux_case_273340_out_ap_vld out_vld 1 1 } } }
	mux_case_172333_out { ap_vld {  { mux_case_172333_out out_data 1 32 }  { mux_case_172333_out_ap_vld out_vld 1 1 } } }
	mux_case_071328_out { ap_vld {  { mux_case_071328_out out_data 1 32 }  { mux_case_071328_out_ap_vld out_vld 1 1 } } }
}
