#ifndef __TOP_HPP__
#define __TOP_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

// due to template specialization in "qrf.hpp" (is_zero) I have to use a fixed N. 
constexpr int N = 4;

constexpr int num_snapshots = 500;
constexpr int eigvec_iters = 180;

struct top_axil_args{
    int num_snapshots;
    int vec_iterations;
};

void top(top_axil_args *args, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm);

#endif //__TOP_HPP_