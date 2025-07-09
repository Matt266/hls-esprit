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
};

template <int N, int vec_iters=180, int val_iters=180>
void esprit(const esprit_args &args, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<float> &vectorDoAsStrm, int& numberSources, float loading_val=1e-9, float clipping_tol=1e-9){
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

    #define print_eigval printf("    %.12f %cj%.12f\n", eigval.real(), (eigval.imag() >= 0.0 ? '+' : '-'), fabs(eigval.imag()));

    welford_covariance<N>(args.num_snapshots, vectorXStrm, matrixCovarianceStrm);
    qr_iteration<N, vec_iters>(matrixCovarianceStrm, vectorCovarianceEigvalsStrm, matrixCovarianceEigvecsStrm);

    printf("ESPRIT Covariance Eigvals\n");
    for(int r = 0; r < N; r++){
        hls::x_complex<float> eigval = vectorCovarianceEigvalsStrm.read();
        print_eigval
        vectorCovarianceEigvalsStrm.write(eigval);
    }

    mdl<N>(args.num_snapshots, vectorCovarianceEigvalsStrm, number_sources);
    partition_least_squares<N>(number_sources, matrixCovarianceEigvecsStrm, matrixTempLeastSquaresAStrm, matrixLeastSquaresBStrm);
    diagonal_loading<N-1>(matrixTempLeastSquaresAStrm, matrixLeastSquaresAStrm, loading_val);
    least_squares<N-1>(matrixLeastSquaresAStrm, matrixLeastSquaresBStrm, matrixPsiStrm);
    qr_iteration<N-1, val_iters>(matrixPsiStrm, matrixTempPhiStrm);

    printf("ESPRIT Psi Eigvals\n");
    for(int r = 0; r < N-1; r++){
        hls::x_complex<float> eigval = matrixTempPhiStrm.read();
        print_eigval
        matrixTempPhiStrm.write(eigval);
    }

    clip_to_zero<N-1>(matrixTempPhiStrm, matrixPhiStrm, clipping_tol);
    retrieve_doas<N-1>(args.Delta, args.frequency, args.c, matrixPhiStrm, vectorDoAsStrm);
    numberSources = number_sources;
}

#endif // __ESPRIT_HPP__