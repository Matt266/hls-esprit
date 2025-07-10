#ifndef __TOP_HPP__
#define __TOP_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

struct top_axil_args{
    float Delta;
    float frequency;
    float c;
    int num_snapshots;
    int vec_iters;
    int val_iters;
};

void top(top_axil_args *args, 
        hls::stream<hls::x_complex<float>> &matrixXStrm,
        hls::stream<hls::x_complex<float>> &matrixAStrm,
        hls::stream<hls::x_complex<float>> &matrixBStrm);

#endif //__TOP_HPP_