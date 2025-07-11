// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
// Tool Version Limit: 2024.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// control
// 0x00 : Control signals
//        bit 0  - ap_start (Read/Write/COH)
//        bit 1  - ap_done (Read/COR)
//        bit 2  - ap_idle (Read)
//        bit 3  - ap_ready (Read/COR)
//        bit 7  - auto_restart (Read/Write)
//        bit 8  - sw_reset (Read/Write)
//        bit 9  - interrupt (Read)
//        others - reserved
// 0x04 : Global Interrupt Enable Register
//        bit 0  - Global Interrupt Enable (Read/Write)
//        others - reserved
// 0x08 : IP Interrupt Enable Register (Read/Write)
//        bit 0 - enable ap_done interrupt (Read/Write)
//        bit 1 - enable ap_ready interrupt (Read/Write)
//        others - reserved
// 0x0c : IP Interrupt Status Register (Read/TOW)
//        bit 0 - ap_done (Read/TOW)
//        bit 1 - ap_ready (Read/TOW)
//        others - reserved
// 0x10 : Auto Restart Counter 0
//        bit 31~0 - auto_restart_counter_0 (Read/Write)
// 0x14 : Data signal of args_Delta
//        bit 31~0 - args_Delta[31:0] (Read/Write)
// 0x18 : reserved
// 0x1c : Data signal of args_frequency
//        bit 31~0 - args_frequency[31:0] (Read/Write)
// 0x20 : reserved
// 0x24 : Data signal of args_c
//        bit 31~0 - args_c[31:0] (Read/Write)
// 0x28 : reserved
// 0x2c : Data signal of args_num_snapshots
//        bit 31~0 - args_num_snapshots[31:0] (Read/Write)
// 0x30 : reserved
// 0x34 : Data signal of args_vec_iters
//        bit 31~0 - args_vec_iters[31:0] (Read/Write)
// 0x38 : reserved
// 0x3c : Data signal of args_val_iters
//        bit 31~0 - args_val_iters[31:0] (Read/Write)
// 0x40 : reserved
// 0x44 : Data signal of args_axis_packet_size
//        bit 31~0 - args_axis_packet_size[31:0] (Read/Write)
// 0x48 : reserved
// 0x4c : Data signal of args_invert_channel
//        bit 7~0 - args_invert_channel[7:0] (Read/Write)
//        others  - reserved
// 0x50 : reserved
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

#define XTOP_CONTROL_ADDR_AP_CTRL                    0x00
#define XTOP_CONTROL_ADDR_GIE                        0x04
#define XTOP_CONTROL_ADDR_IER                        0x08
#define XTOP_CONTROL_ADDR_ISR                        0x0c
#define XTOP_CONTROL_ADDR_ARGS_DELTA_DATA            0x14
#define XTOP_CONTROL_BITS_ARGS_DELTA_DATA            32
#define XTOP_CONTROL_ADDR_ARGS_FREQUENCY_DATA        0x1c
#define XTOP_CONTROL_BITS_ARGS_FREQUENCY_DATA        32
#define XTOP_CONTROL_ADDR_ARGS_C_DATA                0x24
#define XTOP_CONTROL_BITS_ARGS_C_DATA                32
#define XTOP_CONTROL_ADDR_ARGS_NUM_SNAPSHOTS_DATA    0x2c
#define XTOP_CONTROL_BITS_ARGS_NUM_SNAPSHOTS_DATA    32
#define XTOP_CONTROL_ADDR_ARGS_VEC_ITERS_DATA        0x34
#define XTOP_CONTROL_BITS_ARGS_VEC_ITERS_DATA        32
#define XTOP_CONTROL_ADDR_ARGS_VAL_ITERS_DATA        0x3c
#define XTOP_CONTROL_BITS_ARGS_VAL_ITERS_DATA        32
#define XTOP_CONTROL_ADDR_ARGS_AXIS_PACKET_SIZE_DATA 0x44
#define XTOP_CONTROL_BITS_ARGS_AXIS_PACKET_SIZE_DATA 32
#define XTOP_CONTROL_ADDR_ARGS_INVERT_CHANNEL_DATA   0x4c
#define XTOP_CONTROL_BITS_ARGS_INVERT_CHANNEL_DATA   8

