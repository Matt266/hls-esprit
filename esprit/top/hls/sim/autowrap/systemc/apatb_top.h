// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
// Tool Version Limit: 2024.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================

extern "C" void AESL_WRAP_top (
volatile void* args_Delta,
volatile void* args_frequency,
volatile void* args_c,
volatile void* args_num_snapshots,
volatile void* args_vec_iters,
volatile void* args_val_iters,
volatile void* args_axis_packet_size,
volatile void* args_invert_channel,
hls::stream<int > in1_real,
hls::stream<int > in1_imag,
hls::stream<int > in2_real,
hls::stream<int > in2_imag,
hls::stream<int > in3_real,
hls::stream<int > in3_imag,
hls::stream<int > in4_real,
hls::stream<int > in4_imag,
hls::stream<struct ap_axis<32, 0, 0, 0 > > (&outStrm));
