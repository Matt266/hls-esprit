set moduleName matrixMultiplyAddTree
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
set C_modelName {matrixMultiplyAddTree}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict A_re_0 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_re_1 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_re_2 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_re_3 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_im_0 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_im_1 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_im_2 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict A_im_3 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_re_0 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_re_1 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_re_2 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_re_3 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_im_0 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_im_1 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_im_2 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict B_im_3 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict C_re { MEM_WIDTH 32 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict C_im { MEM_WIDTH 32 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ A_re_0 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ A_re_1 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ A_re_2 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ A_re_3 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ A_im_0 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ A_im_1 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ A_im_2 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ A_im_3 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ B_re_0 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ B_re_1 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ B_re_2 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ B_re_3 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ B_im_0 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ B_im_1 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ B_im_2 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ B_im_3 float 32 regular {array 4 { 1 3 } 1 1 }  }
	{ C_re float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ C_im float 32 regular {array 16 { 0 3 } 0 1 }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "A_re_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_re_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_re_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_re_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_re_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_im_0", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_im_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_im_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "B_im_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "C_re", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "C_im", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 62
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ A_re_0_address0 sc_out sc_lv 2 signal 0 } 
	{ A_re_0_ce0 sc_out sc_logic 1 signal 0 } 
	{ A_re_0_q0 sc_in sc_lv 32 signal 0 } 
	{ A_re_1_address0 sc_out sc_lv 2 signal 1 } 
	{ A_re_1_ce0 sc_out sc_logic 1 signal 1 } 
	{ A_re_1_q0 sc_in sc_lv 32 signal 1 } 
	{ A_re_2_address0 sc_out sc_lv 2 signal 2 } 
	{ A_re_2_ce0 sc_out sc_logic 1 signal 2 } 
	{ A_re_2_q0 sc_in sc_lv 32 signal 2 } 
	{ A_re_3_address0 sc_out sc_lv 2 signal 3 } 
	{ A_re_3_ce0 sc_out sc_logic 1 signal 3 } 
	{ A_re_3_q0 sc_in sc_lv 32 signal 3 } 
	{ A_im_0_address0 sc_out sc_lv 2 signal 4 } 
	{ A_im_0_ce0 sc_out sc_logic 1 signal 4 } 
	{ A_im_0_q0 sc_in sc_lv 32 signal 4 } 
	{ A_im_1_address0 sc_out sc_lv 2 signal 5 } 
	{ A_im_1_ce0 sc_out sc_logic 1 signal 5 } 
	{ A_im_1_q0 sc_in sc_lv 32 signal 5 } 
	{ A_im_2_address0 sc_out sc_lv 2 signal 6 } 
	{ A_im_2_ce0 sc_out sc_logic 1 signal 6 } 
	{ A_im_2_q0 sc_in sc_lv 32 signal 6 } 
	{ A_im_3_address0 sc_out sc_lv 2 signal 7 } 
	{ A_im_3_ce0 sc_out sc_logic 1 signal 7 } 
	{ A_im_3_q0 sc_in sc_lv 32 signal 7 } 
	{ B_re_0_address0 sc_out sc_lv 2 signal 8 } 
	{ B_re_0_ce0 sc_out sc_logic 1 signal 8 } 
	{ B_re_0_q0 sc_in sc_lv 32 signal 8 } 
	{ B_re_1_address0 sc_out sc_lv 2 signal 9 } 
	{ B_re_1_ce0 sc_out sc_logic 1 signal 9 } 
	{ B_re_1_q0 sc_in sc_lv 32 signal 9 } 
	{ B_re_2_address0 sc_out sc_lv 2 signal 10 } 
	{ B_re_2_ce0 sc_out sc_logic 1 signal 10 } 
	{ B_re_2_q0 sc_in sc_lv 32 signal 10 } 
	{ B_re_3_address0 sc_out sc_lv 2 signal 11 } 
	{ B_re_3_ce0 sc_out sc_logic 1 signal 11 } 
	{ B_re_3_q0 sc_in sc_lv 32 signal 11 } 
	{ B_im_0_address0 sc_out sc_lv 2 signal 12 } 
	{ B_im_0_ce0 sc_out sc_logic 1 signal 12 } 
	{ B_im_0_q0 sc_in sc_lv 32 signal 12 } 
	{ B_im_1_address0 sc_out sc_lv 2 signal 13 } 
	{ B_im_1_ce0 sc_out sc_logic 1 signal 13 } 
	{ B_im_1_q0 sc_in sc_lv 32 signal 13 } 
	{ B_im_2_address0 sc_out sc_lv 2 signal 14 } 
	{ B_im_2_ce0 sc_out sc_logic 1 signal 14 } 
	{ B_im_2_q0 sc_in sc_lv 32 signal 14 } 
	{ B_im_3_address0 sc_out sc_lv 2 signal 15 } 
	{ B_im_3_ce0 sc_out sc_logic 1 signal 15 } 
	{ B_im_3_q0 sc_in sc_lv 32 signal 15 } 
	{ C_re_address0 sc_out sc_lv 4 signal 16 } 
	{ C_re_ce0 sc_out sc_logic 1 signal 16 } 
	{ C_re_we0 sc_out sc_logic 1 signal 16 } 
	{ C_re_d0 sc_out sc_lv 32 signal 16 } 
	{ C_im_address0 sc_out sc_lv 4 signal 17 } 
	{ C_im_ce0 sc_out sc_logic 1 signal 17 } 
	{ C_im_we0 sc_out sc_logic 1 signal 17 } 
	{ C_im_d0 sc_out sc_lv 32 signal 17 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "A_re_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_0", "role": "address0" }} , 
 	{ "name": "A_re_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_0", "role": "ce0" }} , 
 	{ "name": "A_re_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_0", "role": "q0" }} , 
 	{ "name": "A_re_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_1", "role": "address0" }} , 
 	{ "name": "A_re_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_1", "role": "ce0" }} , 
 	{ "name": "A_re_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_1", "role": "q0" }} , 
 	{ "name": "A_re_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_2", "role": "address0" }} , 
 	{ "name": "A_re_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_2", "role": "ce0" }} , 
 	{ "name": "A_re_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_2", "role": "q0" }} , 
 	{ "name": "A_re_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_re_3", "role": "address0" }} , 
 	{ "name": "A_re_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_re_3", "role": "ce0" }} , 
 	{ "name": "A_re_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_re_3", "role": "q0" }} , 
 	{ "name": "A_im_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_0", "role": "address0" }} , 
 	{ "name": "A_im_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_0", "role": "ce0" }} , 
 	{ "name": "A_im_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_0", "role": "q0" }} , 
 	{ "name": "A_im_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_1", "role": "address0" }} , 
 	{ "name": "A_im_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_1", "role": "ce0" }} , 
 	{ "name": "A_im_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_1", "role": "q0" }} , 
 	{ "name": "A_im_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_2", "role": "address0" }} , 
 	{ "name": "A_im_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_2", "role": "ce0" }} , 
 	{ "name": "A_im_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_2", "role": "q0" }} , 
 	{ "name": "A_im_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "A_im_3", "role": "address0" }} , 
 	{ "name": "A_im_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "A_im_3", "role": "ce0" }} , 
 	{ "name": "A_im_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "A_im_3", "role": "q0" }} , 
 	{ "name": "B_re_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_re_0", "role": "address0" }} , 
 	{ "name": "B_re_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_re_0", "role": "ce0" }} , 
 	{ "name": "B_re_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_re_0", "role": "q0" }} , 
 	{ "name": "B_re_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_re_1", "role": "address0" }} , 
 	{ "name": "B_re_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_re_1", "role": "ce0" }} , 
 	{ "name": "B_re_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_re_1", "role": "q0" }} , 
 	{ "name": "B_re_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_re_2", "role": "address0" }} , 
 	{ "name": "B_re_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_re_2", "role": "ce0" }} , 
 	{ "name": "B_re_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_re_2", "role": "q0" }} , 
 	{ "name": "B_re_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_re_3", "role": "address0" }} , 
 	{ "name": "B_re_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_re_3", "role": "ce0" }} , 
 	{ "name": "B_re_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_re_3", "role": "q0" }} , 
 	{ "name": "B_im_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_im_0", "role": "address0" }} , 
 	{ "name": "B_im_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_im_0", "role": "ce0" }} , 
 	{ "name": "B_im_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_im_0", "role": "q0" }} , 
 	{ "name": "B_im_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_im_1", "role": "address0" }} , 
 	{ "name": "B_im_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_im_1", "role": "ce0" }} , 
 	{ "name": "B_im_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_im_1", "role": "q0" }} , 
 	{ "name": "B_im_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_im_2", "role": "address0" }} , 
 	{ "name": "B_im_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_im_2", "role": "ce0" }} , 
 	{ "name": "B_im_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_im_2", "role": "q0" }} , 
 	{ "name": "B_im_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "B_im_3", "role": "address0" }} , 
 	{ "name": "B_im_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "B_im_3", "role": "ce0" }} , 
 	{ "name": "B_im_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "B_im_3", "role": "q0" }} , 
 	{ "name": "C_re_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "C_re", "role": "address0" }} , 
 	{ "name": "C_re_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "C_re", "role": "ce0" }} , 
 	{ "name": "C_re_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "C_re", "role": "we0" }} , 
 	{ "name": "C_re_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "C_re", "role": "d0" }} , 
 	{ "name": "C_im_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "C_im", "role": "address0" }} , 
 	{ "name": "C_im_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "C_im", "role": "ce0" }} , 
 	{ "name": "C_im_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "C_im", "role": "we0" }} , 
 	{ "name": "C_im_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "C_im", "role": "d0" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31"],
		"CDFG" : "matrixMultiplyAddTree",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "33", "EstimateLatencyMax" : "33",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter16", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter16", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U427", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U428", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U429", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U430", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U431", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U432", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fsub_32ns_32ns_32_4_full_dsp_1_U433", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U434", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U435", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U436", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U437", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U438", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U439", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fadd_32ns_32ns_32_4_full_dsp_1_U440", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U441", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U442", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U443", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U444", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U445", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U446", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U447", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U448", "Parent" : "0"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U449", "Parent" : "0"},
	{"ID" : "24", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U450", "Parent" : "0"},
	{"ID" : "25", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U451", "Parent" : "0"},
	{"ID" : "26", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U452", "Parent" : "0"},
	{"ID" : "27", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U453", "Parent" : "0"},
	{"ID" : "28", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U454", "Parent" : "0"},
	{"ID" : "29", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U455", "Parent" : "0"},
	{"ID" : "30", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fmul_32ns_32ns_32_3_max_dsp_1_U456", "Parent" : "0"},
	{"ID" : "31", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	matrixMultiplyAddTree {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 0 FirstWrite -1}
		A_re_3 {Type I LastRead 0 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 0 FirstWrite -1}
		A_im_3 {Type I LastRead 0 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 0 FirstWrite -1}
		B_re_3 {Type I LastRead 0 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 0 FirstWrite -1}
		B_im_3 {Type I LastRead 0 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 16}
		C_im {Type O LastRead -1 FirstWrite 16}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "33", "Max" : "33"}
	, {"Name" : "Interval", "Min" : "33", "Max" : "33"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	A_re_0 { ap_memory {  { A_re_0_address0 mem_address 1 2 }  { A_re_0_ce0 mem_ce 1 1 }  { A_re_0_q0 mem_dout 0 32 } } }
	A_re_1 { ap_memory {  { A_re_1_address0 mem_address 1 2 }  { A_re_1_ce0 mem_ce 1 1 }  { A_re_1_q0 mem_dout 0 32 } } }
	A_re_2 { ap_memory {  { A_re_2_address0 mem_address 1 2 }  { A_re_2_ce0 mem_ce 1 1 }  { A_re_2_q0 mem_dout 0 32 } } }
	A_re_3 { ap_memory {  { A_re_3_address0 mem_address 1 2 }  { A_re_3_ce0 mem_ce 1 1 }  { A_re_3_q0 mem_dout 0 32 } } }
	A_im_0 { ap_memory {  { A_im_0_address0 mem_address 1 2 }  { A_im_0_ce0 mem_ce 1 1 }  { A_im_0_q0 mem_dout 0 32 } } }
	A_im_1 { ap_memory {  { A_im_1_address0 mem_address 1 2 }  { A_im_1_ce0 mem_ce 1 1 }  { A_im_1_q0 mem_dout 0 32 } } }
	A_im_2 { ap_memory {  { A_im_2_address0 mem_address 1 2 }  { A_im_2_ce0 mem_ce 1 1 }  { A_im_2_q0 mem_dout 0 32 } } }
	A_im_3 { ap_memory {  { A_im_3_address0 mem_address 1 2 }  { A_im_3_ce0 mem_ce 1 1 }  { A_im_3_q0 mem_dout 0 32 } } }
	B_re_0 { ap_memory {  { B_re_0_address0 mem_address 1 2 }  { B_re_0_ce0 mem_ce 1 1 }  { B_re_0_q0 mem_dout 0 32 } } }
	B_re_1 { ap_memory {  { B_re_1_address0 mem_address 1 2 }  { B_re_1_ce0 mem_ce 1 1 }  { B_re_1_q0 mem_dout 0 32 } } }
	B_re_2 { ap_memory {  { B_re_2_address0 mem_address 1 2 }  { B_re_2_ce0 mem_ce 1 1 }  { B_re_2_q0 mem_dout 0 32 } } }
	B_re_3 { ap_memory {  { B_re_3_address0 mem_address 1 2 }  { B_re_3_ce0 mem_ce 1 1 }  { B_re_3_q0 mem_dout 0 32 } } }
	B_im_0 { ap_memory {  { B_im_0_address0 mem_address 1 2 }  { B_im_0_ce0 mem_ce 1 1 }  { B_im_0_q0 mem_dout 0 32 } } }
	B_im_1 { ap_memory {  { B_im_1_address0 mem_address 1 2 }  { B_im_1_ce0 mem_ce 1 1 }  { B_im_1_q0 mem_dout 0 32 } } }
	B_im_2 { ap_memory {  { B_im_2_address0 mem_address 1 2 }  { B_im_2_ce0 mem_ce 1 1 }  { B_im_2_q0 mem_dout 0 32 } } }
	B_im_3 { ap_memory {  { B_im_3_address0 mem_address 1 2 }  { B_im_3_ce0 mem_ce 1 1 }  { B_im_3_q0 mem_dout 0 32 } } }
	C_re { ap_memory {  { C_re_address0 mem_address 1 4 }  { C_re_ce0 mem_ce 1 1 }  { C_re_we0 mem_we 1 1 }  { C_re_d0 mem_din 1 32 } } }
	C_im { ap_memory {  { C_im_address0 mem_address 1 4 }  { C_im_ce0 mem_ce 1 1 }  { C_im_we0 mem_we 1 1 }  { C_im_d0 mem_din 1 32 } } }
}
