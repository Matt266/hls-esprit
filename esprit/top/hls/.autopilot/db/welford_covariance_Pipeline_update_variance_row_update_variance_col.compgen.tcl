# This script segment is generated automatically by AutoPilot

set name top_fadd_32ns_32ns_32_2_full_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fadd} IMPL {fulldsp} LATENCY 1 ALLOW_PRAGMA 1
}


set name top_fmul_32ns_32ns_32_2_max_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fmul} IMPL {maxdsp} LATENCY 1 ALLOW_PRAGMA 1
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
    id 94 \
    name R_re \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re \
    op interface \
    ports { R_re_i { I 32 vector } R_re_o { O 32 vector } R_re_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 95 \
    name R_im \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im \
    op interface \
    ports { R_im_i { I 32 vector } R_im_o { O 32 vector } R_im_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 96 \
    name mux_case_0215_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_0215_reload \
    op interface \
    ports { mux_case_0215_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 97 \
    name mux_case_1219_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_1219_reload \
    op interface \
    ports { mux_case_1219_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 98 \
    name mux_case_2225_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_2225_reload \
    op interface \
    ports { mux_case_2225_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 99 \
    name mux_case_3231_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_3231_reload \
    op interface \
    ports { mux_case_3231_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 100 \
    name mux_case_035237_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_035237_reload \
    op interface \
    ports { mux_case_035237_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 101 \
    name mux_case_136241_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_136241_reload \
    op interface \
    ports { mux_case_136241_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 102 \
    name mux_case_237247_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_237247_reload \
    op interface \
    ports { mux_case_237247_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 103 \
    name mux_case_338253_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_338253_reload \
    op interface \
    ports { mux_case_338253_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 104 \
    name mux_case_039259 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_039259 \
    op interface \
    ports { mux_case_039259 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 105 \
    name mux_case_140263 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_140263 \
    op interface \
    ports { mux_case_140263 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 106 \
    name mux_case_241269 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_241269 \
    op interface \
    ports { mux_case_241269 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 107 \
    name mux_case_342275 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_342275 \
    op interface \
    ports { mux_case_342275 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 108 \
    name mux_case_043281 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_043281 \
    op interface \
    ports { mux_case_043281 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 109 \
    name mux_case_144285 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_144285 \
    op interface \
    ports { mux_case_144285 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 110 \
    name mux_case_245291 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_245291 \
    op interface \
    ports { mux_case_245291 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 111 \
    name mux_case_346297 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_346297 \
    op interface \
    ports { mux_case_346297 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 112 \
    name R_im_15 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_15 \
    op interface \
    ports { R_im_15_i { I 32 vector } R_im_15_o { O 32 vector } R_im_15_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 113 \
    name R_im_14 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_14 \
    op interface \
    ports { R_im_14_i { I 32 vector } R_im_14_o { O 32 vector } R_im_14_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 114 \
    name R_im_13 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_13 \
    op interface \
    ports { R_im_13_i { I 32 vector } R_im_13_o { O 32 vector } R_im_13_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 115 \
    name R_im_12 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_12 \
    op interface \
    ports { R_im_12_i { I 32 vector } R_im_12_o { O 32 vector } R_im_12_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 116 \
    name R_im_11 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_11 \
    op interface \
    ports { R_im_11_i { I 32 vector } R_im_11_o { O 32 vector } R_im_11_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 117 \
    name R_im_10 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_10 \
    op interface \
    ports { R_im_10_i { I 32 vector } R_im_10_o { O 32 vector } R_im_10_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 118 \
    name R_im_9 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_9 \
    op interface \
    ports { R_im_9_i { I 32 vector } R_im_9_o { O 32 vector } R_im_9_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 119 \
    name R_im_8 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_8 \
    op interface \
    ports { R_im_8_i { I 32 vector } R_im_8_o { O 32 vector } R_im_8_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 120 \
    name R_im_7 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_7 \
    op interface \
    ports { R_im_7_i { I 32 vector } R_im_7_o { O 32 vector } R_im_7_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 121 \
    name R_im_6 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_6 \
    op interface \
    ports { R_im_6_i { I 32 vector } R_im_6_o { O 32 vector } R_im_6_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 122 \
    name R_im_5 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_5 \
    op interface \
    ports { R_im_5_i { I 32 vector } R_im_5_o { O 32 vector } R_im_5_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 123 \
    name R_im_4 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_4 \
    op interface \
    ports { R_im_4_i { I 32 vector } R_im_4_o { O 32 vector } R_im_4_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 124 \
    name R_im_3 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_3 \
    op interface \
    ports { R_im_3_i { I 32 vector } R_im_3_o { O 32 vector } R_im_3_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 125 \
    name R_im_2 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_2 \
    op interface \
    ports { R_im_2_i { I 32 vector } R_im_2_o { O 32 vector } R_im_2_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 126 \
    name R_im_1 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_im_1 \
    op interface \
    ports { R_im_1_i { I 32 vector } R_im_1_o { O 32 vector } R_im_1_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 127 \
    name R_re_15 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_15 \
    op interface \
    ports { R_re_15_i { I 32 vector } R_re_15_o { O 32 vector } R_re_15_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 128 \
    name R_re_14 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_14 \
    op interface \
    ports { R_re_14_i { I 32 vector } R_re_14_o { O 32 vector } R_re_14_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 129 \
    name R_re_13 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_13 \
    op interface \
    ports { R_re_13_i { I 32 vector } R_re_13_o { O 32 vector } R_re_13_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 130 \
    name R_re_12 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_12 \
    op interface \
    ports { R_re_12_i { I 32 vector } R_re_12_o { O 32 vector } R_re_12_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 131 \
    name R_re_11 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_11 \
    op interface \
    ports { R_re_11_i { I 32 vector } R_re_11_o { O 32 vector } R_re_11_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 132 \
    name R_re_10 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_10 \
    op interface \
    ports { R_re_10_i { I 32 vector } R_re_10_o { O 32 vector } R_re_10_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 133 \
    name R_re_9 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_9 \
    op interface \
    ports { R_re_9_i { I 32 vector } R_re_9_o { O 32 vector } R_re_9_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 134 \
    name R_re_8 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_8 \
    op interface \
    ports { R_re_8_i { I 32 vector } R_re_8_o { O 32 vector } R_re_8_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 135 \
    name R_re_7 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_7 \
    op interface \
    ports { R_re_7_i { I 32 vector } R_re_7_o { O 32 vector } R_re_7_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 136 \
    name R_re_6 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_6 \
    op interface \
    ports { R_re_6_i { I 32 vector } R_re_6_o { O 32 vector } R_re_6_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 137 \
    name R_re_5 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_5 \
    op interface \
    ports { R_re_5_i { I 32 vector } R_re_5_o { O 32 vector } R_re_5_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 138 \
    name R_re_4 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_4 \
    op interface \
    ports { R_re_4_i { I 32 vector } R_re_4_o { O 32 vector } R_re_4_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 139 \
    name R_re_3 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_3 \
    op interface \
    ports { R_re_3_i { I 32 vector } R_re_3_o { O 32 vector } R_re_3_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 140 \
    name R_re_2 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_2 \
    op interface \
    ports { R_re_2_i { I 32 vector } R_re_2_o { O 32 vector } R_re_2_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 141 \
    name R_re_1 \
    type other \
    dir IO \
    reset_level 1 \
    sync_rst true \
    corename dc_R_re_1 \
    op interface \
    ports { R_re_1_i { I 32 vector } R_re_1_o { O 32 vector } R_re_1_o_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 142 \
    name mux_case_071328_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_071328_reload \
    op interface \
    ports { mux_case_071328_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 143 \
    name mux_case_172333_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_172333_reload \
    op interface \
    ports { mux_case_172333_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 144 \
    name mux_case_273340_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_273340_reload \
    op interface \
    ports { mux_case_273340_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 145 \
    name mux_case_374347_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_374347_reload \
    op interface \
    ports { mux_case_374347_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 146 \
    name mux_case_075354_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_075354_reload \
    op interface \
    ports { mux_case_075354_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 147 \
    name mux_case_176359_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_176359_reload \
    op interface \
    ports { mux_case_176359_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 148 \
    name mux_case_277366_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_277366_reload \
    op interface \
    ports { mux_case_277366_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 149 \
    name mux_case_378373_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mux_case_378373_reload \
    op interface \
    ports { mux_case_378373_reload { I 32 vector } } \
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


