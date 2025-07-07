#include "top.hpp"

#include "welford_covariance.hpp"
#include "qr_iteration.hpp"
#include "least_squares.hpp"

void top(top_axil_args *args, 
        hls::stream<hls::x_complex<float>> &matrixXStrm,
        hls::stream<hls::x_complex<float>> &matrixAStrm,
        hls::stream<hls::x_complex<float>> &matrixBStrm){ 
        //hls::stream<hls::x_complex<float>> &vectorEigvalsStrm,
        //hls::stream<hls::x_complex<float>> &matrixEigvecsStrm){
    #pragma HLS INTERFACE mode=s_axilite port=return
    #pragma HLS INTERFACE port=return mode=ap_ctrl_hs


    #pragma HLS disaggregate variable = args
    #pragma HLS interface s_axilite port = args->a
    #pragma HLS interface s_axilite port = args->b

    #pragma HLS DATAFLOW

    //hls::stream<hls::x_complex<float>> matrixRStrm;
    //#pragma HLS STREAM variable = matrixRStrm depth = 16
//
    //welford_covariance<N>(num_snapshots, vectorXStrm, matrixRStrm);
    ////qr_iteration<N>(eigvec_iters, matrixRStrm, vectorEigvalsStrm);
    //qr_iteration<N>(eigvec_iters, matrixRStrm, vectorEigvalsStrm, matrixEigvecsStrm);
    least_squares<N>(matrixAStrm, matrixBStrm, matrixXStrm);
}