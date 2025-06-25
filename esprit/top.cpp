#ifndef __TOP_CPP__
#define __TOP_CPP__

#include "welford_covariance.hpp"
#include <hls_x_complex.h>

const int N = 4;
struct top_axil_args{
    int num_snapshots;
};

void top(top_axil_args *args, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm){
    #pragma HLS INTERFACE mode=s_axilite port=return
    #pragma HLS INTERFACE port=return mode=ap_ctrl_hs

    #pragma HLS INTERFACE mode=s_axilite port=args

    #pragma HLS DATAFLOW
    welford_covariance<N>(args->num_snapshots, vectorXStrm, matrixRStrm);
}

#endif