#include "top.hpp"

#include "welford_covariance.hpp"
#include "qr_iteration.hpp"

void top(top_axil_args *args, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm){
    #pragma HLS INTERFACE mode=s_axilite port=return
    #pragma HLS INTERFACE port=return mode=ap_ctrl_hs

    #pragma HLS INTERFACE mode=s_axilite port=args

    #pragma HLS DATAFLOW

    hls::stream<hls::x_complex<float>> matrixRStrm;
    #pragma HLS STREAM variable = matrixRStrm depth = 16

    welford_covariance(num_snapshots, vectorXStrm, matrixRStrm);
    qr_iteration(eigvec_iters, matrixRStrm, vectorEigvalsStrm);
}