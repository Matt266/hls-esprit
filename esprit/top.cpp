#include "top.hpp"

#include "welford_covariance.hpp"
#include "qr_iteration.hpp"
#include "least_squares.hpp"
#include "doa_retrieval.hpp"
#include "mdl.hpp"

void top(top_axil_args *args, 
        hls::stream<hls::x_complex<float>> &vectorEigvalsStrm,
        hls::stream<int> &NumberSourcesStrm){
    #pragma HLS INTERFACE mode=s_axilite port=return
    #pragma HLS INTERFACE port=return mode=ap_ctrl_hs


    #pragma HLS disaggregate variable = args
    #pragma HLS interface s_axilite port = args->Delta
    #pragma HLS interface s_axilite port = args->frequency
    #pragma HLS interface s_axilite port = args->c

    #pragma HLS DATAFLOW

    //hls::stream<hls::x_complex<float>> matrixRStrm;
    //#pragma HLS STREAM variable = matrixRStrm depth = 16
//
    //welford_covariance<N>(num_snapshots, vectorXStrm, matrixRStrm);
    ////qr_iteration<N>(eigvec_iters, matrixRStrm, vectorEigvalsStrm);
    //qr_iteration<N>(eigvec_iters, matrixRStrm, vectorEigvalsStrm, matrixEigvecsStrm);
    //least_squares<N>(matrixAStrm, matrixBStrm, matrixXStrm);
    //retrieve_doas<N>(args->Delta, args->frequency, args->c, vectorPhasorsStrm, vectorDoAsStrm);
    int numberSources;
    mdl<N>(1e-6, num_snapshots, vectorEigvalsStrm, numberSources);
    NumberSourcesStrm.write(numberSources);
}