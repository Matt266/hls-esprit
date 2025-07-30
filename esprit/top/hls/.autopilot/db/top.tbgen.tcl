set moduleName top
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type dataflow
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set C_modelName {top}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ args_Delta int 32 regular {axi_slave 0}  }
	{ args_frequency int 32 regular {axi_slave 0}  }
	{ args_c int 32 regular {axi_slave 0}  }
	{ args_num_snapshots int 32 regular {axi_slave 0}  }
	{ args_vec_iters int 32 regular {axi_slave 0}  }
	{ args_val_iters int 32 regular {axi_slave 0}  }
	{ args_axis_packet_size int 32 regular {axi_slave 0}  }
	{ args_invert_channel int 8 regular {axi_slave 0}  }
	{ in1_real int 16 regular {axi_s 0 volatile  { in1_real Data } }  }
	{ in1_imag int 16 regular {axi_s 0 volatile  { in1_imag Data } }  }
	{ in2_real int 16 regular {axi_s 0 volatile  { in2_real Data } }  }
	{ in2_imag int 16 regular {axi_s 0 volatile  { in2_imag Data } }  }
	{ in3_real int 16 regular {axi_s 0 volatile  { in3_real Data } }  }
	{ in3_imag int 16 regular {axi_s 0 volatile  { in3_imag Data } }  }
	{ in4_real int 16 regular {axi_s 0 volatile  { in4_real Data } }  }
	{ in4_imag int 16 regular {axi_s 0 volatile  { in4_imag Data } }  }
	{ outStrm_V_data_V int 32 regular {axi_s 1 volatile  { outStrm Data } }  }
	{ outStrm_V_last_V int 1 regular {axi_s 1 volatile  { outStrm Last } }  }
}
set hasAXIMCache 0
set hasAXIML2Cache 0
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "args_Delta", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":20}, "offset_end" : {"in":27}} , 
 	{ "Name" : "args_frequency", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":28}, "offset_end" : {"in":35}} , 
 	{ "Name" : "args_c", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":36}, "offset_end" : {"in":43}} , 
 	{ "Name" : "args_num_snapshots", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":44}, "offset_end" : {"in":51}} , 
 	{ "Name" : "args_vec_iters", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":52}, "offset_end" : {"in":59}} , 
 	{ "Name" : "args_val_iters", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":60}, "offset_end" : {"in":67}} , 
 	{ "Name" : "args_axis_packet_size", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":68}, "offset_end" : {"in":75}} , 
 	{ "Name" : "args_invert_channel", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 8, "direction" : "READONLY", "offset" : {"in":76}, "offset_end" : {"in":83}} , 
 	{ "Name" : "in1_real", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in1_imag", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in2_real", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in2_imag", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in3_real", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in3_imag", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in4_real", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "in4_imag", "interface" : "axis", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "outStrm_V_data_V", "interface" : "axis", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "outStrm_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 48
set portList { 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 7 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 7 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
	{ in1_real_TDATA sc_in sc_lv 16 signal 8 } 
	{ in1_imag_TDATA sc_in sc_lv 16 signal 9 } 
	{ in2_real_TDATA sc_in sc_lv 16 signal 10 } 
	{ in2_imag_TDATA sc_in sc_lv 16 signal 11 } 
	{ in3_real_TDATA sc_in sc_lv 16 signal 12 } 
	{ in3_imag_TDATA sc_in sc_lv 16 signal 13 } 
	{ in4_real_TDATA sc_in sc_lv 16 signal 14 } 
	{ in4_imag_TDATA sc_in sc_lv 16 signal 15 } 
	{ outStrm_TDATA sc_out sc_lv 32 signal 16 } 
	{ outStrm_TLAST sc_out sc_lv 1 signal 17 } 
	{ in1_real_TVALID sc_in sc_logic 1 invld 8 } 
	{ in1_real_TREADY sc_out sc_logic 1 inacc 8 } 
	{ in1_imag_TVALID sc_in sc_logic 1 invld 9 } 
	{ in1_imag_TREADY sc_out sc_logic 1 inacc 9 } 
	{ in2_real_TVALID sc_in sc_logic 1 invld 10 } 
	{ in2_real_TREADY sc_out sc_logic 1 inacc 10 } 
	{ in2_imag_TVALID sc_in sc_logic 1 invld 11 } 
	{ in2_imag_TREADY sc_out sc_logic 1 inacc 11 } 
	{ in3_real_TVALID sc_in sc_logic 1 invld 12 } 
	{ in3_real_TREADY sc_out sc_logic 1 inacc 12 } 
	{ in3_imag_TVALID sc_in sc_logic 1 invld 13 } 
	{ in3_imag_TREADY sc_out sc_logic 1 inacc 13 } 
	{ in4_real_TVALID sc_in sc_logic 1 invld 14 } 
	{ in4_real_TREADY sc_out sc_logic 1 inacc 14 } 
	{ in4_imag_TVALID sc_in sc_logic 1 invld 15 } 
	{ in4_imag_TREADY sc_out sc_logic 1 inacc 15 } 
	{ outStrm_TVALID sc_out sc_logic 1 outvld 17 } 
	{ outStrm_TREADY sc_in sc_logic 1 outacc 17 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"top","role":"start","value":"0","valid_bit":"0"},{"name":"top","role":"continue","value":"0","valid_bit":"4"},{"name":"top","role":"auto_start","value":"0","valid_bit":"7"},{"name":"args_Delta","role":"data","value":"20"},{"name":"args_frequency","role":"data","value":"28"},{"name":"args_c","role":"data","value":"36"},{"name":"args_num_snapshots","role":"data","value":"44"},{"name":"args_vec_iters","role":"data","value":"52"},{"name":"args_val_iters","role":"data","value":"60"},{"name":"args_axis_packet_size","role":"data","value":"68"},{"name":"args_invert_channel","role":"data","value":"76"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"top","role":"start","value":"0","valid_bit":"0"},{"name":"top","role":"done","value":"0","valid_bit":"1"},{"name":"top","role":"idle","value":"0","valid_bit":"2"},{"name":"top","role":"ready","value":"0","valid_bit":"3"},{"name":"top","role":"auto_start","value":"0","valid_bit":"7"}] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "in1_real_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in1_real", "role": "TDATA" }} , 
 	{ "name": "in1_imag_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in1_imag", "role": "TDATA" }} , 
 	{ "name": "in2_real_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in2_real", "role": "TDATA" }} , 
 	{ "name": "in2_imag_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in2_imag", "role": "TDATA" }} , 
 	{ "name": "in3_real_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in3_real", "role": "TDATA" }} , 
 	{ "name": "in3_imag_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in3_imag", "role": "TDATA" }} , 
 	{ "name": "in4_real_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in4_real", "role": "TDATA" }} , 
 	{ "name": "in4_imag_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "in4_imag", "role": "TDATA" }} , 
 	{ "name": "outStrm_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "outStrm_V_data_V", "role": "default" }} , 
 	{ "name": "outStrm_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "in1_real_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in1_real", "role": "TVALID" }} , 
 	{ "name": "in1_real_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in1_real", "role": "TREADY" }} , 
 	{ "name": "in1_imag_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in1_imag", "role": "TVALID" }} , 
 	{ "name": "in1_imag_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in1_imag", "role": "TREADY" }} , 
 	{ "name": "in2_real_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in2_real", "role": "TVALID" }} , 
 	{ "name": "in2_real_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in2_real", "role": "TREADY" }} , 
 	{ "name": "in2_imag_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in2_imag", "role": "TVALID" }} , 
 	{ "name": "in2_imag_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in2_imag", "role": "TREADY" }} , 
 	{ "name": "in3_real_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in3_real", "role": "TVALID" }} , 
 	{ "name": "in3_real_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in3_real", "role": "TREADY" }} , 
 	{ "name": "in3_imag_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in3_imag", "role": "TVALID" }} , 
 	{ "name": "in3_imag_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in3_imag", "role": "TREADY" }} , 
 	{ "name": "in4_real_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in4_real", "role": "TVALID" }} , 
 	{ "name": "in4_real_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in4_real", "role": "TREADY" }} , 
 	{ "name": "in4_imag_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "in4_imag", "role": "TVALID" }} , 
 	{ "name": "in4_imag_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "in4_imag", "role": "TREADY" }} , 
 	{ "name": "outStrm_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "outStrm_V_last_V", "role": "default" }} , 
 	{ "name": "outStrm_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "outStrm_V_last_V", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "17", "819", "828", "829", "830", "831", "832", "833", "834", "835", "836", "837", "838", "839"],
		"CDFG" : "top",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "2", "Name" : "entry_proc20_U0"},
			{"ID" : "3", "Name" : "Block_entry_split_proc_U0"}],
		"OutputProcess" : [
			{"ID" : "819", "Name" : "package_output_4_U0"}],
		"Port" : [
			{"Name" : "args_Delta", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_Delta"}]},
			{"Name" : "args_frequency", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_frequency"}]},
			{"Name" : "args_c", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_c"}]},
			{"Name" : "args_num_snapshots", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_num_snapshots"}]},
			{"Name" : "args_vec_iters", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_vec_iters"}]},
			{"Name" : "args_val_iters", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_val_iters"}]},
			{"Name" : "args_axis_packet_size", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "entry_proc20_U0", "Port" : "args_axis_packet_size"}]},
			{"Name" : "args_invert_channel", "Type" : "None", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "Block_entry_split_proc_U0", "Port" : "args_invert_channel"}]},
			{"Name" : "in1_real", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "receive_input_U0", "Port" : "in1_real"}]},
			{"Name" : "in1_imag", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "receive_input_U0", "Port" : "in1_imag"}]},
			{"Name" : "in2_real", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "receive_input_U0", "Port" : "in2_real"}]},
			{"Name" : "in2_imag", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "receive_input_U0", "Port" : "in2_imag"}]},
			{"Name" : "in3_real", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "receive_input_U0", "Port" : "in3_real"}]},
			{"Name" : "in3_imag", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "receive_input_U0", "Port" : "in3_imag"}]},
			{"Name" : "in4_real", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "receive_input_U0", "Port" : "in4_real"}]},
			{"Name" : "in4_imag", "Type" : "Axis", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "4", "SubInstance" : "receive_input_U0", "Port" : "in4_imag"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm",
				"SubConnect" : [
					{"ID" : "819", "SubInstance" : "package_output_4_U0", "Port" : "outStrm_V_data_V"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm",
				"SubConnect" : [
					{"ID" : "819", "SubInstance" : "package_output_4_U0", "Port" : "outStrm_V_last_V"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "cordic_ctab_table_128"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "esprit_4_U0", "Port" : "cordic_apfixed_circ_table_arctan_128"}]},
			{"Name" : "count", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "819", "SubInstance" : "package_output_4_U0", "Port" : "count"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.control_s_axi_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.entry_proc20_U0", "Parent" : "0",
		"CDFG" : "entry_proc20",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "args_axis_packet_size", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_axis_packet_size_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["819"], "DependentChan" : "828", "DependentChanDepth" : "5", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_axis_packet_size_c_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.Block_entry_split_proc_U0", "Parent" : "0",
		"CDFG" : "Block_entry_split_proc",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "args_Delta", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_frequency", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_c", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_num_snapshots", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_vec_iters", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_val_iters", "Type" : "None", "Direction" : "I"},
			{"Name" : "args_invert_channel", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.receive_input_U0", "Parent" : "0", "Child" : ["5", "6", "7", "9", "10", "11", "12", "13", "14", "15", "16"],
		"CDFG" : "receive_input",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "829", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "830", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "in1_real", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in1_real_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in1_imag", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in1_imag_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in2_real", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in2_real_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in2_imag", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in2_imag_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in3_real", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in3_real_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in3_imag", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in3_imag_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in4_real", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in4_real_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "in4_imag", "Type" : "Axis", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "in4_imag_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["17","19"], "DependentChan" : "837", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "7", "SubInstance" : "grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396", "Port" : "vectorXStrm", "Inst_start_state" : "11", "Inst_end_state" : "12"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_73_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state12"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.in_real_U", "Parent" : "4"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.in_imag_U", "Parent" : "4"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396", "Parent" : "4", "Child" : ["8"],
		"CDFG" : "receive_input_Pipeline_VITIS_LOOP_84_2",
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
			{"Name" : "in_real", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "in_imag", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorXStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_84_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "8", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396.flow_control_loop_pipe_sequential_init_U", "Parent" : "7"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.regslice_both_in1_real_U", "Parent" : "4"},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.regslice_both_in1_imag_U", "Parent" : "4"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.regslice_both_in2_real_U", "Parent" : "4"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.regslice_both_in2_imag_U", "Parent" : "4"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.regslice_both_in3_real_U", "Parent" : "4"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.regslice_both_in3_imag_U", "Parent" : "4"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.regslice_both_in4_real_U", "Parent" : "4"},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.receive_input_U0.regslice_both_in4_imag_U", "Parent" : "4"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0", "Parent" : "0", "Child" : ["18", "19", "79", "298", "414", "427", "430", "606", "746", "750", "794", "795", "796", "797", "798", "799", "800", "801", "802", "803", "804", "805", "806", "807", "808", "809", "810", "811", "812", "813", "814", "815", "816", "817", "818"],
		"CDFG" : "esprit_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "18", "Name" : "entry_proc_U0"},
			{"ID" : "19", "Name" : "welford_covariance_4_U0"}],
		"OutputProcess" : [
			{"ID" : "750", "Name" : "retrieve_doas_3_U0"},
			{"ID" : "794", "Name" : "output_number_sources_U0"}],
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "831", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "832", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "833", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "834", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "835", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "836", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "837", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "19", "SubInstance" : "welford_covariance_4_U0", "Port" : "vectorXStrm"}]},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["819"], "DependentChan" : "838", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "750", "SubInstance" : "retrieve_doas_3_U0", "Port" : "vectorDoAsStrm"}]},
			{"Name" : "numberSources", "Type" : "None", "Direction" : "O", "DependentProc" : ["819"], "DependentChan" : "839", "DependentChanDepth" : "2", "DependentChanType" : "1",
				"SubConnect" : [
					{"ID" : "794", "SubInstance" : "output_number_sources_U0", "Port" : "numberSourcesOut"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "79", "SubInstance" : "qr_iteration_4_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "79", "SubInstance" : "qr_iteration_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "79", "SubInstance" : "qr_iteration_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "79", "SubInstance" : "qr_iteration_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "298", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "298", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "298", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "298", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "298", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "298", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "298", "SubInstance" : "mdl_4_U0", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "430", "SubInstance" : "least_squares_3_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "430", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "430", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "430", "SubInstance" : "least_squares_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "606", "SubInstance" : "qr_iteration_3_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "606", "SubInstance" : "qr_iteration_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "606", "SubInstance" : "qr_iteration_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "606", "SubInstance" : "qr_iteration_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "750", "SubInstance" : "retrieve_doas_3_U0", "Port" : "cordic_ctab_table_128"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "750", "SubInstance" : "retrieve_doas_3_U0", "Port" : "cordic_apfixed_circ_table_arctan_128"}]}]},
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.entry_proc_U0", "Parent" : "17",
		"CDFG" : "entry_proc",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "831", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "args_Delta_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["750"], "DependentChan" : "795", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_Delta_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "832", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "args_frequency_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["750"], "DependentChan" : "796", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_frequency_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "833", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "args_c_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["750"], "DependentChan" : "797", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_c_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "835", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "args_vec_iters_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["79"], "DependentChan" : "798", "DependentChanDepth" : "3", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_vec_iters_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "836", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "args_val_iters_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["606"], "DependentChan" : "799", "DependentChanDepth" : "8", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_val_iters_c_blk_n", "Type" : "RtlSignal"}]}]},
	{"ID" : "19", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0", "Parent" : "17", "Child" : ["20", "22", "28", "56", "60", "72", "73", "74", "75", "76", "77", "78"],
		"CDFG" : "welford_covariance_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["3"], "DependentChan" : "834", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["4"], "DependentChan" : "837", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "20", "SubInstance" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_364", "Port" : "vectorXStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["79"], "DependentChan" : "800", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "60", "SubInstance" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503", "Port" : "matrixCovarianceStrm", "Inst_start_state" : "11", "Inst_end_state" : "12"}]},
			{"Name" : "args_num_snapshots_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["298"], "DependentChan" : "801", "DependentChanDepth" : "3", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_num_snapshots_c_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "accumulate_variance", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state9"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364", "Parent" : "19", "Child" : ["21"],
		"CDFG" : "welford_covariance_4_Pipeline_read_data_vector",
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
			{"Name" : "mux_case_3175392_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2174386_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1173380_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0172376_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3370_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2364_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1358_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0354_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "vectorXStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorXStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "mux_case_3175390_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2174384_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1173378_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0172374_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3368_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2362_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1356_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0352_i_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "read_data_vector", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "21", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_read_data_vector_fu_364.flow_control_loop_pipe_sequential_init_U", "Parent" : "20"},
	{"ID" : "22", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386", "Parent" : "19", "Child" : ["23", "24", "25", "26", "27"],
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
	{"ID" : "23", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.sparsemux_9_2_32_1_1_U66", "Parent" : "22"},
	{"ID" : "24", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.sparsemux_9_2_32_1_1_U67", "Parent" : "22"},
	{"ID" : "25", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.sparsemux_9_2_32_1_1_U68", "Parent" : "22"},
	{"ID" : "26", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.sparsemux_9_2_32_1_1_U69", "Parent" : "22"},
	{"ID" : "27", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386.flow_control_loop_pipe_sequential_init_U", "Parent" : "22"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423", "Parent" : "19", "Child" : ["29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55"],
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
	{"ID" : "29", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fsub_32ns_32ns_32_4_full_dsp_1_U108", "Parent" : "28"},
	{"ID" : "30", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fadd_32ns_32ns_32_4_full_dsp_1_U109", "Parent" : "28"},
	{"ID" : "31", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fadd_32ns_32ns_32_4_full_dsp_1_U110", "Parent" : "28"},
	{"ID" : "32", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fadd_32ns_32ns_32_4_full_dsp_1_U111", "Parent" : "28"},
	{"ID" : "33", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fmul_32ns_32ns_32_3_max_dsp_1_U112", "Parent" : "28"},
	{"ID" : "34", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fmul_32ns_32ns_32_3_max_dsp_1_U113", "Parent" : "28"},
	{"ID" : "35", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fmul_32ns_32ns_32_3_max_dsp_1_U114", "Parent" : "28"},
	{"ID" : "36", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.fmul_32ns_32ns_32_3_max_dsp_1_U115", "Parent" : "28"},
	{"ID" : "37", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U116", "Parent" : "28"},
	{"ID" : "38", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U117", "Parent" : "28"},
	{"ID" : "39", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U118", "Parent" : "28"},
	{"ID" : "40", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U119", "Parent" : "28"},
	{"ID" : "41", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U120", "Parent" : "28"},
	{"ID" : "42", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U121", "Parent" : "28"},
	{"ID" : "43", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U122", "Parent" : "28"},
	{"ID" : "44", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U123", "Parent" : "28"},
	{"ID" : "45", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U124", "Parent" : "28"},
	{"ID" : "46", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U125", "Parent" : "28"},
	{"ID" : "47", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U126", "Parent" : "28"},
	{"ID" : "48", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U127", "Parent" : "28"},
	{"ID" : "49", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U128", "Parent" : "28"},
	{"ID" : "50", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U129", "Parent" : "28"},
	{"ID" : "51", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U130", "Parent" : "28"},
	{"ID" : "52", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U131", "Parent" : "28"},
	{"ID" : "53", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U132", "Parent" : "28"},
	{"ID" : "54", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.sparsemux_9_2_32_1_1_U133", "Parent" : "28"},
	{"ID" : "55", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423.flow_control_loop_pipe_sequential_init_U", "Parent" : "28"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_483", "Parent" : "19", "Child" : ["57", "58", "59"],
		"CDFG" : "welford_covariance_4_Pipeline_update_mean",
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
			{"Name" : "mux_case_0208465_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1209470_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2210477_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3211484_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_0212491_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_1213496_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_2214503_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3215510_i_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "mux_case_3183435_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2182429_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1181423_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0180419_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_3179413_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_2178407_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_1177401_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "mux_case_0176397_i_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "update_mean", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "57", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_483.sparsemux_9_2_32_1_1_U192", "Parent" : "56"},
	{"ID" : "58", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_483.sparsemux_9_2_32_1_1_U193", "Parent" : "56"},
	{"ID" : "59", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_update_mean_fu_483.flow_control_loop_pipe_sequential_init_U", "Parent" : "56"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503", "Parent" : "19", "Child" : ["61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71"],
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
	{"ID" : "61", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U212", "Parent" : "60"},
	{"ID" : "62", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U213", "Parent" : "60"},
	{"ID" : "63", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U214", "Parent" : "60"},
	{"ID" : "64", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U215", "Parent" : "60"},
	{"ID" : "65", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U216", "Parent" : "60"},
	{"ID" : "66", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U217", "Parent" : "60"},
	{"ID" : "67", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U218", "Parent" : "60"},
	{"ID" : "68", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U219", "Parent" : "60"},
	{"ID" : "69", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U220", "Parent" : "60"},
	{"ID" : "70", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.sparsemux_9_2_32_1_1_U221", "Parent" : "60"},
	{"ID" : "71", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503.flow_control_loop_pipe_sequential_init_U", "Parent" : "60"},
	{"ID" : "72", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.sitofp_32ns_32_4_no_dsp_1_U256", "Parent" : "19"},
	{"ID" : "73", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.fsub_32ns_32ns_32_4_full_dsp_1_U257", "Parent" : "19"},
	{"ID" : "74", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.fsub_32ns_32ns_32_4_full_dsp_1_U258", "Parent" : "19"},
	{"ID" : "75", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.faddfsub_32ns_32ns_32_4_full_dsp_1_U259", "Parent" : "19"},
	{"ID" : "76", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.faddfsub_32ns_32ns_32_4_full_dsp_1_U260", "Parent" : "19"},
	{"ID" : "77", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.fdiv_32ns_32ns_32_9_no_dsp_1_U261", "Parent" : "19"},
	{"ID" : "78", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.welford_covariance_4_U0.fdiv_32ns_32ns_32_9_no_dsp_1_U262", "Parent" : "19"},
	{"ID" : "79", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0", "Parent" : "17", "Child" : ["80", "82", "84", "290", "292", "294", "295", "296", "297"],
		"CDFG" : "qr_iteration_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "18",
		"StartFifo" : "start_for_qr_iteration_4_U0_U",
		"Port" : [
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["19"], "DependentChan" : "800", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "82", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99", "Port" : "matrixCovarianceStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["298"], "DependentChan" : "802", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "290", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122", "Port" : "vectorCovarianceEigvalsStrm", "Inst_start_state" : "8", "Inst_end_state" : "12"}]},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["414"], "DependentChan" : "803", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "290", "SubInstance" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122", "Port" : "matrixCovarianceEigvecsStrm", "Inst_start_state" : "8", "Inst_end_state" : "12"}]},
			{"Name" : "args_vec_iters", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["18"], "DependentChan" : "798", "DependentChanDepth" : "3", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_vec_iters_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "84", "SubInstance" : "grp_qr_single_iteration_4_s_fu_106", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "84", "SubInstance" : "grp_qr_single_iteration_4_s_fu_106", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "84", "SubInstance" : "grp_qr_single_iteration_4_s_fu_106", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "84", "SubInstance" : "grp_qr_single_iteration_4_s_fu_106", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state12"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "80", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_94", "Parent" : "79", "Child" : ["81"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixUinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_173_1_VITIS_LOOP_174_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "81", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_94.flow_control_loop_pipe_sequential_init_U", "Parent" : "80"},
	{"ID" : "82", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99", "Parent" : "79", "Child" : ["83"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixCovarianceStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_184_3_VITIS_LOOP_185_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "83", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99.flow_control_loop_pipe_sequential_init_U", "Parent" : "82"},
	{"ID" : "84", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106", "Parent" : "79", "Child" : ["85", "167", "169", "226", "283", "284", "285", "286", "287", "288", "289"],
		"CDFG" : "qr_single_iteration_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "328", "EstimateLatencyMax" : "583",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "85", "Name" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0"}],
		"OutputProcess" : [
			{"ID" : "169", "Name" : "matrixMultiply_U0"},
			{"ID" : "226", "Name" : "matrixMultiply_1_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "85", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "169", "SubInstance" : "matrixMultiply_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "226", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUinStrm"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "226", "SubInstance" : "matrixMultiply_1_U0", "Port" : "matrixUoutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "85", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "CONFIG_BATCH_CNTS_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "85", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "85", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "85", "SubInstance" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1"}]}]},
	{"ID" : "85", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0", "Parent" : "84", "Child" : ["86"],
		"CDFG" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "328", "EstimateLatencyMax" : "583",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "86", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["167"], "DependentChan" : "283", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "86", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["169"], "DependentChan" : "284", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "86", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "86", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "86", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "86", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "86", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "86", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "85", "Child" : ["87", "88", "89", "90", "91", "92", "94", "127", "150", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "327", "EstimateLatencyMax" : "582",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "92", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "150", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixQStrm1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "150", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "94", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "94", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "94", "SubInstance" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "87", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_1_U", "Parent" : "86"},
	{"ID" : "88", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "86"},
	{"ID" : "89", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "86"},
	{"ID" : "90", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "86"},
	{"ID" : "91", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "86"},
	{"ID" : "92", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232", "Parent" : "86", "Child" : ["93"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1",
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
			{"Name" : "empty_50", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "col_copy_q_i", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "93", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232.flow_control_loop_pipe_sequential_init_U", "Parent" : "92"},
	{"ID" : "94", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245", "Parent" : "86", "Child" : ["95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "47", "EstimateLatencyMax" : "48",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "sext_ln785", "Type" : "None", "Direction" : "I"},
			{"Name" : "add_ln785", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "95", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1_U", "Parent" : "94"},
	{"ID" : "96", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1_U", "Parent" : "94"},
	{"ID" : "97", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1_U", "Parent" : "94"},
	{"ID" : "98", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U292", "Parent" : "94"},
	{"ID" : "99", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U293", "Parent" : "94"},
	{"ID" : "100", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U294", "Parent" : "94"},
	{"ID" : "101", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U295", "Parent" : "94"},
	{"ID" : "102", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U296", "Parent" : "94"},
	{"ID" : "103", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U297", "Parent" : "94"},
	{"ID" : "104", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fdiv_32ns_32ns_32_9_no_dsp_1_U298", "Parent" : "94"},
	{"ID" : "105", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U299", "Parent" : "94"},
	{"ID" : "106", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U300", "Parent" : "94"},
	{"ID" : "107", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U301", "Parent" : "94"},
	{"ID" : "108", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U302", "Parent" : "94"},
	{"ID" : "109", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U303", "Parent" : "94"},
	{"ID" : "110", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U304", "Parent" : "94"},
	{"ID" : "111", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U305", "Parent" : "94"},
	{"ID" : "112", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U306", "Parent" : "94"},
	{"ID" : "113", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U307", "Parent" : "94"},
	{"ID" : "114", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fcmp_32ns_32ns_1_2_no_dsp_1_U308", "Parent" : "94"},
	{"ID" : "115", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.fsqrt_32ns_32ns_32_8_no_dsp_1_U309", "Parent" : "94"},
	{"ID" : "116", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.sparsemux_7_2_32_1_1_U310", "Parent" : "94"},
	{"ID" : "117", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.flow_control_loop_pipe_sequential_init_U", "Parent" : "94"},
	{"ID" : "118", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.frp_pipeline_valid_U", "Parent" : "94"},
	{"ID" : "119", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_0_U", "Parent" : "94"},
	{"ID" : "120", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_1_U", "Parent" : "94"},
	{"ID" : "121", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_2_U", "Parent" : "94"},
	{"ID" : "122", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_3_U", "Parent" : "94"},
	{"ID" : "123", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_rotations_4_U", "Parent" : "94"},
	{"ID" : "124", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_1_U", "Parent" : "94"},
	{"ID" : "125", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_2_U", "Parent" : "94"},
	{"ID" : "126", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245.pf_to_rot_U", "Parent" : "94"},
	{"ID" : "127", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268", "Parent" : "86", "Child" : ["128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149"],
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
	{"ID" : "128", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U334", "Parent" : "127"},
	{"ID" : "129", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.faddfsub_32ns_32ns_32_4_full_dsp_1_U335", "Parent" : "127"},
	{"ID" : "130", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U336", "Parent" : "127"},
	{"ID" : "131", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fsub_32ns_32ns_32_4_full_dsp_1_U337", "Parent" : "127"},
	{"ID" : "132", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U338", "Parent" : "127"},
	{"ID" : "133", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U339", "Parent" : "127"},
	{"ID" : "134", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U340", "Parent" : "127"},
	{"ID" : "135", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U341", "Parent" : "127"},
	{"ID" : "136", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fadd_32ns_32ns_32_4_full_dsp_1_U342", "Parent" : "127"},
	{"ID" : "137", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U347", "Parent" : "127"},
	{"ID" : "138", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U348", "Parent" : "127"},
	{"ID" : "139", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U349", "Parent" : "127"},
	{"ID" : "140", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U350", "Parent" : "127"},
	{"ID" : "141", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U351", "Parent" : "127"},
	{"ID" : "142", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U352", "Parent" : "127"},
	{"ID" : "143", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U353", "Parent" : "127"},
	{"ID" : "144", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U354", "Parent" : "127"},
	{"ID" : "145", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U355", "Parent" : "127"},
	{"ID" : "146", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U356", "Parent" : "127"},
	{"ID" : "147", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U357", "Parent" : "127"},
	{"ID" : "148", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.fmul_32ns_32ns_32_3_max_dsp_1_U358", "Parent" : "127"},
	{"ID" : "149", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268.flow_control_loop_pipe_sequential_init_U", "Parent" : "127"},
	{"ID" : "150", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290", "Parent" : "86", "Child" : ["151"],
		"CDFG" : "qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2",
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
			{"Name" : "zext_ln849", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "zext_ln862", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "col_assign_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "151", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290.flow_control_loop_pipe_sequential_init_U", "Parent" : "150"},
	{"ID" : "152", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U384", "Parent" : "86"},
	{"ID" : "153", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U385", "Parent" : "86"},
	{"ID" : "154", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U386", "Parent" : "86"},
	{"ID" : "155", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U387", "Parent" : "86"},
	{"ID" : "156", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U388", "Parent" : "86"},
	{"ID" : "157", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U389", "Parent" : "86"},
	{"ID" : "158", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U390", "Parent" : "86"},
	{"ID" : "159", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "86"},
	{"ID" : "160", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "86"},
	{"ID" : "161", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "86"},
	{"ID" : "162", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "86"},
	{"ID" : "163", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "86"},
	{"ID" : "164", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "86"},
	{"ID" : "165", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "86"},
	{"ID" : "166", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0.grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "86"},
	{"ID" : "167", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0", "Parent" : "84", "Child" : ["168"],
		"CDFG" : "copy_matrxStrm_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "85",
		"StartFifo" : "start_for_copy_matrxStrm_4_U0_U",
		"Port" : [
			{"Name" : "matrixQStrm1", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["85"], "DependentChan" : "283", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm1_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["169"], "DependentChan" : "285", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["226"], "DependentChan" : "286", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixQStrm3_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_109_1_VITIS_LOOP_110_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "168", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.copy_matrxStrm_4_U0.flow_control_loop_pipe_U", "Parent" : "167"},
	{"ID" : "169", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0", "Parent" : "84", "Child" : ["170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "190", "192", "224"],
		"CDFG" : "matrixMultiply",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "95", "EstimateLatencyMax" : "95",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "85",
		"StartFifo" : "start_for_matrixMultiply_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["85"], "DependentChan" : "284", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "188", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["167"], "DependentChan" : "285", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "190", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm2", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "224", "SubInstance" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "170", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_re_U", "Parent" : "169"},
	{"ID" : "171", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_re_1_U", "Parent" : "169"},
	{"ID" : "172", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_re_2_U", "Parent" : "169"},
	{"ID" : "173", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_re_3_U", "Parent" : "169"},
	{"ID" : "174", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_im_U", "Parent" : "169"},
	{"ID" : "175", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_im_1_U", "Parent" : "169"},
	{"ID" : "176", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_im_2_U", "Parent" : "169"},
	{"ID" : "177", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.A_im_3_U", "Parent" : "169"},
	{"ID" : "178", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_re_U", "Parent" : "169"},
	{"ID" : "179", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_re_1_U", "Parent" : "169"},
	{"ID" : "180", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_re_2_U", "Parent" : "169"},
	{"ID" : "181", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_re_3_U", "Parent" : "169"},
	{"ID" : "182", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_im_U", "Parent" : "169"},
	{"ID" : "183", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_im_1_U", "Parent" : "169"},
	{"ID" : "184", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_im_2_U", "Parent" : "169"},
	{"ID" : "185", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.B_im_3_U", "Parent" : "169"},
	{"ID" : "186", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.C_re_U", "Parent" : "169"},
	{"ID" : "187", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.C_im_U", "Parent" : "169"},
	{"ID" : "188", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "169", "Child" : ["189"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "189", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "188"},
	{"ID" : "190", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "169", "Child" : ["191"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm2", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm2_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "191", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "190"},
	{"ID" : "192", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "169", "Child" : ["193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223"],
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
	{"ID" : "193", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U428", "Parent" : "192"},
	{"ID" : "194", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U429", "Parent" : "192"},
	{"ID" : "195", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U430", "Parent" : "192"},
	{"ID" : "196", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U431", "Parent" : "192"},
	{"ID" : "197", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U432", "Parent" : "192"},
	{"ID" : "198", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U433", "Parent" : "192"},
	{"ID" : "199", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U434", "Parent" : "192"},
	{"ID" : "200", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U435", "Parent" : "192"},
	{"ID" : "201", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U436", "Parent" : "192"},
	{"ID" : "202", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U437", "Parent" : "192"},
	{"ID" : "203", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U438", "Parent" : "192"},
	{"ID" : "204", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U439", "Parent" : "192"},
	{"ID" : "205", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U440", "Parent" : "192"},
	{"ID" : "206", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U441", "Parent" : "192"},
	{"ID" : "207", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U442", "Parent" : "192"},
	{"ID" : "208", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U443", "Parent" : "192"},
	{"ID" : "209", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U444", "Parent" : "192"},
	{"ID" : "210", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U445", "Parent" : "192"},
	{"ID" : "211", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U446", "Parent" : "192"},
	{"ID" : "212", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U447", "Parent" : "192"},
	{"ID" : "213", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U448", "Parent" : "192"},
	{"ID" : "214", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U449", "Parent" : "192"},
	{"ID" : "215", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U450", "Parent" : "192"},
	{"ID" : "216", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U451", "Parent" : "192"},
	{"ID" : "217", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U452", "Parent" : "192"},
	{"ID" : "218", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U453", "Parent" : "192"},
	{"ID" : "219", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U454", "Parent" : "192"},
	{"ID" : "220", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U455", "Parent" : "192"},
	{"ID" : "221", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U456", "Parent" : "192"},
	{"ID" : "222", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U457", "Parent" : "192"},
	{"ID" : "223", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "192"},
	{"ID" : "224", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "169", "Child" : ["225"],
		"CDFG" : "matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "225", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_U0.grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "224"},
	{"ID" : "226", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0", "Parent" : "84", "Child" : ["227", "228", "229", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "244", "245", "247", "249", "281"],
		"CDFG" : "matrixMultiply_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "95", "EstimateLatencyMax" : "95",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "167",
		"StartFifo" : "start_for_matrixMultiply_1_U0_U",
		"Port" : [
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "245", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Port" : "matrixUinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["167"], "DependentChan" : "286", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "247", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Port" : "matrixQStrm3", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "281", "SubInstance" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Port" : "matrixUoutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "227", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_re_U", "Parent" : "226"},
	{"ID" : "228", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_re_1_U", "Parent" : "226"},
	{"ID" : "229", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_re_2_U", "Parent" : "226"},
	{"ID" : "230", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_re_3_U", "Parent" : "226"},
	{"ID" : "231", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_im_U", "Parent" : "226"},
	{"ID" : "232", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_im_1_U", "Parent" : "226"},
	{"ID" : "233", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_im_2_U", "Parent" : "226"},
	{"ID" : "234", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.A_im_3_U", "Parent" : "226"},
	{"ID" : "235", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_re_U", "Parent" : "226"},
	{"ID" : "236", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_re_1_U", "Parent" : "226"},
	{"ID" : "237", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_re_2_U", "Parent" : "226"},
	{"ID" : "238", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_re_3_U", "Parent" : "226"},
	{"ID" : "239", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_im_U", "Parent" : "226"},
	{"ID" : "240", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_im_1_U", "Parent" : "226"},
	{"ID" : "241", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_im_2_U", "Parent" : "226"},
	{"ID" : "242", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.B_im_3_U", "Parent" : "226"},
	{"ID" : "243", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.C_re_U", "Parent" : "226"},
	{"ID" : "244", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.C_im_U", "Parent" : "226"},
	{"ID" : "245", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100", "Parent" : "226", "Child" : ["246"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixUinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "246", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100.flow_control_loop_pipe_sequential_init_U", "Parent" : "245"},
	{"ID" : "247", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122", "Parent" : "226", "Child" : ["248"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_im_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm3", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm3_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "248", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "247"},
	{"ID" : "249", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136", "Parent" : "226", "Child" : ["250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "280"],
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
	{"ID" : "250", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U428", "Parent" : "249"},
	{"ID" : "251", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U429", "Parent" : "249"},
	{"ID" : "252", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U430", "Parent" : "249"},
	{"ID" : "253", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U431", "Parent" : "249"},
	{"ID" : "254", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U432", "Parent" : "249"},
	{"ID" : "255", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U433", "Parent" : "249"},
	{"ID" : "256", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fsub_32ns_32ns_32_4_full_dsp_1_U434", "Parent" : "249"},
	{"ID" : "257", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U435", "Parent" : "249"},
	{"ID" : "258", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U436", "Parent" : "249"},
	{"ID" : "259", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U437", "Parent" : "249"},
	{"ID" : "260", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U438", "Parent" : "249"},
	{"ID" : "261", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U439", "Parent" : "249"},
	{"ID" : "262", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U440", "Parent" : "249"},
	{"ID" : "263", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fadd_32ns_32ns_32_4_full_dsp_1_U441", "Parent" : "249"},
	{"ID" : "264", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U442", "Parent" : "249"},
	{"ID" : "265", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U443", "Parent" : "249"},
	{"ID" : "266", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U444", "Parent" : "249"},
	{"ID" : "267", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U445", "Parent" : "249"},
	{"ID" : "268", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U446", "Parent" : "249"},
	{"ID" : "269", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U447", "Parent" : "249"},
	{"ID" : "270", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U448", "Parent" : "249"},
	{"ID" : "271", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U449", "Parent" : "249"},
	{"ID" : "272", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U450", "Parent" : "249"},
	{"ID" : "273", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U451", "Parent" : "249"},
	{"ID" : "274", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U452", "Parent" : "249"},
	{"ID" : "275", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U453", "Parent" : "249"},
	{"ID" : "276", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U454", "Parent" : "249"},
	{"ID" : "277", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U455", "Parent" : "249"},
	{"ID" : "278", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U456", "Parent" : "249"},
	{"ID" : "279", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.fmul_32ns_32ns_32_3_max_dsp_1_U457", "Parent" : "249"},
	{"ID" : "280", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiplyAddTree_fu_136.flow_control_loop_pipe_sequential_init_U", "Parent" : "249"},
	{"ID" : "281", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158", "Parent" : "226", "Child" : ["282"],
		"CDFG" : "matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixUoutStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUoutStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "282", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixMultiply_1_U0.grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158.flow_control_loop_pipe_sequential_init_U", "Parent" : "281"},
	{"ID" : "283", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm1_U", "Parent" : "84"},
	{"ID" : "284", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixRStrm_U", "Parent" : "84"},
	{"ID" : "285", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm2_U", "Parent" : "84"},
	{"ID" : "286", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.matrixQStrm3_U", "Parent" : "84"},
	{"ID" : "287", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_copy_matrxStrm_4_U0_U", "Parent" : "84"},
	{"ID" : "288", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_U0_U", "Parent" : "84"},
	{"ID" : "289", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_single_iteration_4_s_fu_106.start_for_matrixMultiply_1_U0_U", "Parent" : "84"},
	{"ID" : "290", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122", "Parent" : "79", "Child" : ["291"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixUinStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceEigvecsStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorCovarianceEigvalsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_204_7_VITIS_LOOP_205_8", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "291", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "290"},
	{"ID" : "292", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6_fu_132", "Parent" : "79", "Child" : ["293"],
		"CDFG" : "qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixToutStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixUoutStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixUoutStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixUinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixUinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_195_5_VITIS_LOOP_196_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "293", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.grp_qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "292"},
	{"ID" : "294", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.matrixTinStrm_i_fifo_U", "Parent" : "79"},
	{"ID" : "295", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.matrixToutStrm_i_fifo_U", "Parent" : "79"},
	{"ID" : "296", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.matrixUinStrm_i_fifo_U", "Parent" : "79"},
	{"ID" : "297", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_4_U0.matrixUoutStrm_i_fifo_U", "Parent" : "79"},
	{"ID" : "298", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0", "Parent" : "17", "Child" : ["299", "301", "412", "413"],
		"CDFG" : "mdl_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "79", "EstimateLatencyMax" : "79",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "19",
		"StartFifo" : "start_for_mdl_4_U0_U",
		"Port" : [
			{"Name" : "args_num_snapshots", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["19"], "DependentChan" : "801", "DependentChanDepth" : "3", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_num_snapshots_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "vectorCovarianceEigvalsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["79"], "DependentChan" : "802", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "299", "SubInstance" : "grp_mdl_4_Pipeline_VITIS_LOOP_88_1_fu_94", "Port" : "vectorCovarianceEigvalsStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "301", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "301", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "301", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "301", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "301", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "301", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "301", "SubInstance" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}]},
	{"ID" : "299", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_88_1_fu_94", "Parent" : "298", "Child" : ["300"],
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
	{"ID" : "300", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_mdl_4_Pipeline_VITIS_LOOP_88_1_fu_94.flow_control_loop_pipe_sequential_init_U", "Parent" : "299"},
	{"ID" : "301", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104", "Parent" : "298", "Child" : ["302", "306", "309", "312", "315", "318", "320", "341", "362", "383", "384", "385", "386", "387", "388", "389", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "66", "EstimateLatencyMax" : "66",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "numberSnapshots", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "341", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "320", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "362", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "341", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "320", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "362", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "341", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "320", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "362", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "341", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "320", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "362", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "341", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "320", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "362", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "341", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "320", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "362", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "341", "SubInstance" : "grp_pow_generic_float_s_fu_215", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "320", "SubInstance" : "grp_pow_generic_float_s_fu_192", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"},
					{"ID" : "362", "SubInstance" : "grp_pow_generic_float_s_fu_236", "Port" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Inst_start_state" : "3", "Inst_end_state" : "15"}]}]},
	{"ID" : "302", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126", "Parent" : "301", "Child" : ["303", "304", "305"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1",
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
			{"Name" : "eigvals_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "sum_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_11_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state5", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state5_blk", "QuitState" : "ap_ST_fsm_state5", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state5_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "303", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126.fadd_32ns_32ns_32_4_full_dsp_1_U541", "Parent" : "302"},
	{"ID" : "304", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126.sparsemux_9_2_32_1_1_U542", "Parent" : "302"},
	{"ID" : "305", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126.flow_control_loop_pipe_sequential_init_U", "Parent" : "302"},
	{"ID" : "306", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1_fu_139", "Parent" : "301", "Child" : ["307", "308"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1",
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
			{"Name" : "eigvals_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "product_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_21_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state5", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state5_blk", "QuitState" : "ap_ST_fsm_state5", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state5_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "307", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1_fu_139.sparsemux_9_2_32_1_1_U549", "Parent" : "306"},
	{"ID" : "308", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1_fu_139.flow_control_loop_pipe_sequential_init_U", "Parent" : "306"},
	{"ID" : "309", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16_fu_152", "Parent" : "301", "Child" : ["310", "311"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "14", "EstimateLatencyMax" : "14",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "sum_2_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_11_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter0", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "310", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16_fu_152.sparsemux_7_2_32_1_1_x_U591", "Parent" : "309"},
	{"ID" : "311", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16_fu_152.flow_control_loop_pipe_sequential_init_U", "Parent" : "309"},
	{"ID" : "312", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17_fu_163", "Parent" : "301", "Child" : ["313", "314"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "17", "EstimateLatencyMax" : "17",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "eigvals_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "product_2_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_21_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state5", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state5_blk", "QuitState" : "ap_ST_fsm_state5", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state5_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "313", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17_fu_163.sparsemux_7_2_32_1_1_x_U598", "Parent" : "312"},
	{"ID" : "314", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17_fu_163.flow_control_loop_pipe_sequential_init_U", "Parent" : "312"},
	{"ID" : "315", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18_fu_174", "Parent" : "301", "Child" : ["316", "317"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "12", "EstimateLatencyMax" : "12",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "sum_4_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_11_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state5", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state5_blk", "QuitState" : "ap_ST_fsm_state5", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state5_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "316", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18_fu_174.fadd_32ns_32ns_32_4_full_dsp_1_U603", "Parent" : "315"},
	{"ID" : "317", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18_fu_174.flow_control_loop_pipe_sequential_init_U", "Parent" : "315"},
	{"ID" : "318", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19_fu_183", "Parent" : "301", "Child" : ["319"],
		"CDFG" : "unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "12", "EstimateLatencyMax" : "12",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "eigvals_3_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "eigvals_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "product_4_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_21_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "5", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state5", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state5_blk", "QuitState" : "ap_ST_fsm_state5", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state5_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "319", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19_fu_183.flow_control_loop_pipe_sequential_init_U", "Parent" : "318"},
	{"ID" : "320", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192", "Parent" : "301", "Child" : ["321", "322", "323", "324", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "11", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "base_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "exp", "Type" : "None", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"}]},
	{"ID" : "321", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "320"},
	{"ID" : "322", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "320"},
	{"ID" : "323", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "320"},
	{"ID" : "324", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "320"},
	{"ID" : "325", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "320"},
	{"ID" : "326", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "320"},
	{"ID" : "327", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "320"},
	{"ID" : "328", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_6ns_41ns_47_1_0_U555", "Parent" : "320"},
	{"ID" : "329", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_6ns_44ns_50_1_0_U556", "Parent" : "320"},
	{"ID" : "330", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_9s_45ns_52_1_0_U557", "Parent" : "320"},
	{"ID" : "331", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_10s_36s_36_1_0_U558", "Parent" : "320"},
	{"ID" : "332", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_23ns_23ns_46_1_0_U559", "Parent" : "320"},
	{"ID" : "333", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_42s_25s_66_1_0_U560", "Parent" : "320"},
	{"ID" : "334", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_25ns_6ns_31_1_0_U561", "Parent" : "320"},
	{"ID" : "335", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_39ns_4ns_43_1_0_U562", "Parent" : "320"},
	{"ID" : "336", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.sparsemux_7_2_1_1_0_U563", "Parent" : "320"},
	{"ID" : "337", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.sparsemux_7_2_1_1_0_U564", "Parent" : "320"},
	{"ID" : "338", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mul_18ns_18ns_36_1_0_U565", "Parent" : "320"},
	{"ID" : "339", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.sparsemux_19_8_32_1_0_U566", "Parent" : "320"},
	{"ID" : "340", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_192.mac_muladd_13s_12ns_16s_25_4_0_U567", "Parent" : "320"},
	{"ID" : "341", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215", "Parent" : "301", "Child" : ["342", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "360", "361"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "11", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "base_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "exp", "Type" : "None", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"}]},
	{"ID" : "342", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "341"},
	{"ID" : "343", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "341"},
	{"ID" : "344", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "341"},
	{"ID" : "345", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "341"},
	{"ID" : "346", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "341"},
	{"ID" : "347", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "341"},
	{"ID" : "348", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "341"},
	{"ID" : "349", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_6ns_41ns_47_1_0_U555", "Parent" : "341"},
	{"ID" : "350", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_6ns_44ns_50_1_0_U556", "Parent" : "341"},
	{"ID" : "351", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_9s_45ns_52_1_0_U557", "Parent" : "341"},
	{"ID" : "352", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_10s_36s_36_1_0_U558", "Parent" : "341"},
	{"ID" : "353", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_23ns_23ns_46_1_0_U559", "Parent" : "341"},
	{"ID" : "354", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_42s_25s_66_1_0_U560", "Parent" : "341"},
	{"ID" : "355", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_25ns_6ns_31_1_0_U561", "Parent" : "341"},
	{"ID" : "356", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_39ns_4ns_43_1_0_U562", "Parent" : "341"},
	{"ID" : "357", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.sparsemux_7_2_1_1_0_U563", "Parent" : "341"},
	{"ID" : "358", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.sparsemux_7_2_1_1_0_U564", "Parent" : "341"},
	{"ID" : "359", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mul_18ns_18ns_36_1_0_U565", "Parent" : "341"},
	{"ID" : "360", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.sparsemux_19_8_32_1_0_U566", "Parent" : "341"},
	{"ID" : "361", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_215.mac_muladd_13s_12ns_16s_25_4_0_U567", "Parent" : "341"},
	{"ID" : "362", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236", "Parent" : "301", "Child" : ["363", "364", "365", "366", "367", "368", "369", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "380", "381", "382"],
		"CDFG" : "pow_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "11", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "base_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "exp", "Type" : "None", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log0_lut_table_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array", "Type" : "Memory", "Direction" : "I"}]},
	{"ID" : "363", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array_U", "Parent" : "362"},
	{"ID" : "364", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log0_lut_table_array_U", "Parent" : "362"},
	{"ID" : "365", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array_U", "Parent" : "362"},
	{"ID" : "366", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array_U", "Parent" : "362"},
	{"ID" : "367", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array_U", "Parent" : "362"},
	{"ID" : "368", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array_U", "Parent" : "362"},
	{"ID" : "369", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array_U", "Parent" : "362"},
	{"ID" : "370", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_6ns_41ns_47_1_0_U555", "Parent" : "362"},
	{"ID" : "371", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_6ns_44ns_50_1_0_U556", "Parent" : "362"},
	{"ID" : "372", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_9s_45ns_52_1_0_U557", "Parent" : "362"},
	{"ID" : "373", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_10s_36s_36_1_0_U558", "Parent" : "362"},
	{"ID" : "374", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_23ns_23ns_46_1_0_U559", "Parent" : "362"},
	{"ID" : "375", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_42s_25s_66_1_0_U560", "Parent" : "362"},
	{"ID" : "376", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_25ns_6ns_31_1_0_U561", "Parent" : "362"},
	{"ID" : "377", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_39ns_4ns_43_1_0_U562", "Parent" : "362"},
	{"ID" : "378", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.sparsemux_7_2_1_1_0_U563", "Parent" : "362"},
	{"ID" : "379", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.sparsemux_7_2_1_1_0_U564", "Parent" : "362"},
	{"ID" : "380", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mul_18ns_18ns_36_1_0_U565", "Parent" : "362"},
	{"ID" : "381", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.sparsemux_19_8_32_1_0_U566", "Parent" : "362"},
	{"ID" : "382", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.grp_pow_generic_float_s_fu_236.mac_muladd_13s_12ns_16s_25_4_0_U567", "Parent" : "362"},
	{"ID" : "383", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fadd_32ns_32ns_32_4_full_dsp_1_U611", "Parent" : "301"},
	{"ID" : "384", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fmul_32ns_32ns_32_3_max_dsp_1_U612", "Parent" : "301"},
	{"ID" : "385", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fmul_32ns_32ns_32_3_max_dsp_1_U613", "Parent" : "301"},
	{"ID" : "386", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fmul_32ns_32ns_32_3_max_dsp_1_U614", "Parent" : "301"},
	{"ID" : "387", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fdiv_32ns_32ns_32_9_no_dsp_1_U615", "Parent" : "301"},
	{"ID" : "388", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fdiv_32ns_32ns_32_9_no_dsp_1_U616", "Parent" : "301"},
	{"ID" : "389", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fdiv_32ns_32ns_32_9_no_dsp_1_U617", "Parent" : "301"},
	{"ID" : "390", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.sitofp_32ns_32_4_no_dsp_1_U618", "Parent" : "301"},
	{"ID" : "391", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.sitofp_32ns_32_4_no_dsp_1_U619", "Parent" : "301"},
	{"ID" : "392", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.sitofp_32ns_32_4_no_dsp_1_U620", "Parent" : "301"},
	{"ID" : "393", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fptrunc_64ns_32_2_no_dsp_1_U621", "Parent" : "301"},
	{"ID" : "394", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fptrunc_64ns_32_2_no_dsp_1_U622", "Parent" : "301"},
	{"ID" : "395", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fptrunc_64ns_32_2_no_dsp_1_U623", "Parent" : "301"},
	{"ID" : "396", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fptrunc_64ns_32_2_no_dsp_1_U624", "Parent" : "301"},
	{"ID" : "397", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fpext_32ns_64_2_no_dsp_1_U625", "Parent" : "301"},
	{"ID" : "398", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fpext_32ns_64_2_no_dsp_1_U626", "Parent" : "301"},
	{"ID" : "399", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fpext_32ns_64_2_no_dsp_1_U627", "Parent" : "301"},
	{"ID" : "400", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.fpext_32ns_64_2_no_dsp_1_U628", "Parent" : "301"},
	{"ID" : "401", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.flog_32ns_32ns_32_9_full_dsp_1_U629", "Parent" : "301"},
	{"ID" : "402", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.flog_32ns_32ns_32_9_full_dsp_1_U630", "Parent" : "301"},
	{"ID" : "403", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.flog_32ns_32ns_32_9_full_dsp_1_U631", "Parent" : "301"},
	{"ID" : "404", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.dadd_64ns_64ns_64_5_full_dsp_1_U632", "Parent" : "301"},
	{"ID" : "405", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.dadd_64ns_64ns_64_5_full_dsp_1_U633", "Parent" : "301"},
	{"ID" : "406", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.dadd_64ns_64ns_64_5_full_dsp_1_U634", "Parent" : "301"},
	{"ID" : "407", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.dadd_64ns_64ns_64_5_full_dsp_1_U635", "Parent" : "301"},
	{"ID" : "408", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.dmul_64ns_64ns_64_5_max_dsp_1_U636", "Parent" : "301"},
	{"ID" : "409", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.dmul_64ns_64ns_64_5_max_dsp_1_U637", "Parent" : "301"},
	{"ID" : "410", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.dmul_64ns_64ns_64_5_max_dsp_1_U638", "Parent" : "301"},
	{"ID" : "411", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104.dmul_64ns_64ns_64_5_max_dsp_1_U639", "Parent" : "301"},
	{"ID" : "412", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.fcmp_32ns_32ns_1_2_no_dsp_1_U650", "Parent" : "298"},
	{"ID" : "413", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.mdl_4_U0.sparsemux_7_2_32_1_1_x_U651", "Parent" : "298"},
	{"ID" : "414", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0", "Parent" : "17", "Child" : ["415", "416", "417", "418", "419", "420", "421", "423", "425"],
		"CDFG" : "partition_least_squares_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "46", "EstimateLatencyMax" : "46",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["298"], "DependentChan" : "805", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["79"], "DependentChan" : "803", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "421", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60", "Port" : "matrixCovarianceEigvecsStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["427"], "DependentChan" : "806", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "425", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Port" : "matrixTempLeastSquaresAStrm", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["430","559"], "DependentChan" : "807", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "425", "SubInstance" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Port" : "matrixLeastSquaresBStrm", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}]},
	{"ID" : "415", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.matrixEigvecs_re_U", "Parent" : "414"},
	{"ID" : "416", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.matrixEigvecs_im_U", "Parent" : "414"},
	{"ID" : "417", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.matrixA_re_U", "Parent" : "414"},
	{"ID" : "418", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.matrixA_im_U", "Parent" : "414"},
	{"ID" : "419", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.matrixB_re_U", "Parent" : "414"},
	{"ID" : "420", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.matrixB_im_U", "Parent" : "414"},
	{"ID" : "421", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60", "Parent" : "414", "Child" : ["422"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixEigvecs_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixEigvecs_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixCovarianceEigvecsStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixCovarianceEigvecsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_34_1_VITIS_LOOP_35_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "422", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60.flow_control_loop_pipe_sequential_init_U", "Parent" : "421"},
	{"ID" : "423", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68", "Parent" : "414", "Child" : ["424"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixEigvecs_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixEigvecs_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixA_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixA_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixB_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixB_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_41_3_VITIS_LOOP_42_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "424", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68.flow_control_loop_pipe_sequential_init_U", "Parent" : "423"},
	{"ID" : "425", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79", "Parent" : "414", "Child" : ["426"],
		"CDFG" : "partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixA_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixA_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixB_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixB_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTempLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresBStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_61_5_VITIS_LOOP_62_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "426", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.partition_least_squares_4_U0.grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79.flow_control_loop_pipe_sequential_init_U", "Parent" : "425"},
	{"ID" : "427", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.diagonal_loading_3_U0", "Parent" : "17", "Child" : ["428", "429"],
		"CDFG" : "diagonal_loading_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "15", "EstimateLatencyMax" : "15",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "414",
		"StartFifo" : "start_for_diagonal_loading_3_U0_U",
		"Port" : [
			{"Name" : "matrixTempLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["414"], "DependentChan" : "806", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixTempLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["430","431","432"], "DependentChan" : "808", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_10_1_VITIS_LOOP_11_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "428", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.diagonal_loading_3_U0.fadd_32ns_32ns_32_4_full_dsp_1_U676", "Parent" : "427"},
	{"ID" : "429", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.diagonal_loading_3_U0.flow_control_loop_pipe_U", "Parent" : "427"},
	{"ID" : "430", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0", "Parent" : "17", "Child" : ["431", "559", "604", "605"],
		"CDFG" : "least_squares_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "254", "EstimateLatencyMax" : "370",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "414",
		"StartFifo" : "start_for_least_squares_3_U0_U",
		"InputProcess" : [
			{"ID" : "431", "Name" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0"}],
		"OutputProcess" : [
			{"ID" : "559", "Name" : "matrixMultiply_4_U0"}],
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["427"], "DependentChan" : "808", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "431", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "matrixLeastSquaresAStrm"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["414"], "DependentChan" : "807", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "559", "SubInstance" : "matrixMultiply_4_U0", "Port" : "matrixLeastSquaresBStrm"}]},
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["606"], "DependentChan" : "809", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "559", "SubInstance" : "matrixMultiply_4_U0", "Port" : "matrixPsiStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "431", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "431", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "431", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "431", "SubInstance" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "431", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0", "Parent" : "430", "Child" : ["432", "500", "529", "554", "555", "556", "557", "558"],
		"CDFG" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "254", "EstimateLatencyMax" : "370",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "432", "Name" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0"}],
		"OutputProcess" : [
			{"ID" : "529", "Name" : "matrixMultiply_2_U0"}],
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["427"], "DependentChan" : "808", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "432", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "matrixLeastSquaresAStrm"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["559"], "DependentChan" : "604", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "529", "SubInstance" : "matrixMultiply_2_U0", "Port" : "matrixInverseAStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "432", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "CONFIG_BATCH_CNTS"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "432", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "432", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "432", "SubInstance" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2"}]}]},
	{"ID" : "432", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0", "Parent" : "431", "Child" : ["433"],
		"CDFG" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "254", "EstimateLatencyMax" : "370",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["427"], "DependentChan" : "808", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "433", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixLeastSquaresAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["529"], "DependentChan" : "554", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "433", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["500"], "DependentChan" : "555", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "433", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "433", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "433", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "433", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "433", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "433", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26", "Parent" : "432", "Child" : ["434", "435", "436", "437", "438", "439", "441", "474", "483", "485", "486", "487", "488", "489", "490", "491", "492", "493", "494", "495", "496", "497", "498", "499"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "253", "EstimateLatencyMax" : "369",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixLeastSquaresAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "439", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236", "Port" : "matrixLeastSquaresAStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "483", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "483", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "441", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "441", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "441", "SubInstance" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "434", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_U", "Parent" : "433"},
	{"ID" : "435", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "433"},
	{"ID" : "436", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "433"},
	{"ID" : "437", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "433"},
	{"ID" : "438", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "433"},
	{"ID" : "439", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236", "Parent" : "433", "Child" : ["440"],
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
	{"ID" : "440", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236.flow_control_loop_pipe_sequential_init_U", "Parent" : "439"},
	{"ID" : "441", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249", "Parent" : "433", "Child" : ["442", "443", "444", "445", "446", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465", "466", "467", "468", "469", "470", "471", "472", "473"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "47", "EstimateLatencyMax" : "47",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "sext_ln785", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONFIG_BATCH_CNTS_load", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "calc_rotations", "PipelineType" : "NotSupport"}]},
	{"ID" : "442", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_U", "Parent" : "441"},
	{"ID" : "443", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_U", "Parent" : "441"},
	{"ID" : "444", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_U", "Parent" : "441"},
	{"ID" : "445", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U694", "Parent" : "441"},
	{"ID" : "446", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U695", "Parent" : "441"},
	{"ID" : "447", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U696", "Parent" : "441"},
	{"ID" : "448", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U697", "Parent" : "441"},
	{"ID" : "449", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U698", "Parent" : "441"},
	{"ID" : "450", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U699", "Parent" : "441"},
	{"ID" : "451", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U700", "Parent" : "441"},
	{"ID" : "452", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U701", "Parent" : "441"},
	{"ID" : "453", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U702", "Parent" : "441"},
	{"ID" : "454", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U703", "Parent" : "441"},
	{"ID" : "455", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U704", "Parent" : "441"},
	{"ID" : "456", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U705", "Parent" : "441"},
	{"ID" : "457", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U706", "Parent" : "441"},
	{"ID" : "458", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U707", "Parent" : "441"},
	{"ID" : "459", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U708", "Parent" : "441"},
	{"ID" : "460", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U709", "Parent" : "441"},
	{"ID" : "461", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U710", "Parent" : "441"},
	{"ID" : "462", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.fsqrt_32ns_32ns_32_8_no_dsp_1_U711", "Parent" : "441"},
	{"ID" : "463", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.sparsemux_7_2_32_1_1_U712", "Parent" : "441"},
	{"ID" : "464", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.flow_control_loop_pipe_sequential_init_U", "Parent" : "441"},
	{"ID" : "465", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.frp_pipeline_valid_U", "Parent" : "441"},
	{"ID" : "466", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_0_U", "Parent" : "441"},
	{"ID" : "467", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_1_U", "Parent" : "441"},
	{"ID" : "468", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_2_U", "Parent" : "441"},
	{"ID" : "469", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_3_U", "Parent" : "441"},
	{"ID" : "470", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_rotations_4_U", "Parent" : "441"},
	{"ID" : "471", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_1_U", "Parent" : "441"},
	{"ID" : "472", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_2_U", "Parent" : "441"},
	{"ID" : "473", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249.pf_to_rot_U", "Parent" : "441"},
	{"ID" : "474", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273", "Parent" : "433", "Child" : ["475", "476", "477", "478", "479", "480", "481", "482"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q",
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
			{"Name" : "mul_ln842", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "mul_ln842_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "G_delay_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "rot_col", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_r", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "475", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U733", "Parent" : "474"},
	{"ID" : "476", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U734", "Parent" : "474"},
	{"ID" : "477", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U735", "Parent" : "474"},
	{"ID" : "478", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U740", "Parent" : "474"},
	{"ID" : "479", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U741", "Parent" : "474"},
	{"ID" : "480", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U742", "Parent" : "474"},
	{"ID" : "481", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U743", "Parent" : "474"},
	{"ID" : "482", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "474"},
	{"ID" : "483", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295", "Parent" : "433", "Child" : ["484"],
		"CDFG" : "qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop",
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
			{"Name" : "mul_ln856", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "col_assign_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "484", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295.flow_control_loop_pipe_sequential_init_U", "Parent" : "483"},
	{"ID" : "485", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U768", "Parent" : "433"},
	{"ID" : "486", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U769", "Parent" : "433"},
	{"ID" : "487", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U770", "Parent" : "433"},
	{"ID" : "488", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U771", "Parent" : "433"},
	{"ID" : "489", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U772", "Parent" : "433"},
	{"ID" : "490", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U773", "Parent" : "433"},
	{"ID" : "491", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U774", "Parent" : "433"},
	{"ID" : "492", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "433"},
	{"ID" : "493", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "433"},
	{"ID" : "494", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "433"},
	{"ID" : "495", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "433"},
	{"ID" : "496", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "433"},
	{"ID" : "497", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "433"},
	{"ID" : "498", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "433"},
	{"ID" : "499", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0.grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "433"},
	{"ID" : "500", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0", "Parent" : "431", "Child" : ["501", "502", "503", "504", "505", "507", "527"],
		"CDFG" : "backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "71", "EstimateLatencyMax" : "233",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "432",
		"StartFifo" : "start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["432"], "DependentChan" : "555", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "505", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["529"], "DependentChan" : "556", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "527", "SubInstance" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Port" : "matrixInverseRStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "501", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.A_re_U", "Parent" : "500"},
	{"ID" : "502", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.A_im_U", "Parent" : "500"},
	{"ID" : "503", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.B_re_U", "Parent" : "500"},
	{"ID" : "504", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.B_im_U", "Parent" : "500"},
	{"ID" : "505", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40", "Parent" : "500", "Child" : ["506"],
		"CDFG" : "backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_381_1_VITIS_LOOP_382_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "506", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40.flow_control_loop_pipe_sequential_init_U", "Parent" : "505"},
	{"ID" : "507", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50", "Parent" : "500", "Child" : ["508", "509", "510", "513"],
		"CDFG" : "backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "44", "EstimateLatencyMax" : "206",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "510", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110", "Port" : "A_re", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "513", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Port" : "B_re", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "513", "SubInstance" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Port" : "B_im", "Inst_start_state" : "6", "Inst_end_state" : "7"}]}],
		"Loop" : [
			{"Name" : "a_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state3"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "a_col_b_row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state5"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "508", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_re_U", "Parent" : "507"},
	{"ID" : "509", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.diag_im_U", "Parent" : "507"},
	{"ID" : "510", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110", "Parent" : "507", "Child" : ["511", "512"],
		"CDFG" : "backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "15", "EstimateLatencyMax" : "15",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "diag_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "diag_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "diag_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter11", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter11", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "511", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110.fdiv_32ns_32ns_32_9_no_dsp_1_U794", "Parent" : "510"},
	{"ID" : "512", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110.flow_control_loop_pipe_sequential_init_U", "Parent" : "510"},
	{"ID" : "513", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120", "Parent" : "507", "Child" : ["514", "515", "516", "517", "518", "519", "520", "521", "522", "523", "524", "525", "526"],
		"CDFG" : "backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "17", "EstimateLatencyMax" : "17",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_1_cast_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_0_cast_i", "Type" : "None", "Direction" : "I"},
			{"Name" : "diag_recip_low_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "diag_recip_low_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "i_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp27", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln295", "Type" : "None", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "zext_ln299", "Type" : "None", "Direction" : "I"},
			{"Name" : "subst_prod_m1_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "subst_prod_m1_im", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter13", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter13", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "514", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.column_multiplier_im_U", "Parent" : "513"},
	{"ID" : "515", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.column_multiplier_re_U", "Parent" : "513"},
	{"ID" : "516", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.row_sum_im_U", "Parent" : "513"},
	{"ID" : "517", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.row_sum_re_U", "Parent" : "513"},
	{"ID" : "518", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fsub_32ns_32ns_32_4_full_dsp_1_U798", "Parent" : "513"},
	{"ID" : "519", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_4_full_dsp_1_U799", "Parent" : "513"},
	{"ID" : "520", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_4_full_dsp_1_U800", "Parent" : "513"},
	{"ID" : "521", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fadd_32ns_32ns_32_4_full_dsp_1_U801", "Parent" : "513"},
	{"ID" : "522", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_3_max_dsp_1_U802", "Parent" : "513"},
	{"ID" : "523", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_3_max_dsp_1_U803", "Parent" : "513"},
	{"ID" : "524", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_3_max_dsp_1_U804", "Parent" : "513"},
	{"ID" : "525", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.fmul_32ns_32ns_32_3_max_dsp_1_U805", "Parent" : "513"},
	{"ID" : "526", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50.grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "513"},
	{"ID" : "527", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58", "Parent" : "500", "Child" : ["528"],
		"CDFG" : "backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixInverseRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_390_3_VITIS_LOOP_391_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "528", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0.grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58.flow_control_loop_pipe_sequential_init_U", "Parent" : "527"},
	{"ID" : "529", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0", "Parent" : "431", "Child" : ["530", "531", "532", "533", "534", "535", "536", "538", "540", "552"],
		"CDFG" : "matrixMultiply_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "81", "EstimateLatencyMax" : "81",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "432",
		"StartFifo" : "start_for_matrixMultiply_2_U0_U",
		"Port" : [
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["500"], "DependentChan" : "556", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "536", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Port" : "matrixInverseRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["432"], "DependentChan" : "554", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "538", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["559"], "DependentChan" : "604", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "552", "SubInstance" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Port" : "matrixInverseAStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "530", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.A_re_U", "Parent" : "529"},
	{"ID" : "531", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.A_im_U", "Parent" : "529"},
	{"ID" : "532", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.B_re_U", "Parent" : "529"},
	{"ID" : "533", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.B_im_U", "Parent" : "529"},
	{"ID" : "534", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.C_re_U", "Parent" : "529"},
	{"ID" : "535", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.C_im_U", "Parent" : "529"},
	{"ID" : "536", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52", "Parent" : "529", "Child" : ["537"],
		"CDFG" : "matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixInverseRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixInverseRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "537", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52.flow_control_loop_pipe_sequential_init_U", "Parent" : "536"},
	{"ID" : "538", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62", "Parent" : "529", "Child" : ["539"],
		"CDFG" : "matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "539", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "538"},
	{"ID" : "540", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70", "Parent" : "529", "Child" : ["541", "542", "543", "544", "545", "546", "547", "548", "549", "550", "551"],
		"CDFG" : "matrixMultiplyAlt2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "40", "EstimateLatencyMax" : "40",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_col_loop_a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter12", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter12", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "541", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_re_U", "Parent" : "540"},
	{"ID" : "542", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.sum_mult_im_U", "Parent" : "540"},
	{"ID" : "543", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fsub_32ns_32ns_32_4_full_dsp_1_U838", "Parent" : "540"},
	{"ID" : "544", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_4_full_dsp_1_U839", "Parent" : "540"},
	{"ID" : "545", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_4_full_dsp_1_U840", "Parent" : "540"},
	{"ID" : "546", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fadd_32ns_32ns_32_4_full_dsp_1_U841", "Parent" : "540"},
	{"ID" : "547", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_3_max_dsp_1_U842", "Parent" : "540"},
	{"ID" : "548", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_3_max_dsp_1_U843", "Parent" : "540"},
	{"ID" : "549", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_3_max_dsp_1_U844", "Parent" : "540"},
	{"ID" : "550", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.fmul_32ns_32ns_32_3_max_dsp_1_U845", "Parent" : "540"},
	{"ID" : "551", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiplyAlt2_fu_70.flow_control_loop_pipe_sequential_init_U", "Parent" : "540"},
	{"ID" : "552", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80", "Parent" : "529", "Child" : ["553"],
		"CDFG" : "matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixInverseAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "553", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixMultiply_2_U0.grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80.flow_control_loop_pipe_sequential_init_U", "Parent" : "552"},
	{"ID" : "554", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixQStrm_U", "Parent" : "431"},
	{"ID" : "555", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixRStrm_U", "Parent" : "431"},
	{"ID" : "556", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.matrixInverseRStrm_U", "Parent" : "431"},
	{"ID" : "557", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0_U", "Parent" : "431"},
	{"ID" : "558", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0.start_for_matrixMultiply_2_U0_U", "Parent" : "431"},
	{"ID" : "559", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0", "Parent" : "430", "Child" : ["560", "561", "562", "563", "564", "565", "566", "567", "568", "569", "570", "571", "572", "573", "574", "576", "578", "602"],
		"CDFG" : "matrixMultiply_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "67", "EstimateLatencyMax" : "67",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "431",
		"StartFifo" : "start_for_matrixMultiply_4_U0_U",
		"Port" : [
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["431","529"], "DependentChan" : "604", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "574", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Port" : "matrixInverseAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["414"], "DependentChan" : "807", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "576", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Port" : "matrixLeastSquaresBStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["606"], "DependentChan" : "809", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "602", "SubInstance" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Port" : "matrixPsiStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "560", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.A_re_U", "Parent" : "559"},
	{"ID" : "561", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.A_re_1_U", "Parent" : "559"},
	{"ID" : "562", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.A_re_2_U", "Parent" : "559"},
	{"ID" : "563", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.A_im_U", "Parent" : "559"},
	{"ID" : "564", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.A_im_1_U", "Parent" : "559"},
	{"ID" : "565", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.A_im_2_U", "Parent" : "559"},
	{"ID" : "566", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.B_re_U", "Parent" : "559"},
	{"ID" : "567", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.B_re_1_U", "Parent" : "559"},
	{"ID" : "568", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.B_re_2_U", "Parent" : "559"},
	{"ID" : "569", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.B_im_U", "Parent" : "559"},
	{"ID" : "570", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.B_im_1_U", "Parent" : "559"},
	{"ID" : "571", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.B_im_2_U", "Parent" : "559"},
	{"ID" : "572", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.C_re_U", "Parent" : "559"},
	{"ID" : "573", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.C_im_U", "Parent" : "559"},
	{"ID" : "574", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Parent" : "559", "Child" : ["575"],
		"CDFG" : "matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixInverseAStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixInverseAStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "575", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.flow_control_loop_pipe_sequential_init_U", "Parent" : "574"},
	{"ID" : "576", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Parent" : "559", "Child" : ["577"],
		"CDFG" : "matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixLeastSquaresBStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixLeastSquaresBStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "577", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.flow_control_loop_pipe_sequential_init_U", "Parent" : "576"},
	{"ID" : "578", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114", "Parent" : "559", "Child" : ["579", "580", "581", "582", "583", "584", "585", "586", "587", "588", "589", "590", "591", "592", "593", "594", "595", "596", "597", "598", "599", "600", "601"],
		"CDFG" : "matrixMultiplyAddTree_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "26", "EstimateLatencyMax" : "26",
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
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter16", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter16", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "579", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U881", "Parent" : "578"},
	{"ID" : "580", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U882", "Parent" : "578"},
	{"ID" : "581", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U883", "Parent" : "578"},
	{"ID" : "582", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U884", "Parent" : "578"},
	{"ID" : "583", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U885", "Parent" : "578"},
	{"ID" : "584", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U886", "Parent" : "578"},
	{"ID" : "585", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U887", "Parent" : "578"},
	{"ID" : "586", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U888", "Parent" : "578"},
	{"ID" : "587", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U889", "Parent" : "578"},
	{"ID" : "588", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U890", "Parent" : "578"},
	{"ID" : "589", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U891", "Parent" : "578"},
	{"ID" : "590", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U892", "Parent" : "578"},
	{"ID" : "591", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U893", "Parent" : "578"},
	{"ID" : "592", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U894", "Parent" : "578"},
	{"ID" : "593", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U895", "Parent" : "578"},
	{"ID" : "594", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U896", "Parent" : "578"},
	{"ID" : "595", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U897", "Parent" : "578"},
	{"ID" : "596", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U898", "Parent" : "578"},
	{"ID" : "597", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U899", "Parent" : "578"},
	{"ID" : "598", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U900", "Parent" : "578"},
	{"ID" : "599", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U901", "Parent" : "578"},
	{"ID" : "600", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U902", "Parent" : "578"},
	{"ID" : "601", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiplyAddTree_2_fu_114.flow_control_loop_pipe_sequential_init_U", "Parent" : "578"},
	{"ID" : "602", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Parent" : "559", "Child" : ["603"],
		"CDFG" : "matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixPsiStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "603", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixMultiply_4_U0.grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "602"},
	{"ID" : "604", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.matrixInverseAStrm_U", "Parent" : "430"},
	{"ID" : "605", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.least_squares_3_U0.start_for_matrixMultiply_4_U0_U", "Parent" : "430"},
	{"ID" : "606", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0", "Parent" : "17", "Child" : ["607", "609", "740", "742", "744", "745"],
		"CDFG" : "qr_iteration_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "18",
		"StartFifo" : "start_for_qr_iteration_3_U0_U",
		"Port" : [
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["430","559"], "DependentChan" : "809", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "607", "SubInstance" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80", "Port" : "matrixPsiStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["746"], "DependentChan" : "810", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "740", "SubInstance" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101", "Port" : "matrixTempPhiStrm", "Inst_start_state" : "5", "Inst_end_state" : "9"}]},
			{"Name" : "args_val_iters", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["18"], "DependentChan" : "799", "DependentChanDepth" : "8", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_val_iters_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "609", "SubInstance" : "grp_qr_single_iteration_3_s_fu_87", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "609", "SubInstance" : "grp_qr_single_iteration_3_s_fu_87", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "609", "SubInstance" : "grp_qr_single_iteration_3_s_fu_87", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "609", "SubInstance" : "grp_qr_single_iteration_3_s_fu_87", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "iteration_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "9", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state9"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "607", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80", "Parent" : "606", "Child" : ["608"],
		"CDFG" : "qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixPsiStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixPsiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_77_1_VITIS_LOOP_78_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "608", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80.flow_control_loop_pipe_sequential_init_U", "Parent" : "607"},
	{"ID" : "609", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87", "Parent" : "606", "Child" : ["610", "692", "737", "738", "739"],
		"CDFG" : "qr_single_iteration_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "254", "EstimateLatencyMax" : "346",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "610", "Name" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0"}],
		"OutputProcess" : [
			{"ID" : "692", "Name" : "matrixMultiply_3_U0"}],
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "610", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "matrixTinStrm"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "692", "SubInstance" : "matrixMultiply_3_U0", "Port" : "matrixToutStrm"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "610", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "CONFIG_BATCH_CNTS_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "610", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "610", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "610", "SubInstance" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2"}]}]},
	{"ID" : "610", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0", "Parent" : "609", "Child" : ["611"],
		"CDFG" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "254", "EstimateLatencyMax" : "346",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "611", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixTinStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["692"], "DependentChan" : "737", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "611", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixQStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["692"], "DependentChan" : "738", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "611", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "611", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "CONFIG_BATCH_CNTS_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "611", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "611", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "611", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "611", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26", "Parent" : "610", "Child" : ["612", "613", "614", "615", "616", "617", "619", "652", "675", "677", "678", "679", "680", "681", "682", "683", "684", "685", "686", "687", "688", "689", "690", "691"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "253", "EstimateLatencyMax" : "345",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "617", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Port" : "matrixTinStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "675", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixQStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "675", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Port" : "matrixRStrm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "CONFIG_BATCH_CNTS_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "619", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "619", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "619", "SubInstance" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Port" : "void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "row_copy", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "rotate", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state8", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state8"], "PreState" : ["ap_ST_fsm_state7"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "px", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_assign_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "11", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "612", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.CONFIG_BATCH_CNTS_2_U", "Parent" : "611"},
	{"ID" : "613", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_re_U", "Parent" : "611"},
	{"ID" : "614", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.q_i_im_U", "Parent" : "611"},
	{"ID" : "615", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_re_U", "Parent" : "611"},
	{"ID" : "616", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.r_i_im_U", "Parent" : "611"},
	{"ID" : "617", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236", "Parent" : "611", "Child" : ["618"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1",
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
			{"Name" : "empty_51", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixTinStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "r", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "col_copy_q_i", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "618", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236.flow_control_loop_pipe_sequential_init_U", "Parent" : "617"},
	{"ID" : "619", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249", "Parent" : "611", "Child" : ["620", "621", "622", "623", "624", "625", "626", "627", "628", "629", "630", "631", "632", "633", "634", "635", "636", "637", "638", "639", "640", "641", "642", "643", "644", "645", "646", "647", "648", "649", "650", "651"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "47", "EstimateLatencyMax" : "47",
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
	{"ID" : "620", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2_U", "Parent" : "619"},
	{"ID" : "621", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2_U", "Parent" : "619"},
	{"ID" : "622", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2_U", "Parent" : "619"},
	{"ID" : "623", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U946", "Parent" : "619"},
	{"ID" : "624", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U947", "Parent" : "619"},
	{"ID" : "625", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U948", "Parent" : "619"},
	{"ID" : "626", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U949", "Parent" : "619"},
	{"ID" : "627", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U950", "Parent" : "619"},
	{"ID" : "628", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U951", "Parent" : "619"},
	{"ID" : "629", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fdiv_32ns_32ns_32_9_no_dsp_1_U952", "Parent" : "619"},
	{"ID" : "630", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U953", "Parent" : "619"},
	{"ID" : "631", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U954", "Parent" : "619"},
	{"ID" : "632", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U955", "Parent" : "619"},
	{"ID" : "633", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U956", "Parent" : "619"},
	{"ID" : "634", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U957", "Parent" : "619"},
	{"ID" : "635", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U958", "Parent" : "619"},
	{"ID" : "636", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U959", "Parent" : "619"},
	{"ID" : "637", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U960", "Parent" : "619"},
	{"ID" : "638", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U961", "Parent" : "619"},
	{"ID" : "639", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fcmp_32ns_32ns_1_2_no_dsp_1_U962", "Parent" : "619"},
	{"ID" : "640", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.fsqrt_32ns_32ns_32_8_no_dsp_1_U963", "Parent" : "619"},
	{"ID" : "641", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.sparsemux_7_2_32_1_1_U964", "Parent" : "619"},
	{"ID" : "642", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.flow_control_loop_pipe_sequential_init_U", "Parent" : "619"},
	{"ID" : "643", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.frp_pipeline_valid_U", "Parent" : "619"},
	{"ID" : "644", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_0_U", "Parent" : "619"},
	{"ID" : "645", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_1_U", "Parent" : "619"},
	{"ID" : "646", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_2_U", "Parent" : "619"},
	{"ID" : "647", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_3_U", "Parent" : "619"},
	{"ID" : "648", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_rotations_4_U", "Parent" : "619"},
	{"ID" : "649", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_1_U", "Parent" : "619"},
	{"ID" : "650", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_2_U", "Parent" : "619"},
	{"ID" : "651", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249.pf_to_rot_U", "Parent" : "619"},
	{"ID" : "652", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273", "Parent" : "611", "Child" : ["653", "654", "655", "656", "657", "658", "659", "660", "661", "662", "663", "664", "665", "666", "667", "668", "669", "670", "671", "672", "673", "674"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "21", "EstimateLatencyMax" : "21",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mul_ln842", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "mul_ln842_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "G_delay_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_16", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_16", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_17", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_17", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_re_18", "Type" : "None", "Direction" : "I"},
			{"Name" : "G_delay_im_18", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "rot_col", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "cmp60", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "update_r", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter7", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter7", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "653", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U982", "Parent" : "652"},
	{"ID" : "654", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.faddfsub_32ns_32ns_32_4_full_dsp_1_U983", "Parent" : "652"},
	{"ID" : "655", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U984", "Parent" : "652"},
	{"ID" : "656", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fsub_32ns_32ns_32_4_full_dsp_1_U985", "Parent" : "652"},
	{"ID" : "657", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U986", "Parent" : "652"},
	{"ID" : "658", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U987", "Parent" : "652"},
	{"ID" : "659", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U988", "Parent" : "652"},
	{"ID" : "660", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U989", "Parent" : "652"},
	{"ID" : "661", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fadd_32ns_32ns_32_4_full_dsp_1_U990", "Parent" : "652"},
	{"ID" : "662", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U995", "Parent" : "652"},
	{"ID" : "663", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U996", "Parent" : "652"},
	{"ID" : "664", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U997", "Parent" : "652"},
	{"ID" : "665", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U998", "Parent" : "652"},
	{"ID" : "666", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U999", "Parent" : "652"},
	{"ID" : "667", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1000", "Parent" : "652"},
	{"ID" : "668", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1001", "Parent" : "652"},
	{"ID" : "669", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1002", "Parent" : "652"},
	{"ID" : "670", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1003", "Parent" : "652"},
	{"ID" : "671", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1004", "Parent" : "652"},
	{"ID" : "672", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1005", "Parent" : "652"},
	{"ID" : "673", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.fmul_32ns_32ns_32_3_max_dsp_1_U1006", "Parent" : "652"},
	{"ID" : "674", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "652"},
	{"ID" : "675", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295", "Parent" : "611", "Child" : ["676"],
		"CDFG" : "qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2",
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
			{"Name" : "zext_ln849", "Type" : "None", "Direction" : "I"},
			{"Name" : "q_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "q_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "mul_ln862", "Type" : "None", "Direction" : "I"},
			{"Name" : "r_i_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "r_i_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "col_assign_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "676", "Level" : "7", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295.flow_control_loop_pipe_sequential_init_U", "Parent" : "675"},
	{"ID" : "677", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1032", "Parent" : "611"},
	{"ID" : "678", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1033", "Parent" : "611"},
	{"ID" : "679", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.faddfsub_32ns_32ns_32_4_full_dsp_1_U1034", "Parent" : "611"},
	{"ID" : "680", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1035", "Parent" : "611"},
	{"ID" : "681", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1036", "Parent" : "611"},
	{"ID" : "682", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1037", "Parent" : "611"},
	{"ID" : "683", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.fmul_32ns_32ns_32_3_max_dsp_1_U1038", "Parent" : "611"},
	{"ID" : "684", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_fifo_U", "Parent" : "611"},
	{"ID" : "685", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_1_fifo_U", "Parent" : "611"},
	{"ID" : "686", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.to_rot_2_fifo_U", "Parent" : "611"},
	{"ID" : "687", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_0_fifo_U", "Parent" : "611"},
	{"ID" : "688", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_1_fifo_U", "Parent" : "611"},
	{"ID" : "689", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_2_fifo_U", "Parent" : "611"},
	{"ID" : "690", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_3_fifo_U", "Parent" : "611"},
	{"ID" : "691", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0.grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26.rotations_4_fifo_U", "Parent" : "611"},
	{"ID" : "692", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0", "Parent" : "609", "Child" : ["693", "694", "695", "696", "697", "698", "699", "700", "701", "702", "703", "704", "705", "706", "707", "709", "711", "735"],
		"CDFG" : "matrixMultiply_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "67", "EstimateLatencyMax" : "67",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "610",
		"StartFifo" : "start_for_matrixMultiply_3_U0_U",
		"Port" : [
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["610"], "DependentChan" : "738", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "707", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Port" : "matrixRStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["610"], "DependentChan" : "737", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "709", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Port" : "matrixQStrm", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "735", "SubInstance" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Port" : "matrixToutStrm", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "693", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_re_U", "Parent" : "692"},
	{"ID" : "694", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_re_1_U", "Parent" : "692"},
	{"ID" : "695", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_re_2_U", "Parent" : "692"},
	{"ID" : "696", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_im_U", "Parent" : "692"},
	{"ID" : "697", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_im_1_U", "Parent" : "692"},
	{"ID" : "698", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.A_im_2_U", "Parent" : "692"},
	{"ID" : "699", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_re_U", "Parent" : "692"},
	{"ID" : "700", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_re_1_U", "Parent" : "692"},
	{"ID" : "701", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_re_2_U", "Parent" : "692"},
	{"ID" : "702", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_im_U", "Parent" : "692"},
	{"ID" : "703", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_im_1_U", "Parent" : "692"},
	{"ID" : "704", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.B_im_2_U", "Parent" : "692"},
	{"ID" : "705", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.C_re_U", "Parent" : "692"},
	{"ID" : "706", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.C_im_U", "Parent" : "692"},
	{"ID" : "707", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84", "Parent" : "692", "Child" : ["708"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixRStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixRStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "708", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84.flow_control_loop_pipe_sequential_init_U", "Parent" : "707"},
	{"ID" : "709", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102", "Parent" : "692", "Child" : ["710"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_im", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "B_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "matrixQStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixQStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "710", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102.flow_control_loop_pipe_sequential_init_U", "Parent" : "709"},
	{"ID" : "711", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114", "Parent" : "692", "Child" : ["712", "713", "714", "715", "716", "717", "718", "719", "720", "721", "722", "723", "724", "725", "726", "727", "728", "729", "730", "731", "732", "733", "734"],
		"CDFG" : "matrixMultiplyAddTree_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "26", "EstimateLatencyMax" : "26",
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
			{"Name" : "A_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "A_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_re_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "B_im_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "a_row_loop_b_col_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter16", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter16", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "712", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1068", "Parent" : "711"},
	{"ID" : "713", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1069", "Parent" : "711"},
	{"ID" : "714", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1070", "Parent" : "711"},
	{"ID" : "715", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1071", "Parent" : "711"},
	{"ID" : "716", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fsub_32ns_32ns_32_4_full_dsp_1_U1072", "Parent" : "711"},
	{"ID" : "717", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1073", "Parent" : "711"},
	{"ID" : "718", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1074", "Parent" : "711"},
	{"ID" : "719", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1075", "Parent" : "711"},
	{"ID" : "720", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1076", "Parent" : "711"},
	{"ID" : "721", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fadd_32ns_32ns_32_4_full_dsp_1_U1077", "Parent" : "711"},
	{"ID" : "722", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1078", "Parent" : "711"},
	{"ID" : "723", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1079", "Parent" : "711"},
	{"ID" : "724", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1080", "Parent" : "711"},
	{"ID" : "725", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1081", "Parent" : "711"},
	{"ID" : "726", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1082", "Parent" : "711"},
	{"ID" : "727", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1083", "Parent" : "711"},
	{"ID" : "728", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1084", "Parent" : "711"},
	{"ID" : "729", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1085", "Parent" : "711"},
	{"ID" : "730", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1086", "Parent" : "711"},
	{"ID" : "731", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1087", "Parent" : "711"},
	{"ID" : "732", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1088", "Parent" : "711"},
	{"ID" : "733", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.fmul_32ns_32ns_32_3_max_dsp_1_U1089", "Parent" : "711"},
	{"ID" : "734", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiplyAddTree_1_fu_114.flow_control_loop_pipe_sequential_init_U", "Parent" : "711"},
	{"ID" : "735", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132", "Parent" : "692", "Child" : ["736"],
		"CDFG" : "matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "C_re", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "C_im", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "matrixToutStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "736", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixMultiply_3_U0.grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132.flow_control_loop_pipe_sequential_init_U", "Parent" : "735"},
	{"ID" : "737", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixQStrm_U", "Parent" : "609"},
	{"ID" : "738", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.matrixRStrm_U", "Parent" : "609"},
	{"ID" : "739", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_single_iteration_3_s_fu_87.start_for_matrixMultiply_3_U0_U", "Parent" : "609"},
	{"ID" : "740", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101", "Parent" : "606", "Child" : ["741"],
		"CDFG" : "qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTempPhiStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_95_5_VITIS_LOOP_96_6", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "741", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101.flow_control_loop_pipe_sequential_init_U", "Parent" : "740"},
	{"ID" : "742", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_108", "Parent" : "606", "Child" : ["743"],
		"CDFG" : "qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixToutStrm_i", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixToutStrm_i_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixTinStrm_i", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixTinStrm_i_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_87_3_VITIS_LOOP_88_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "743", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.grp_qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_108.flow_control_loop_pipe_sequential_init_U", "Parent" : "742"},
	{"ID" : "744", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.matrixTinStrm_i_fifo_U", "Parent" : "606"},
	{"ID" : "745", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.qr_iteration_3_U0.matrixToutStrm_i_fifo_U", "Parent" : "606"},
	{"ID" : "746", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.clip_to_zero_3_U0", "Parent" : "17", "Child" : ["747", "748", "749"],
		"CDFG" : "clip_to_zero_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "5", "EstimateLatencyMax" : "5",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "606",
		"StartFifo" : "start_for_clip_to_zero_3_U0_U",
		"Port" : [
			{"Name" : "matrixTempPhiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["606"], "DependentChan" : "810", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixTempPhiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["750"], "DependentChan" : "811", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "matrixPhiStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_72_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "747", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.clip_to_zero_3_U0.fcmp_32ns_32ns_1_2_no_dsp_1_U1125", "Parent" : "746"},
	{"ID" : "748", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.clip_to_zero_3_U0.fcmp_32ns_32ns_1_2_no_dsp_1_U1126", "Parent" : "746"},
	{"ID" : "749", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.clip_to_zero_3_U0.flow_control_loop_pipe_U", "Parent" : "746"},
	{"ID" : "750", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0", "Parent" : "17", "Child" : ["751", "752", "753", "754", "756", "764", "772", "778", "784", "786", "787", "788", "789", "790", "791", "792", "793"],
		"CDFG" : "retrieve_doas_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "52", "EstimateLatencyMax" : "294",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "18",
		"StartFifo" : "start_for_retrieve_doas_3_U0_U",
		"Port" : [
			{"Name" : "args_Delta", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["18"], "DependentChan" : "795", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_Delta_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "args_frequency", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["18"], "DependentChan" : "796", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_frequency_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "args_c", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["18"], "DependentChan" : "797", "DependentChanDepth" : "10", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["746"], "DependentChan" : "811", "DependentChanDepth" : "9", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "754", "SubInstance" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_199", "Port" : "matrixPhiStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["819"], "DependentChan" : "838", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "784", "SubInstance" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_37_3_fu_243", "Port" : "vectorDoAsStrm", "Inst_start_state" : "34", "Inst_end_state" : "35"}]},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "764", "SubInstance" : "grp_atan2_cordic_float_s_fu_217", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "756", "SubInstance" : "grp_atan2_cordic_float_s_fu_207", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "778", "SubInstance" : "grp_generic_asin_float_s_fu_236", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "27", "Inst_end_state" : "28"},
					{"ID" : "772", "SubInstance" : "grp_generic_asin_float_s_fu_229", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "28", "Inst_end_state" : "29"}]}]},
	{"ID" : "751", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.Phasors_re_U", "Parent" : "750"},
	{"ID" : "752", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.Phasors_im_U", "Parent" : "750"},
	{"ID" : "753", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.DoAs_U", "Parent" : "750"},
	{"ID" : "754", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_199", "Parent" : "750", "Child" : ["755"],
		"CDFG" : "retrieve_doas_3_Pipeline_VITIS_LOOP_18_1",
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
			{"Name" : "matrixPhiStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixPhiStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "Phasors_re", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "Phasors_im", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_18_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "755", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_199.flow_control_loop_pipe_sequential_init_U", "Parent" : "754"},
	{"ID" : "756", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_207", "Parent" : "750", "Child" : ["757", "762", "763"],
		"CDFG" : "atan2_cordic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "65",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "757", "SubInstance" : "grp_atan2_generic_float_s_fu_158", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "757", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158", "Parent" : "756", "Child" : ["758", "761"],
		"CDFG" : "atan2_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "53",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "758", "SubInstance" : "grp_atan2_generic_float_Pipeline_1_fu_120", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "758", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120", "Parent" : "757", "Child" : ["759", "760"],
		"CDFG" : "atan2_generic_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "44", "EstimateLatencyMax" : "44",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln681", "Type" : "None", "Direction" : "I"},
			{"Name" : "z_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "759", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.cordic_ctab_table_128_U", "Parent" : "758"},
	{"ID" : "760", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "758"},
	{"ID" : "761", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_207.grp_atan2_generic_float_s_fu_158.fdiv_32ns_32ns_32_9_no_dsp_1_U1136", "Parent" : "757"},
	{"ID" : "762", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_207.fsub_32ns_32ns_32_4_full_dsp_1_U1139", "Parent" : "756"},
	{"ID" : "763", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_207.fcmp_32ns_32ns_1_2_no_dsp_1_U1140", "Parent" : "756"},
	{"ID" : "764", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_217", "Parent" : "750", "Child" : ["765", "770", "771"],
		"CDFG" : "atan2_cordic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "65",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "765", "SubInstance" : "grp_atan2_generic_float_s_fu_158", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "765", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158", "Parent" : "764", "Child" : ["766", "769"],
		"CDFG" : "atan2_generic_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "53",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_in", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "766", "SubInstance" : "grp_atan2_generic_float_Pipeline_1_fu_120", "Port" : "cordic_ctab_table_128", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "766", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120", "Parent" : "765", "Child" : ["767", "768"],
		"CDFG" : "atan2_generic_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "44", "EstimateLatencyMax" : "44",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "y_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln681", "Type" : "None", "Direction" : "I"},
			{"Name" : "z_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_ctab_table_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "767", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.cordic_ctab_table_128_U", "Parent" : "766"},
	{"ID" : "768", "Level" : "6", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158.grp_atan2_generic_float_Pipeline_1_fu_120.flow_control_loop_pipe_sequential_init_U", "Parent" : "766"},
	{"ID" : "769", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_217.grp_atan2_generic_float_s_fu_158.fdiv_32ns_32ns_32_9_no_dsp_1_U1136", "Parent" : "765"},
	{"ID" : "770", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_217.fsub_32ns_32ns_32_4_full_dsp_1_U1139", "Parent" : "764"},
	{"ID" : "771", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_atan2_cordic_float_s_fu_217.fcmp_32ns_32ns_1_2_no_dsp_1_U1140", "Parent" : "764"},
	{"ID" : "772", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_229", "Parent" : "750", "Child" : ["773", "776", "777"],
		"CDFG" : "generic_asin_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "60",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "in_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "773", "SubInstance" : "grp_generic_asin_float_Pipeline_1_fu_169", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}]},
	{"ID" : "773", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_229.grp_generic_asin_float_Pipeline_1_fu_169", "Parent" : "772", "Child" : ["774", "775"],
		"CDFG" : "generic_asin_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "55", "EstimateLatencyMax" : "55",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "t_ph", "Type" : "None", "Direction" : "I"},
			{"Name" : "tz_0_0_0_08_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "774", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_229.grp_generic_asin_float_Pipeline_1_fu_169.cordic_apfixed_circ_table_arctan_128_U", "Parent" : "773"},
	{"ID" : "775", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_229.grp_generic_asin_float_Pipeline_1_fu_169.flow_control_loop_pipe_sequential_init_U", "Parent" : "773"},
	{"ID" : "776", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_229.fpext_32ns_64_2_no_dsp_1_U1145", "Parent" : "772"},
	{"ID" : "777", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_229.sparsemux_11_4_55_1_1_U1146", "Parent" : "772"},
	{"ID" : "778", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_236", "Parent" : "750", "Child" : ["779", "782", "783"],
		"CDFG" : "generic_asin_float_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "60",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "in_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "779", "SubInstance" : "grp_generic_asin_float_Pipeline_1_fu_169", "Port" : "cordic_apfixed_circ_table_arctan_128", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}]},
	{"ID" : "779", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_236.grp_generic_asin_float_Pipeline_1_fu_169", "Parent" : "778", "Child" : ["780", "781"],
		"CDFG" : "generic_asin_float_Pipeline_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "55", "EstimateLatencyMax" : "55",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "t_ph", "Type" : "None", "Direction" : "I"},
			{"Name" : "tz_0_0_0_08_i_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "cordic_apfixed_circ_table_arctan_128", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "780", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_236.grp_generic_asin_float_Pipeline_1_fu_169.cordic_apfixed_circ_table_arctan_128_U", "Parent" : "779"},
	{"ID" : "781", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_236.grp_generic_asin_float_Pipeline_1_fu_169.flow_control_loop_pipe_sequential_init_U", "Parent" : "779"},
	{"ID" : "782", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_236.fpext_32ns_64_2_no_dsp_1_U1145", "Parent" : "778"},
	{"ID" : "783", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_generic_asin_float_s_fu_236.sparsemux_11_4_55_1_1_U1146", "Parent" : "778"},
	{"ID" : "784", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_37_3_fu_243", "Parent" : "750", "Child" : ["785"],
		"CDFG" : "retrieve_doas_3_Pipeline_VITIS_LOOP_37_3",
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
			{"Name" : "DoAs", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "vectorDoAsStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_37_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "785", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.grp_retrieve_doas_3_Pipeline_VITIS_LOOP_37_3_fu_243.flow_control_loop_pipe_sequential_init_U", "Parent" : "784"},
	{"ID" : "786", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.fmul_32ns_32ns_32_3_max_dsp_1_U1151", "Parent" : "750"},
	{"ID" : "787", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.fmul_32ns_32ns_32_3_max_dsp_1_U1152", "Parent" : "750"},
	{"ID" : "788", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.fdiv_32ns_32ns_32_9_no_dsp_1_U1153", "Parent" : "750"},
	{"ID" : "789", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.fdiv_32ns_32ns_32_9_no_dsp_1_U1154", "Parent" : "750"},
	{"ID" : "790", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.fcmp_32ns_32ns_1_2_no_dsp_1_U1155", "Parent" : "750"},
	{"ID" : "791", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.fcmp_32ns_32ns_1_2_no_dsp_1_U1156", "Parent" : "750"},
	{"ID" : "792", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.fcmp_32ns_32ns_1_2_no_dsp_1_U1157", "Parent" : "750"},
	{"ID" : "793", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.retrieve_doas_3_U0.fcmp_32ns_32ns_1_2_no_dsp_1_U1158", "Parent" : "750"},
	{"ID" : "794", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.output_number_sources_U0", "Parent" : "17",
		"CDFG" : "output_number_sources",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "numberSourceIn", "Type" : "None", "Direction" : "I", "DependentProc" : ["298"], "DependentChan" : "804", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "numberSourcesOut", "Type" : "None", "Direction" : "O", "DependentProc" : ["819"], "DependentChan" : "839", "DependentChanDepth" : "2", "DependentChanType" : "1"}]},
	{"ID" : "795", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.args_Delta_c_U", "Parent" : "17"},
	{"ID" : "796", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.args_frequency_c_U", "Parent" : "17"},
	{"ID" : "797", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.args_c_c_U", "Parent" : "17"},
	{"ID" : "798", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.args_vec_iters_c_U", "Parent" : "17"},
	{"ID" : "799", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.args_val_iters_c_U", "Parent" : "17"},
	{"ID" : "800", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.matrixCovarianceStrm_U", "Parent" : "17"},
	{"ID" : "801", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.args_num_snapshots_c_U", "Parent" : "17"},
	{"ID" : "802", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.vectorCovarianceEigvalsStrm_U", "Parent" : "17"},
	{"ID" : "803", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.matrixCovarianceEigvecsStrm_U", "Parent" : "17"},
	{"ID" : "804", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.number_sources_c_channel_U", "Parent" : "17"},
	{"ID" : "805", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.number_sources_c1_channel_U", "Parent" : "17"},
	{"ID" : "806", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.matrixTempLeastSquaresAStrm_U", "Parent" : "17"},
	{"ID" : "807", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.matrixLeastSquaresBStrm_U", "Parent" : "17"},
	{"ID" : "808", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.matrixLeastSquaresAStrm_U", "Parent" : "17"},
	{"ID" : "809", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.matrixPsiStrm_U", "Parent" : "17"},
	{"ID" : "810", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.matrixTempPhiStrm_U", "Parent" : "17"},
	{"ID" : "811", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.matrixPhiStrm_U", "Parent" : "17"},
	{"ID" : "812", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.start_for_qr_iteration_4_U0_U", "Parent" : "17"},
	{"ID" : "813", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.start_for_qr_iteration_3_U0_U", "Parent" : "17"},
	{"ID" : "814", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.start_for_retrieve_doas_3_U0_U", "Parent" : "17"},
	{"ID" : "815", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.start_for_mdl_4_U0_U", "Parent" : "17"},
	{"ID" : "816", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.start_for_diagonal_loading_3_U0_U", "Parent" : "17"},
	{"ID" : "817", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.start_for_least_squares_3_U0_U", "Parent" : "17"},
	{"ID" : "818", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.esprit_4_U0.start_for_clip_to_zero_3_U0_U", "Parent" : "17"},
	{"ID" : "819", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0", "Parent" : "0", "Child" : ["820", "821", "822", "824", "826", "827"],
		"CDFG" : "package_output_4_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "17", "EstimateLatencyMax" : "17",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "args_axis_packet_size", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "828", "DependentChanDepth" : "5", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "args_axis_packet_size_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "numberSources", "Type" : "None", "Direction" : "I", "DependentProc" : ["17","794"], "DependentChan" : "839", "DependentChanDepth" : "2", "DependentChanType" : "1"},
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["17","750"], "DependentChan" : "838", "DependentChanDepth" : "3", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "822", "SubInstance" : "grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122", "Port" : "vectorDoAsStrm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm",
				"SubConnect" : [
					{"ID" : "824", "SubInstance" : "grp_package_output_4_Pipeline_VITIS_LOOP_52_2_fu_130", "Port" : "outStrm_V_data_V", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm",
				"SubConnect" : [
					{"ID" : "824", "SubInstance" : "grp_package_output_4_Pipeline_VITIS_LOOP_52_2_fu_130", "Port" : "outStrm_V_last_V", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "count", "Type" : "OVld", "Direction" : "IO"}]},
	{"ID" : "820", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0.packet_data_U", "Parent" : "819"},
	{"ID" : "821", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0.packet_last_U", "Parent" : "819"},
	{"ID" : "822", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122", "Parent" : "819", "Child" : ["823"],
		"CDFG" : "package_output_4_Pipeline_VITIS_LOOP_25_1",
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
			{"Name" : "vectorDoAsStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "vectorDoAsStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "packet_data", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "packet_last", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_25_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "823", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122.flow_control_loop_pipe_sequential_init_U", "Parent" : "822"},
	{"ID" : "824", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_52_2_fu_130", "Parent" : "819", "Child" : ["825"],
		"CDFG" : "package_output_4_Pipeline_VITIS_LOOP_52_2",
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
			{"Name" : "packet_data", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "packet_last", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "outStrm_V_data_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm",
				"BlockSignal" : [
					{"Name" : "outStrm_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "outStrm_V_last_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "outStrm"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_52_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "825", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0.grp_package_output_4_Pipeline_VITIS_LOOP_52_2_fu_130.flow_control_loop_pipe_sequential_init_U", "Parent" : "824"},
	{"ID" : "826", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0.regslice_both_outStrm_V_data_V_U", "Parent" : "819"},
	{"ID" : "827", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.package_output_4_U0.regslice_both_outStrm_V_last_V_U", "Parent" : "819"},
	{"ID" : "828", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.args_axis_packet_size_c_U", "Parent" : "0"},
	{"ID" : "829", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.args_invert_channel_load_loc_channel_U", "Parent" : "0"},
	{"ID" : "830", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_num_snapshots_1_loc_channel_U", "Parent" : "0"},
	{"ID" : "831", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_Delta_channel_U", "Parent" : "0"},
	{"ID" : "832", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_frequency_channel_U", "Parent" : "0"},
	{"ID" : "833", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_c_channel_U", "Parent" : "0"},
	{"ID" : "834", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_num_snapshots_channel_U", "Parent" : "0"},
	{"ID" : "835", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_vec_iters_channel_U", "Parent" : "0"},
	{"ID" : "836", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.internal_args_val_iters_channel_U", "Parent" : "0"},
	{"ID" : "837", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.vectorXStrm_U", "Parent" : "0"},
	{"ID" : "838", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.vectorDoAsStrm_U", "Parent" : "0"},
	{"ID" : "839", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.numberSources_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	top {
		args_Delta {Type I LastRead 0 FirstWrite -1}
		args_frequency {Type I LastRead 0 FirstWrite -1}
		args_c {Type I LastRead 0 FirstWrite -1}
		args_num_snapshots {Type I LastRead 0 FirstWrite -1}
		args_vec_iters {Type I LastRead 0 FirstWrite -1}
		args_val_iters {Type I LastRead 0 FirstWrite -1}
		args_axis_packet_size {Type I LastRead 0 FirstWrite -1}
		args_invert_channel {Type I LastRead 0 FirstWrite -1}
		in1_real {Type I LastRead 1 FirstWrite -1}
		in1_imag {Type I LastRead 2 FirstWrite -1}
		in2_real {Type I LastRead 3 FirstWrite -1}
		in2_imag {Type I LastRead 4 FirstWrite -1}
		in3_real {Type I LastRead 5 FirstWrite -1}
		in3_imag {Type I LastRead 6 FirstWrite -1}
		in4_real {Type I LastRead 7 FirstWrite -1}
		in4_imag {Type I LastRead 8 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}
		count {Type IO LastRead -1 FirstWrite -1}}
	entry_proc20 {
		args_axis_packet_size {Type I LastRead 0 FirstWrite -1}
		args_axis_packet_size_c {Type O LastRead -1 FirstWrite 0}}
	Block_entry_split_proc {
		args_Delta {Type I LastRead 0 FirstWrite -1}
		args_frequency {Type I LastRead 0 FirstWrite -1}
		args_c {Type I LastRead 0 FirstWrite -1}
		args_num_snapshots {Type I LastRead 0 FirstWrite -1}
		args_vec_iters {Type I LastRead 0 FirstWrite -1}
		args_val_iters {Type I LastRead 0 FirstWrite -1}
		args_invert_channel {Type I LastRead 0 FirstWrite -1}}
	receive_input {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		in1_real {Type I LastRead 1 FirstWrite -1}
		in1_imag {Type I LastRead 2 FirstWrite -1}
		in2_real {Type I LastRead 3 FirstWrite -1}
		in2_imag {Type I LastRead 4 FirstWrite -1}
		in3_real {Type I LastRead 5 FirstWrite -1}
		in3_imag {Type I LastRead 6 FirstWrite -1}
		in4_real {Type I LastRead 7 FirstWrite -1}
		in4_imag {Type I LastRead 8 FirstWrite -1}
		vectorXStrm {Type O LastRead -1 FirstWrite 1}}
	receive_input_Pipeline_VITIS_LOOP_84_2 {
		in_real {Type I LastRead 0 FirstWrite -1}
		in_imag {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type O LastRead -1 FirstWrite 1}}
	esprit_4_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}
		numberSources {Type O LastRead -1 FirstWrite 0}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	entry_proc {
		p_read {Type I LastRead 0 FirstWrite -1}
		args_Delta_c {Type O LastRead -1 FirstWrite 0}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		args_frequency_c {Type O LastRead -1 FirstWrite 0}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		args_c_c {Type O LastRead -1 FirstWrite 0}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		args_vec_iters_c {Type O LastRead -1 FirstWrite 0}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		args_val_iters_c {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_4_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		matrixCovarianceStrm {Type O LastRead -1 FirstWrite 10}
		args_num_snapshots_c {Type O LastRead -1 FirstWrite 0}}
	welford_covariance_4_Pipeline_read_data_vector {
		mux_case_3175392_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2174386_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1173380_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0172376_i {Type I LastRead 0 FirstWrite -1}
		mux_case_3370_i {Type I LastRead 0 FirstWrite -1}
		mux_case_2364_i {Type I LastRead 0 FirstWrite -1}
		mux_case_1358_i {Type I LastRead 0 FirstWrite -1}
		mux_case_0354_i {Type I LastRead 0 FirstWrite -1}
		vectorXStrm {Type I LastRead 1 FirstWrite -1}
		mux_case_3175390_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2174384_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1173378_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0172374_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_3368_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2362_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1356_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0352_i_out {Type O LastRead -1 FirstWrite 0}}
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
		mux_case_0208465_i_out {Type O LastRead -1 FirstWrite 16}}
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
		mux_case_3215510_i_reload {Type I LastRead 0 FirstWrite -1}}
	welford_covariance_4_Pipeline_update_mean {
		mux_case_0208465_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1209470_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2210477_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3211484_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_0212491_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_1213496_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_2214503_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3215510_i_reload {Type I LastRead 0 FirstWrite -1}
		mux_case_3183435_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2182429_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1181423_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0180419_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_3179413_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_2178407_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_1177401_i_out {Type O LastRead -1 FirstWrite 0}
		mux_case_0176397_i_out {Type O LastRead -1 FirstWrite 0}}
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
		matrixCovarianceStrm {Type O LastRead -1 FirstWrite 10}}
	qr_iteration_4_s {
		matrixCovarianceStrm {Type I LastRead 1 FirstWrite -1}
		vectorCovarianceEigvalsStrm {Type O LastRead -1 FirstWrite 1}
		matrixCovarianceEigvecsStrm {Type O LastRead -1 FirstWrite 1}
		args_vec_iters {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2 {
		matrixUinStrm_i {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4 {
		matrixCovarianceStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm_i {Type O LastRead -1 FirstWrite 1}}
	qr_single_iteration_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1 {
		empty_50 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3 {
		sext_ln785 {Type I LastRead 0 FirstWrite -1}
		add_ln785 {Type I LastRead 0 FirstWrite -1}
		rotations_0 {Type O LastRead -1 FirstWrite 46}
		rotations_1 {Type O LastRead -1 FirstWrite 46}
		rotations_2 {Type O LastRead -1 FirstWrite 46}
		rotations_3 {Type O LastRead -1 FirstWrite 46}
		rotations_4 {Type O LastRead -1 FirstWrite 46}
		to_rot {Type O LastRead -1 FirstWrite 46}
		to_rot_1 {Type O LastRead -1 FirstWrite 46}
		to_rot_2 {Type O LastRead -1 FirstWrite 46}
		r_i_re {Type I LastRead 3 FirstWrite -1}
		r_i_im {Type I LastRead 3 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_1 {Type I LastRead -1 FirstWrite -1}}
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
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2 {
		zext_ln849 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		zext_ln862 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm1 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	copy_matrxStrm_4_s {
		matrixQStrm1 {Type I LastRead 1 FirstWrite -1}
		matrixQStrm2 {Type O LastRead -1 FirstWrite 1}
		matrixQStrm3 {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm2 {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_3 {Type O LastRead -1 FirstWrite 1}
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_3 {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm2 {Type I LastRead 1 FirstWrite -1}}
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
		C_im {Type O LastRead -1 FirstWrite 16}}
	matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1 {
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm3 {Type I LastRead 1 FirstWrite -1}
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_re_3 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		A_im_3 {Type O LastRead -1 FirstWrite 1}
		matrixUinStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_3 {Type O LastRead -1 FirstWrite 1}
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_3 {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm3 {Type I LastRead 1 FirstWrite -1}}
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
		C_im {Type O LastRead -1 FirstWrite 16}}
	matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixUoutStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8 {
		matrixTinStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixCovarianceEigvecsStrm {Type O LastRead -1 FirstWrite 1}
		vectorCovarianceEigvalsStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6 {
		matrixToutStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm_i {Type O LastRead -1 FirstWrite 1}
		matrixUoutStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixUinStrm_i {Type O LastRead -1 FirstWrite 1}}
	mdl_4_s {
		args_num_snapshots {Type I LastRead 0 FirstWrite -1}
		vectorCovarianceEigvalsStrm {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	mdl_4_Pipeline_VITIS_LOOP_88_1 {
		vectorCovarianceEigvalsStrm {Type I LastRead 0 FirstWrite -1}
		eigvals_3_out {Type O LastRead -1 FirstWrite 1}
		eigvals_2_out {Type O LastRead -1 FirstWrite 1}
		eigvals_1_out {Type O LastRead -1 FirstWrite 1}
		eigvals_out {Type O LastRead -1 FirstWrite 1}}
	unrolled_mdl_cost_impl_4_0_1_2_3_s {
		numberSnapshots {Type I LastRead 18 FirstWrite -1}
		eigvals_0_val {Type I LastRead 0 FirstWrite -1}
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1 {
		eigvals_0_val {Type I LastRead 0 FirstWrite -1}
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		sum_out {Type O LastRead -1 FirstWrite 0}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1 {
		eigvals_0_val {Type I LastRead 0 FirstWrite -1}
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		product_out {Type O LastRead -1 FirstWrite 0}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16 {
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		sum_2_out {Type O LastRead -1 FirstWrite 1}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17 {
		eigvals_1_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		product_2_out {Type O LastRead -1 FirstWrite 0}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18 {
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		sum_4_out {Type O LastRead -1 FirstWrite 0}}
	unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19 {
		eigvals_3_val {Type I LastRead 0 FirstWrite -1}
		eigvals_2_val {Type I LastRead 0 FirstWrite -1}
		product_4_out {Type O LastRead -1 FirstWrite 0}}
	pow_generic_float_s {
		base_r {Type I LastRead 0 FirstWrite -1}
		exp {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	pow_generic_float_s {
		base_r {Type I LastRead 0 FirstWrite -1}
		exp {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	pow_generic_float_s {
		base_r {Type I LastRead 0 FirstWrite -1}
		exp {Type I LastRead 0 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_inverse_lut_table_pow_0_5_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log0_lut_table_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_4_4_16_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_7_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_log_lut_table_ap_fixed_12_6_64_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_exp_Z1_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}
		pow_reduce_anonymous_namespace_table_f_Z2_ap_ufixed_array {Type I LastRead -1 FirstWrite -1}}
	partition_least_squares_4_s {
		p_read {Type I LastRead 0 FirstWrite -1}
		matrixCovarianceEigvecsStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempLeastSquaresAStrm {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type O LastRead -1 FirstWrite 1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2 {
		matrixEigvecs_re {Type O LastRead -1 FirstWrite 1}
		matrixEigvecs_im {Type O LastRead -1 FirstWrite 1}
		matrixCovarianceEigvecsStrm {Type I LastRead 1 FirstWrite -1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4 {
		matrixEigvecs_re {Type I LastRead 1 FirstWrite -1}
		matrixEigvecs_im {Type I LastRead 1 FirstWrite -1}
		matrixA_re {Type O LastRead -1 FirstWrite 1}
		matrixA_im {Type O LastRead -1 FirstWrite 1}
		matrixB_re {Type O LastRead -1 FirstWrite 1}
		matrixB_im {Type O LastRead -1 FirstWrite 1}
		p_read {Type I LastRead 0 FirstWrite -1}}
	partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6 {
		matrixA_re {Type I LastRead 0 FirstWrite -1}
		matrixA_im {Type I LastRead 0 FirstWrite -1}
		matrixB_re {Type I LastRead 0 FirstWrite -1}
		matrixB_im {Type I LastRead 0 FirstWrite -1}
		matrixTempLeastSquaresAStrm {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type O LastRead -1 FirstWrite 1}}
	diagonal_loading_3_s {
		matrixTempLeastSquaresAStrm {Type I LastRead 0 FirstWrite -1}
		matrixLeastSquaresAStrm {Type O LastRead -1 FirstWrite 5}}
	least_squares_3_s {
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		matrixLeastSquaresBStrm {Type I LastRead 1 FirstWrite -1}
		matrixPsiStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_s {
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_s {
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s {
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i {
		empty_49 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresAStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations {
		sext_ln785 {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_load {Type I LastRead 0 FirstWrite -1}
		rotations_0 {Type O LastRead -1 FirstWrite 46}
		rotations_1 {Type O LastRead -1 FirstWrite 46}
		rotations_2 {Type O LastRead -1 FirstWrite 46}
		rotations_3 {Type O LastRead -1 FirstWrite 46}
		rotations_4 {Type O LastRead -1 FirstWrite 46}
		to_rot {Type O LastRead -1 FirstWrite 46}
		to_rot_1 {Type O LastRead -1 FirstWrite 46}
		to_rot_2 {Type O LastRead -1 FirstWrite 46}
		r_i_re {Type I LastRead 3 FirstWrite -1}
		r_i_im {Type I LastRead 3 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q {
		mul_ln842 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 14}
		mul_ln842_1 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 14}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_4 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_4 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_5 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_5 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_6 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_6 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 0}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop {
		mul_ln856 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	backSubstitute_3_x_complex_x_complex_backSubstituteTraits_s {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseRStrm {Type O LastRead -1 FirstWrite 1}}
	backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s {
		A_re {Type I LastRead 4 FirstWrite -1}
		A_im {Type I LastRead 4 FirstWrite -1}
		B_re {Type O LastRead -1 FirstWrite 0}
		B_im {Type O LastRead -1 FirstWrite 0}}
	backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di {
		A_re {Type I LastRead 0 FirstWrite -1}
		diag_re {Type O LastRead -1 FirstWrite 11}
		diag_im {Type O LastRead -1 FirstWrite 0}}
	backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s {
		A_1_cast_i {Type I LastRead 0 FirstWrite -1}
		A_0_cast_i {Type I LastRead 0 FirstWrite -1}
		diag_recip_low_re {Type I LastRead 0 FirstWrite -1}
		diag_recip_low_im {Type I LastRead 0 FirstWrite -1}
		i_1 {Type I LastRead 0 FirstWrite -1}
		cmp27 {Type I LastRead 0 FirstWrite -1}
		zext_ln295 {Type I LastRead 0 FirstWrite -1}
		B_re {Type O LastRead -1 FirstWrite 0}
		B_im {Type O LastRead -1 FirstWrite 0}
		zext_ln299 {Type I LastRead 0 FirstWrite -1}
		subst_prod_m1_re {Type I LastRead 0 FirstWrite -1}
		subst_prod_m1_im {Type I LastRead 0 FirstWrite -1}}
	backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4 {
		B_re {Type I LastRead 0 FirstWrite -1}
		B_im {Type I LastRead 0 FirstWrite -1}
		matrixInverseRStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_2 {
		matrixInverseRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		matrixInverseRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_re {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAlt2 {
		A_re {Type I LastRead 0 FirstWrite -1}
		A_im {Type I LastRead 0 FirstWrite -1}
		B_re {Type I LastRead 0 FirstWrite -1}
		B_im {Type I LastRead 0 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 12}
		C_im {Type O LastRead -1 FirstWrite 12}}
	matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixInverseAStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_4 {
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}
		matrixLeastSquaresBStrm {Type I LastRead 1 FirstWrite -1}
		matrixPsiStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		matrixInverseAStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixLeastSquaresBStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAddTree_2 {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 4 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 4 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 4 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 4 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 16}
		C_im {Type O LastRead -1 FirstWrite 16}}
	matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixPsiStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_3_s {
		matrixPsiStrm {Type I LastRead 1 FirstWrite -1}
		matrixTempPhiStrm {Type O LastRead -1 FirstWrite 1}
		args_val_iters {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2 {
		matrixPsiStrm {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm_i {Type O LastRead -1 FirstWrite 1}}
	qr_single_iteration_3_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s {
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}
		CONFIG_BATCH_CNTS_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1 {
		empty_51 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type O LastRead -1 FirstWrite 1}
		r_i_im {Type O LastRead -1 FirstWrite 1}
		matrixTinStrm {Type I LastRead 1 FirstWrite -1}
		q_i_re {Type O LastRead -1 FirstWrite 0}
		q_i_im {Type O LastRead -1 FirstWrite 0}
		r {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3 {
		sext_ln785 {Type I LastRead 0 FirstWrite -1}
		CONFIG_BATCH_CNTS_2_load {Type I LastRead 0 FirstWrite -1}
		rotations_0 {Type O LastRead -1 FirstWrite 46}
		rotations_1 {Type O LastRead -1 FirstWrite 46}
		rotations_2 {Type O LastRead -1 FirstWrite 46}
		rotations_3 {Type O LastRead -1 FirstWrite 46}
		rotations_4 {Type O LastRead -1 FirstWrite 46}
		to_rot {Type O LastRead -1 FirstWrite 46}
		to_rot_1 {Type O LastRead -1 FirstWrite 46}
		to_rot_2 {Type O LastRead -1 FirstWrite 46}
		r_i_re {Type I LastRead 3 FirstWrite -1}
		r_i_im {Type I LastRead 3 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_0_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_1_2 {Type I LastRead -1 FirstWrite -1}
		void_qrf_alt_stream_stream_stream_x_complex_float_0_CONFIG_SEQUENCE_2_2 {Type I LastRead -1 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin {
		mul_ln842 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type IO LastRead 1 FirstWrite 13}
		mul_ln842_2 {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type IO LastRead 1 FirstWrite 13}
		G_delay_re {Type I LastRead 0 FirstWrite -1}
		G_delay_im {Type I LastRead 0 FirstWrite -1}
		G_delay_re_16 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_16 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_17 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_17 {Type I LastRead 0 FirstWrite -1}
		G_delay_re_18 {Type I LastRead 0 FirstWrite -1}
		G_delay_im_18 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type IO LastRead 1 FirstWrite 13}
		r_i_im {Type IO LastRead 1 FirstWrite 0}
		rot_col {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		cmp60 {Type I LastRead 0 FirstWrite -1}}
	qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2 {
		zext_ln849 {Type I LastRead 0 FirstWrite -1}
		q_i_re {Type I LastRead 0 FirstWrite -1}
		q_i_im {Type I LastRead 0 FirstWrite -1}
		mul_ln862 {Type I LastRead 0 FirstWrite -1}
		r_i_re {Type I LastRead 0 FirstWrite -1}
		r_i_im {Type I LastRead 0 FirstWrite -1}
		matrixQStrm {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_3 {
		matrixRStrm {Type I LastRead 1 FirstWrite -1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2 {
		A_re {Type O LastRead -1 FirstWrite 1}
		A_re_1 {Type O LastRead -1 FirstWrite 1}
		A_re_2 {Type O LastRead -1 FirstWrite 1}
		A_im {Type O LastRead -1 FirstWrite 1}
		A_im_1 {Type O LastRead -1 FirstWrite 1}
		A_im_2 {Type O LastRead -1 FirstWrite 1}
		matrixRStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4 {
		B_im_2 {Type O LastRead -1 FirstWrite 1}
		B_im_1 {Type O LastRead -1 FirstWrite 1}
		B_im {Type O LastRead -1 FirstWrite 1}
		B_re_2 {Type O LastRead -1 FirstWrite 1}
		B_re_1 {Type O LastRead -1 FirstWrite 1}
		B_re {Type O LastRead -1 FirstWrite 1}
		matrixQStrm {Type I LastRead 1 FirstWrite -1}}
	matrixMultiplyAddTree_1 {
		A_re_0 {Type I LastRead 0 FirstWrite -1}
		A_re_1 {Type I LastRead 0 FirstWrite -1}
		A_re_2 {Type I LastRead 4 FirstWrite -1}
		A_im_0 {Type I LastRead 0 FirstWrite -1}
		A_im_1 {Type I LastRead 0 FirstWrite -1}
		A_im_2 {Type I LastRead 4 FirstWrite -1}
		B_re_0 {Type I LastRead 0 FirstWrite -1}
		B_re_1 {Type I LastRead 0 FirstWrite -1}
		B_re_2 {Type I LastRead 4 FirstWrite -1}
		B_im_0 {Type I LastRead 0 FirstWrite -1}
		B_im_1 {Type I LastRead 0 FirstWrite -1}
		B_im_2 {Type I LastRead 4 FirstWrite -1}
		C_re {Type O LastRead -1 FirstWrite 16}
		C_im {Type O LastRead -1 FirstWrite 16}}
	matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6 {
		C_re {Type I LastRead 0 FirstWrite -1}
		C_im {Type I LastRead 0 FirstWrite -1}
		matrixToutStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6 {
		matrixTinStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixTempPhiStrm {Type O LastRead -1 FirstWrite 1}}
	qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4 {
		matrixToutStrm_i {Type I LastRead 1 FirstWrite -1}
		matrixTinStrm_i {Type O LastRead -1 FirstWrite 1}}
	clip_to_zero_3_s {
		matrixTempPhiStrm {Type I LastRead 0 FirstWrite -1}
		matrixPhiStrm {Type O LastRead -1 FirstWrite 1}}
	retrieve_doas_3_s {
		args_Delta {Type I LastRead 0 FirstWrite -1}
		args_frequency {Type I LastRead 0 FirstWrite -1}
		args_c {Type I LastRead 0 FirstWrite -1}
		matrixPhiStrm {Type I LastRead 1 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	retrieve_doas_3_Pipeline_VITIS_LOOP_18_1 {
		matrixPhiStrm {Type I LastRead 1 FirstWrite -1}
		Phasors_re {Type O LastRead -1 FirstWrite 1}
		Phasors_im {Type O LastRead -1 FirstWrite 1}}
	atan2_cordic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_Pipeline_1 {
		y_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln681 {Type I LastRead 0 FirstWrite -1}
		z_out {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_cordic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_s {
		y_in {Type I LastRead 0 FirstWrite -1}
		x_in {Type I LastRead 0 FirstWrite -1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	atan2_generic_float_Pipeline_1 {
		y_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln681 {Type I LastRead 0 FirstWrite -1}
		z_out {Type O LastRead -1 FirstWrite 1}
		cordic_ctab_table_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_s {
		in_r {Type I LastRead 0 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_Pipeline_1 {
		t_ph {Type I LastRead 0 FirstWrite -1}
		tz_0_0_0_08_i_out {Type O LastRead -1 FirstWrite 0}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_s {
		in_r {Type I LastRead 0 FirstWrite -1}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	generic_asin_float_Pipeline_1 {
		t_ph {Type I LastRead 0 FirstWrite -1}
		tz_0_0_0_08_i_out {Type O LastRead -1 FirstWrite 0}
		cordic_apfixed_circ_table_arctan_128 {Type I LastRead -1 FirstWrite -1}}
	retrieve_doas_3_Pipeline_VITIS_LOOP_37_3 {
		DoAs {Type I LastRead 0 FirstWrite -1}
		vectorDoAsStrm {Type O LastRead -1 FirstWrite 1}}
	output_number_sources {
		numberSourceIn {Type I LastRead 0 FirstWrite -1}
		numberSourcesOut {Type O LastRead -1 FirstWrite 0}}
	package_output_4_s {
		args_axis_packet_size {Type I LastRead 0 FirstWrite -1}
		numberSources {Type I LastRead 0 FirstWrite -1}
		vectorDoAsStrm {Type I LastRead 1 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}
		count {Type IO LastRead -1 FirstWrite -1}}
	package_output_4_Pipeline_VITIS_LOOP_25_1 {
		vectorDoAsStrm {Type I LastRead 1 FirstWrite -1}
		packet_data {Type O LastRead -1 FirstWrite 1}
		packet_last {Type O LastRead -1 FirstWrite 0}}
	package_output_4_Pipeline_VITIS_LOOP_52_2 {
		packet_data {Type I LastRead 0 FirstWrite -1}
		packet_last {Type I LastRead 0 FirstWrite -1}
		outStrm_V_data_V {Type O LastRead -1 FirstWrite 1}
		outStrm_V_last_V {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	in1_real { axis {  { in1_real_TDATA in_data 0 16 }  { in1_real_TVALID in_vld 0 1 }  { in1_real_TREADY in_acc 1 1 } } }
	in1_imag { axis {  { in1_imag_TDATA in_data 0 16 }  { in1_imag_TVALID in_vld 0 1 }  { in1_imag_TREADY in_acc 1 1 } } }
	in2_real { axis {  { in2_real_TDATA in_data 0 16 }  { in2_real_TVALID in_vld 0 1 }  { in2_real_TREADY in_acc 1 1 } } }
	in2_imag { axis {  { in2_imag_TDATA in_data 0 16 }  { in2_imag_TVALID in_vld 0 1 }  { in2_imag_TREADY in_acc 1 1 } } }
	in3_real { axis {  { in3_real_TDATA in_data 0 16 }  { in3_real_TVALID in_vld 0 1 }  { in3_real_TREADY in_acc 1 1 } } }
	in3_imag { axis {  { in3_imag_TDATA in_data 0 16 }  { in3_imag_TVALID in_vld 0 1 }  { in3_imag_TREADY in_acc 1 1 } } }
	in4_real { axis {  { in4_real_TDATA in_data 0 16 }  { in4_real_TVALID in_vld 0 1 }  { in4_real_TREADY in_acc 1 1 } } }
	in4_imag { axis {  { in4_imag_TDATA in_data 0 16 }  { in4_imag_TVALID in_vld 0 1 }  { in4_imag_TREADY in_acc 1 1 } } }
	outStrm_V_data_V { axis {  { outStrm_TDATA out_data 1 32 } } }
	outStrm_V_last_V { axis {  { outStrm_TLAST out_data 1 1 }  { outStrm_TVALID out_vld 1 1 }  { outStrm_TREADY out_acc 0 1 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
