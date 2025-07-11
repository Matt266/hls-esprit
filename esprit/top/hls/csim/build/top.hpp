#ifndef __TOP_HPP__
#define __TOP_HPP__

#include <ap_int.h>
#include <ap_fixed.h>
#include <hls_stream.h>
#include <ap_axi_sdata.h>
#include <cstdint>
#include "hls_stream.h"
#include "hls_x_complex.h"

constexpr int N = 4;

typedef ap_fixed<16,1> fxd_16_1_t;

constexpr uint8_t INVERT_IN1_REAL = (1<<0);
constexpr uint8_t INVERT_IN1_IMAG = (1<<1);
constexpr uint8_t INVERT_IN2_REAL = (1<<2);
constexpr uint8_t INVERT_IN2_IMAG = (1<<3);
constexpr uint8_t INVERT_IN3_REAL = (1<<4);
constexpr uint8_t INVERT_IN3_IMAG = (1<<5);
constexpr uint8_t INVERT_IN4_REAL = (1<<6);
constexpr uint8_t INVERT_IN4_IMAG = (1<<7);

typedef hls::axis<int, 0, 0, 0, (AXIS_ENABLE_DATA | AXIS_ENABLE_LAST), true> out_pkt_t;

struct top_axil_args{
    float Delta;
    float frequency;
    float c;
    int num_snapshots;
    int vec_iters;
    int val_iters;
    
    // axi stream packet size (in N * 32bit) for tlast generation
    // set to 0 to disable tlast generation
    int axis_packet_size;

    // invert input or output axis channels as required
    // e.g., RFSoC4x2 ADCD is connected inverted, which must be corrected
    uint8_t invert_channel;
};

struct top_axis_inputs{
    hls::stream<fxd_16_1_t> &in1_real;
    hls::stream<fxd_16_1_t> &in1_imag;
    hls::stream<fxd_16_1_t> &in2_real;
    hls::stream<fxd_16_1_t> &in2_imag;
    hls::stream<fxd_16_1_t> &in3_real;
    hls::stream<fxd_16_1_t> &in3_imag;
    hls::stream<fxd_16_1_t> &in4_real;
    hls::stream<fxd_16_1_t> &in4_imag;
};

void top(top_axil_args *args, 
        hls::stream<hls::x_complex<float>> &matrixXStrm,
        hls::stream<hls::x_complex<float>> &matrixAStrm,
        hls::stream<hls::x_complex<float>> &matrixBStrm);

#endif //__TOP_HPP_