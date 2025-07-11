#ifndef __MDL_HPP__
#define __MDL_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <hls_math.h>

inline float arithmetic_mean(int N, float array[N]){
    float sum = 0;
    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        sum += array[i];
    }
    return sum/N;
}

inline float geometric_mean(int N, float array[N]){
    float product = 1;
    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        product *= array[i];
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
void mdl(int numberSnapshots, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm, int& numberSources, float tol = 1e-6){
    float eigvals[N];
    float noise_eigvals[N][N]; // only first N-d will be used. Local array 'noise_eigvals[N-d]' can't be synthesized: "he GCC/LLVM intrinsic function 'stacksave' is not supported"
    float mdl_costs[N];

    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        float eigval = vectorEigvalsStrm.read().real();
        eigvals[i] = eigval > tol ? eigval : tol;
    }

    std::cout << "MDL Cost:" << std::endl;
    for(int d = 0; d < N; d++){
    #pragma HLS UNROLL
        for(int i = 0; i < (N-d); i++){
        #pragma HLS UNROLL
            noise_eigvals[d][i] = eigvals[d+i];
        }

        float amean = arithmetic_mean(N-d, noise_eigvals[d]);
        float gmean = geometric_mean(N-d, noise_eigvals[d]);

        float L = ((N-d)*numberSnapshots) * hls::logf(amean/gmean);
        mdl_costs[d] = L + 0.5*(d*(2*N-d)+1)*hls::logf(numberSnapshots);
        std::cout << std::setw(12) << std::setprecision(9) << mdl_costs[d];
    }
    numberSources = minimum_index(N, mdl_costs);
    std::cout << std::endl;
    std::cout << "Minimum Index:" << std::endl;
    std::cout << std::setw(12) << std::setprecision(9) << numberSources << std::endl;
}

#endif // __MDL_HPP__