#ifndef __MDL_HPP__
#define __MDL_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <hls_math.h>

template<int N>
inline float arithmetic_mean(const float array[N]){
    float sum = 0;
    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE II=5
        sum += array[i];
    }
    return sum/N;
}

template<int N>
inline float geometric_mean(const float array[N]){
    float product = 1;
    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE II=5
        product *= array[i];
    }
    return hls::powf(product, 1.0/N);
}

template<int N>
inline int minimum_index(const float array[N]){
    int min_idx = 0;
    for(int i = 1; i < N; i++){
    #pragma HLS UNROLL
        if(array[i] < array[min_idx]){
            min_idx = i;
        } 
    }
    return min_idx;
}

template <int N, int d>
float mdl_cost(int numberSnapshots, const float eigvals[N]){
    float noise_eigvals[N-d];
    #pragma HLS ARRAY_PARTITION variable=noise_eigvals dim=0 type=complete

    for(int i = 0; i < (N-d); i++){
    #pragma HLS UNROLL
        noise_eigvals[i] = eigvals[d+i];
    }

    float amean = arithmetic_mean<N-d>(noise_eigvals);
    float gmean = geometric_mean<N-d>(noise_eigvals);
    float L = ((N-d)*numberSnapshots) * hls::logf(amean/gmean);
    return L + 0.5*(d*(2*N-d)+1)*hls::logf(numberSnapshots);
}

// unique type for each realization of a index range. e.g.: 0, 1, 2, 3 or 0, 1, 2, 3, 4
template<int... Is>
struct index_range {};

template<int N, int... Is>
struct create_index_range_impl : create_index_range_impl<N - 1, N - 1, Is...> {};

template<int... Is>
struct create_index_range_impl<0, Is...> : index_range<Is...> {
    using type = index_range<Is...>;
};

template<int N>
using create_index_range = typename create_index_range_impl<N>::type;
 
template<int N, int... Is>
void unrolled_mdl_cost_impl(float res[N], int numberSnapshots, const float eigvals[N], index_range<Is...>) {
    (void)std::initializer_list<int>{ (res[Is] = mdl_cost<N, Is>(numberSnapshots, eigvals), 0)... };
}

template<int N>
void unrolled_mdl_cost(int numberSnapshots, const float eigvals[N], float res[N]) {
    unrolled_mdl_cost_impl<N>(res, numberSnapshots, eigvals, create_index_range<N>{});
}

template <int N>
void mdl(int numberSnapshots, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm, int& numberSources, float tol = 1e-6){
    float eigvals[N];
    #pragma HLS ARRAY_PARTITION variable=eigvals dim=0 type=complete
    float costs[N];
    #pragma HLS ARRAY_PARTITION variable=costs dim=0 type=complete

    for(int i = 0; i < N; i++){
        #pragma HLS PIPELINE
        float eigval = vectorEigvalsStrm.read().real();
        eigvals[i] = eigval > tol ? eigval : tol;
    }

    unrolled_mdl_cost<N>(numberSnapshots, eigvals, costs);
    numberSources = minimum_index<N>(costs);
}

#endif // __MDL_HPP__