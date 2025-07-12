# This script segment is generated automatically by AutoPilot

# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 1007 \
    name q_i_re \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename q_i_re \
    op interface \
    ports { q_i_re_address0 { O 4 vector } q_i_re_ce0 { O 1 bit } q_i_re_we0 { O 1 bit } q_i_re_d0 { O 32 vector } q_i_re_q0 { I 32 vector } q_i_re_address1 { O 4 vector } q_i_re_ce1 { O 1 bit } q_i_re_we1 { O 1 bit } q_i_re_d1 { O 32 vector } q_i_re_q1 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'q_i_re'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 1009 \
    name q_i_im \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename q_i_im \
    op interface \
    ports { q_i_im_address0 { O 4 vector } q_i_im_ce0 { O 1 bit } q_i_im_we0 { O 1 bit } q_i_im_d0 { O 32 vector } q_i_im_q0 { I 32 vector } q_i_im_address1 { O 4 vector } q_i_im_ce1 { O 1 bit } q_i_im_we1 { O 1 bit } q_i_im_d1 { O 32 vector } q_i_im_q1 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'q_i_im'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 1018 \
    name r_i_re \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename r_i_re \
    op interface \
    ports { r_i_re_address0 { O 4 vector } r_i_re_ce0 { O 1 bit } r_i_re_we0 { O 1 bit } r_i_re_d0 { O 32 vector } r_i_re_q0 { I 32 vector } r_i_re_address1 { O 4 vector } r_i_re_ce1 { O 1 bit } r_i_re_we1 { O 1 bit } r_i_re_d1 { O 32 vector } r_i_re_q1 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'r_i_re'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 1019 \
    name r_i_im \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename r_i_im \
    op interface \
    ports { r_i_im_address0 { O 4 vector } r_i_im_ce0 { O 1 bit } r_i_im_we0 { O 1 bit } r_i_im_d0 { O 32 vector } r_i_im_q0 { I 32 vector } r_i_im_address1 { O 4 vector } r_i_im_ce1 { O 1 bit } r_i_im_we1 { O 1 bit } r_i_im_d1 { O 32 vector } r_i_im_q1 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'r_i_im'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1006 \
    name mul_ln842 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mul_ln842 \
    op interface \
    ports { mul_ln842 { I 4 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1008 \
    name mul_ln842_2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mul_ln842_2 \
    op interface \
    ports { mul_ln842_2 { I 4 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1010 \
    name G_delay_re \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_G_delay_re \
    op interface \
    ports { G_delay_re { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1011 \
    name G_delay_im \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_G_delay_im \
    op interface \
    ports { G_delay_im { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1012 \
    name G_delay_re_16 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_G_delay_re_16 \
    op interface \
    ports { G_delay_re_16 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1013 \
    name G_delay_im_16 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_G_delay_im_16 \
    op interface \
    ports { G_delay_im_16 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1014 \
    name G_delay_re_17 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_G_delay_re_17 \
    op interface \
    ports { G_delay_re_17 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1015 \
    name G_delay_im_17 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_G_delay_im_17 \
    op interface \
    ports { G_delay_im_17 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1016 \
    name G_delay_re_18 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_G_delay_re_18 \
    op interface \
    ports { G_delay_re_18 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1017 \
    name G_delay_im_18 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_G_delay_im_18 \
    op interface \
    ports { G_delay_im_18 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1020 \
    name rot_col \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_rot_col \
    op interface \
    ports { rot_col { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1021 \
    name empty \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_empty \
    op interface \
    ports { empty { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1022 \
    name cmp60 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_cmp60 \
    op interface \
    ports { cmp60 { I 1 vector } } \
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
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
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


# flow_control definition:
set InstName top_flow_control_loop_pipe_sequential_init_U
set CompName top_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix top_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


