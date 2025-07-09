#ifndef __ESPRIT_UTILS_HPP__
#define __ESPRIT_UTILS_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <hls_math.h>

template<int N>
void diagonal_loading(hls::stream<hls::x_complex<float>> &matrixInStrm, hls::stream<hls::x_complex<float>> &matrixOutStrm, float loading_val=1e-9){
    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
        #pragma HLS PIPELINE
            hls::x_complex<float> val = matrixInStrm.read();
            if(r == c){
                val = val + loading_val;
            }
            matrixOutStrm.write(val);
        }
    }
}


// partitions the eigenvector matrix of the covariance matrix into the eigenvector matrices for 
// maximum overlapping subarrays of a ULA. Example for 4 element ULA below:
// Array:                   x   x   x   x
// Subarray x (matrixA):    x   x   x   -
// Subarray y (matrixB):    -   x   x   x
template<int N>
void partition_least_squares(int numberSources, hls::stream<hls::x_complex<float>> &matrixEigvecsStrm, hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &matrixBStrm){
    hls::x_complex<float> matrixEigvecs[N][N];
    hls::x_complex<float> matrixA[N-1][N-1];
    hls::x_complex<float> matrixB[N-1][N-1];
    
    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
        #pragma HLS PIPELINE
            matrixEigvecs[r][c] = matrixEigvecsStrm.read();
        }
    }

    for(int r = 0; r < N-1; r++){
        for(int c = 0; c < N-1; c++){
        #pragma HLS PIPELINE
            hls::x_complex<float> valA;
            hls::x_complex<float> valB;

            if(c <= numberSources){
                valA = matrixEigvecs[r][c];
                valB = matrixEigvecs[r+1][c];
            } else {
                valA = 0;
                valB = 0;
            }

            matrixA[r][c] = valA;
            matrixB[r][c] = valB;
        }
    } 


    for(int r = 0; r < N-1; r++){
        for(int c = 0; c < N-1; c++){
        #pragma HLS PIPELINE
            matrixAStrm.write(matrixA[r][c]);
            matrixBStrm.write(matrixB[r][c]);
        }
    }
}

template<int N>
void clip_to_zero(hls::stream<hls::x_complex<float>> &vectorInStrm, hls::stream<hls::x_complex<float>> &vectorOutStrm, float tol=1e-9){
    for(int r = 0; r < N; r++){
    #pragma HLS PIPELINE
        hls::x_complex<float> val = vectorInStrm.read();
        if(hls::abs(val.real()) <= tol){
            val.real() = 0.0;
        }
        if(hls::abs(val.imag()) <= tol){
            val.imag() = 0.0;
        }
        vectorOutStrm.write(val);
    }
}
#endif // __ESPRIT_UTILS_HPP__