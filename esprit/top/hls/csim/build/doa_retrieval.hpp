#ifndef __DOA_RETRIEVAL_HPP__
#define __DOA_RETRIEVAL_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <hls_math.h>


// ULA along y-axis assumed! -> +-90° DoAs
template<int N>
void retrieve_doas(float Delta, float f, float c, hls::stream<hls::x_complex<float>> &vectorPhasorsStrm, hls::stream<float> &vectorDoAsStrm){
    const float PI =  3.14159265359;
    const float rad2deg = 180/PI;

    hls::x_complex<float> Phasors[N];
    float DoAs[N];

    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        Phasors[i] = vectorPhasorsStrm.read();
    }

    float k =  2*PI*f/c;

    for(int i = 0; i < N; i++){
        #pragma HLS UNROLL
        float angle = hls::atan2f(Phasors[i].imag(), Phasors[i].real());
        float temp = angle/(k*Delta);
        if(temp > 1){
            temp = 1;
        } else if (temp < -1) {
            temp = -1;
        }
        DoAs[i] = rad2deg*hls::asinf(temp);
    }

    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        vectorDoAsStrm.write(DoAs[i]);
    }
}

#endif // __DOA_RETRIEVAL_HPP__