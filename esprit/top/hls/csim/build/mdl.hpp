#ifndef __MDL_HPP__
#define __MDL_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <cmath>
#include <hls_math.h>

inline float arithmetic_mean(int N, float array[N]){
    float sum = 0;
    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        sum += array[N];
    }
    return sum/N;
}

inline float geometric_mean(int N, float array[N]){
    float product = 1;
    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        product *= array[N];
    }
    return hls::powf(product, 1.0/N);
}

inline int minimum_index(int N, float array[N]){
    int min_idx = 0;
    for(int i = 1; i < N; i++){
    #pragma HLS PIPELINE
        if(array[i] < array[min_idx]){
            min_idx = i;
        } 
    }
    return min_idx;
}

template <int N>
void mdl(float tol, int numberSnapshots, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm, int& numberSources){
    float eigvals[N];
    float mdl_costs[N];

    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        float eigval = vectorEigvalsStrm.read().real();
        eigvals[i] = eigval > tol ? eigval : tol;
    }

    for(int d = 0; d < N; d++){
    #pragma HLS UNROLL

        float noise_eigvals[N-d];
        for(int i = 0; i < (N-d); i++){
        #pragma HLS UNROLL
            noise_eigvals[i] = eigvals[d+i];
        }

        float amean = arithmetic_mean(N-d, noise_eigvals);
        float gmean = geometric_mean(N-d, noise_eigvals);

        float L = ((N-d)*numberSnapshots) * hls::logf(amean/gmean);
        mdl_costs[d] = L + 0.5*(d*(2*N-d)+1)*hls::logf(numberSnapshots);
    }

    numberSources = minimum_index(N, mdl_costs);
}

#endif // __MDL_HPP__