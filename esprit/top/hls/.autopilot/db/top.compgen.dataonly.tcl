# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_control {
args_a { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 20
	offset_end 27
}
args_b { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 28
	offset_end 35
}
ap_start { }
ap_done { }
ap_ready { }
ap_idle { }
auto_restart_counter_0 { 
	dir na
	width 32
	depth 1
	mode ap_none
	offset 16
	offset_end 19
}
sw_reset { }
interrupt {
}
}
dict set axilite_register_dict control $port_control


