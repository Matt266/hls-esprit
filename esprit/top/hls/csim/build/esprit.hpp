#ifndef __ESPRIT_HPP__
#define __ESPRIT_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

#include "welford_covariance.hpp"
#include "qr_iteration.hpp"
#include "least_squares.hpp"
#include "doa_retrieval.hpp"
#include "mdl.hpp"
#include "esprit_utils.hpp"

struct esprit_args{
    float Delta; 
    float frequency;
    float c;
    int num_snapshots;
    int vec_iters;
    int val_iters;
};

inline void output_number_sources(int numberSourceIn, int& numberSourcesOut){
    numberSourcesOut = numberSourceIn;
}

template <int N>
void esprit(const esprit_args &args, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<float> &vectorDoAsStrm, int& numberSources, float clipping_tol_mdl=1e-6, float loading_val=1e-6, float clipping_tol=1e-6){
#pragma HLS DATAFLOW
    hls::stream<hls::x_complex<float>> matrixCovarianceStrm;
    #pragma HLS STREAM variable = matrixCovarianceStrm depth = N*N
    hls::stream<hls::x_complex<float>> matrixCovarianceEigvecsStrm;
    #pragma HLS STREAM variable = matrixCovarianceEigvecsStrm depth = N*N
    hls::stream<hls::x_complex<float>> vectorCovarianceEigvalsStrm;
    #pragma HLS STREAM variable = vectorCovarianceEigvalsStrm depth = N
    hls::stream<hls::x_complex<float>> matrixTempLeastSquaresAStrm;
    #pragma HLS STREAM variable = matrixTempLeastSquaresAStrm depth = (N-1)*(N-1)
    hls::stream<hls::x_complex<float>> matrixLeastSquaresBStrm;
    #pragma HLS STREAM variable = matrixLeastSquaresBStrm depth = (N-1)*(N-1)
    hls::stream<hls::x_complex<float>> matrixLeastSquaresAStrm;
    #pragma HLS STREAM variable = matrixLeastSquaresAStrm depth = (N-1)*(N-1)
    hls::stream<hls::x_complex<float>> matrixPsiStrm;
    #pragma HLS STREAM variable = matrixPsiStrm depth = (N-1)*(N-1)
    hls::stream<hls::x_complex<float>> matrixTempPhiStrm;
    #pragma HLS STREAM variable = matrixTempPhiStrm depth = (N-1)*(N-1)
    hls::stream<hls::x_complex<float>> matrixPhiStrm;
    #pragma HLS STREAM variable = matrixPhiStrm depth = (N-1)*(N-1)

    int number_sources; 

    welford_covariance<N>(args.num_snapshots, vectorXStrm, matrixCovarianceStrm);
    qr_iteration<N>(matrixCovarianceStrm, vectorCovarianceEigvalsStrm, matrixCovarianceEigvecsStrm, args.vec_iters);
    mdl<N>(args.num_snapshots, vectorCovarianceEigvalsStrm, number_sources, clipping_tol_mdl);
    partition_least_squares<N>(number_sources, matrixCovarianceEigvecsStrm, matrixTempLeastSquaresAStrm, matrixLeastSquaresBStrm);
    diagonal_loading<N-1>(matrixTempLeastSquaresAStrm, matrixLeastSquaresAStrm, loading_val);
    least_squares<N-1>(matrixLeastSquaresAStrm, matrixLeastSquaresBStrm, matrixPsiStrm);
    qr_iteration<N-1>(matrixPsiStrm, matrixTempPhiStrm, args.val_iters);
    clip_to_zero<N-1>(matrixTempPhiStrm, matrixPhiStrm, clipping_tol);
    retrieve_doas<N-1>(args.Delta, args.frequency, args.c, matrixPhiStrm, vectorDoAsStrm);
    output_number_sources(number_sources, numberSources);
}
#endif // __ESPRIT_HPP__