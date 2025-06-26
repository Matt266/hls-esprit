#include "hls_stream.h"
#include "hls_x_complex.h"
#include "top.hpp"

#include "matrix_multiply.hpp"
#include "qrf.hpp"

/**
 * @brief Calculates the covariance matrix R with M Snapshots of the N-dimensional Snapshot vector X 
 *
 *
 * @param iters                 Number of QR Iterations
 * @param vectorEigvalsStrm     Stream of eigenvalues of A
 */
void qr_iteration (int iters, hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm) {
    // values become 'NaN' after some iterations for float
    hls::stream<hls::x_complex<float>> matrixTStrm;
    #pragma HLS STREAM variable = matrixTStrm depth = 16
    hls::stream<hls::x_complex<float>> matrixQStrm;
    #pragma HLS STREAM variable = matrixQStrm depth = 16
    hls::stream<hls::x_complex<float>> matrixRStrm;
    #pragma HLS STREAM variable = matrixRStrm depth = 16

    hls::x_complex<float> matrixT[2][N][N];
    #pragma HLS ARRAY_PARTITION variable=matrixT complete dim=2

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
            matrixTStrm.write(matrixAStrm.read());
        }
    }

    int ping = 0;
    iteration_loop: for(unsigned int i = 0; i < iters; i++){
        int pong = 1 - ping;

        xf::solver::qrf
            <false, N, N, hls::x_complex<float>, hls::x_complex<float>, my_qrf_traits>
            (matrixTStrm, matrixQStrm, matrixRStrm);

        #pragma HLS PIPELINE II=4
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
