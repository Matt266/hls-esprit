#ifndef __QR_ITERATION_HPP__
#define __QR_ITERATION_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

#include "matrix_multiply.hpp"
#include "qrf.hpp"

/**
 * @brief Calculates the covariance matrix R with M Snapshots of the N-dimensional Snapshot vector X 
 *
 * @tparam N                    Size of Input Matrix A (NxN)
 *
 * @param iters                 Number of QR Iterations
 * @param vectorEigvalsStrm     Stream of eigenvalues of A
 */
template <int N>
void qr_iteration (int iters, hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm) {
    hls::stream<hls::x_complex<float>> matrixTStrm;
    hls::stream<hls::x_complex<float>> matrixQStrm;
    hls::stream<hls::x_complex<float>> matrixRStrm;
 
    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
            matrixTStrm.write(matrixAStrm.read());
        }
    }

    for(unsigned int i = 0; i < iters; i++){
        #pragma HLS DATAFLOW
        xf::solver::qrf
            <false, N, N, hls::x_complex<float>, hls::x_complex<float>>
            (matrixTStrm, matrixQStrm, matrixRStrm);

        xf::solver::matrixMultiply
            <xf::solver::NoTranspose, xf::solver::NoTranspose, N, N, N, N, N, N, hls::x_complex<float>, hls::x_complex<float>>
            (matrixRStrm, matrixQStrm, matrixTStrm);
    }

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
            hls::x_complex<float> val = matrixTStrm.read();
            if(r==c){
                vectorEigvalsStrm.write(val);
            }
        }
    }
}

//TODO:
//void qr_iteration(hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &vectorEigvals, hls::stream<hls::x_complex<float>> &matrixEigvecs);
#endif // __QR_ITERATION_HPP__