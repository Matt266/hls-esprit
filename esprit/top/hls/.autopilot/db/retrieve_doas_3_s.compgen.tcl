# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler top_retrieve_doas_3_s_Phasors_re_RAM_AUTO_1R1W BINDTYPE {storage} TYPE {ram} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler top_retrieve_doas_3_s_DoAs_RAM_AUTO_1R1W BINDTYPE {storage} TYPE {ram} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1128 \
    name args_Delta \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_args_Delta \
    op interface \
    ports { args_Delta_dout { I 32 vector } args_Delta_num_data_valid { I 5 vector } args_Delta_fifo_cap { I 5 vector } args_Delta_empty_n { I 1 bit } args_Delta_read { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1129 \
    name args_frequency \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_args_frequency \
    op interface \
    ports { args_frequency_dout { I 32 vector } args_frequency_num_data_valid { I 5 vector } args_frequency_fifo_cap { I 5 vector } args_frequency_empty_n { I 1 bit } args_frequency_read { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1130 \
    name args_c \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_args_c \
    op interface \
    ports { args_c_dout { I 32 vector } args_c_num_data_valid { I 5 vector } args_c_fifo_cap { I 5 vector } args_c_empty_n { I 1 bit } args_c_read { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1131 \
    name matrixPhiStrm \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_matrixPhiStrm \
    op interface \
    ports { matrixPhiStrm_dout { I 64 vector } matrixPhiStrm_num_data_valid { I 5 vector } matrixPhiStrm_fifo_cap { I 5 vector } matrixPhiStrm_empty_n { I 1 bit } matrixPhiStrm_read { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1132 \
    name vectorDoAsStrm \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_vectorDoAsStrm \
    op interface \
    ports { vectorDoAsStrm_din { O 32 vector } vectorDoAsStrm_num_data_valid { I 3 vector } vectorDoAsStrm_fifo_cap { I 3 vector } vectorDoAsStrm_full_n { I 1 bit } vectorDoAsStrm_write { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } ap_continue { I 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


