#ifndef __ESPRIT_UTILS_HPP__
#define __ESPRIT_UTILS_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <hls_math.h>

struct default_diagonal_loading_traits{
    static constexpr float val = 1e-9;
};

template<int N, typename DIAGONAL_LOADING_TRAITS = default_diagonal_loading_traits>
void diagonal_loading(hls::stream<hls::x_complex<float>> &matrixInStrm, hls::stream<hls::x_complex<float>> &matrixOutStrm){
    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
        #pragma HLS PIPELINE
            hls::x_complex<float> val = matrixInStrm.read();
            if(r == c){
                val = val + DIAGONAL_LOADING_TRAITS::val;
            }
            matrixOutStrm.write(val);
        }
    }
}

struct default_clip_to_zero_traits{
    static constexpr float tol = 1e-9;
};

template<int N, typename CLIP_TO_ZERO_TRAITS = default_clip_to_zero_traits>
void clip_to_zero(hls::stream<hls::x_complex<float>> &vectorInStrm, hls::stream<hls::x_complex<float>> &vectorOutStrm){
    for(int r = 0; r < N; r++){
    #pragma HLS PIPELINE
        hls::x_complex<float> val = vectorInStrm.read();
        if(hls::abs(val.real()) <= CLIP_TO_ZERO_TRAITS::tol){
            val.real() = 0.0;
        }
        if(hls::abs(val.imag()) <= CLIP_TO_ZERO_TRAITS::tol){
            val.imag() = 0.0;
        }
        vectorOutStrm.write(val);
    }
}
#endif // __ESPRIT_UTILS_HPP__