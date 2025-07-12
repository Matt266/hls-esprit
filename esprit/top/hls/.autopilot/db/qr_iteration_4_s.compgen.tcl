# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler top_fifo_w64_d16_S_x BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {matrixTinStrm_i_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler top_fifo_w64_d16_S_x BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {matrixToutStrm_i_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler top_fifo_w64_d16_S_x BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {matrixUinStrm_i_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler top_fifo_w64_d16_S_x BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {matrixUoutStrm_i_U}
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
    id 530 \
    name matrixCovarianceStrm \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_matrixCovarianceStrm \
    op interface \
    ports { matrixCovarianceStrm_dout { I 64 vector } matrixCovarianceStrm_num_data_valid { I 5 vector } matrixCovarianceStrm_fifo_cap { I 5 vector } matrixCovarianceStrm_empty_n { I 1 bit } matrixCovarianceStrm_read { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 531 \
    name vectorCovarianceEigvalsStrm \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_vectorCovarianceEigvalsStrm \
    op interface \
    ports { vectorCovarianceEigvalsStrm_din { O 64 vector } vectorCovarianceEigvalsStrm_num_data_valid { I 3 vector } vectorCovarianceEigvalsStrm_fifo_cap { I 3 vector } vectorCovarianceEigvalsStrm_full_n { I 1 bit } vectorCovarianceEigvalsStrm_write { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 532 \
    name matrixCovarianceEigvecsStrm \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_matrixCovarianceEigvecsStrm \
    op interface \
    ports { matrixCovarianceEigvecsStrm_din { O 64 vector } matrixCovarianceEigvecsStrm_num_data_valid { I 5 vector } matrixCovarianceEigvecsStrm_fifo_cap { I 5 vector } matrixCovarianceEigvecsStrm_full_n { I 1 bit } matrixCovarianceEigvecsStrm_write { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 533 \
    name args_vec_iters \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_args_vec_iters \
    op interface \
    ports { args_vec_iters_dout { I 32 vector } args_vec_iters_num_data_valid { I 3 vector } args_vec_iters_fifo_cap { I 3 vector } args_vec_iters_empty_n { I 1 bit } args_vec_iters_read { O 1 bit } } \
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


