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

struct my_qrf_traits {
    static const int ARCH = 1;        // Select implementation. 0=Basic. 1=Lower latency/thoughput architecture.
    static const int CALC_ROT_II = 1; // Specify the rotation calculation loop target II of the QRF_ALT architecture(1)
    static const int UPDATE_II = 4;   // Specify the pipelining target for the Q & R update loops
    static const int UNROLL_FACTOR = 1; // Specify the unrolling factor for Q & R update loops of the QRF_ALT architecture(1)
};

#endif //__TOP_HPP_