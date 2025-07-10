#ifndef __TOP_HPP__
#define __TOP_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

// due to template specialization in "qrf.hpp" (is_zero) I have to use a fixed N. 
constexpr int N = 4;

constexpr int num_snapshots = 500;
constexpr int vec_iters = 50;
constexpr int val_iters = 100;

constexpr float c0 = 299792458.000000;

struct top_axil_args{
    float Delta;
    float frequency;
    float c;
};

void top(top_axil_args *args, 
        hls::stream<hls::x_complex<float>> &matrixXStrm,
        hls::stream<hls::x_complex<float>> &matrixAStrm,
        hls::stream<hls::x_complex<float>> &matrixBStrm);

#endif //__TOP_HPP_