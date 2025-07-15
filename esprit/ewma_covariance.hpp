#ifndef __EWMA_COVARIANCE_HPP__
#define __EWMA_COVARIANCE_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <hls_math.h>

inline void div_dataflow(float numerator, float denominator, float &out){
    out = numerator/denominator;
}

inline void logf_dataflow(float in, float &out){
    out = hls::logf(in);
}
inline void expf_dataflow(float in, float &out){
    out = hls::expf(in);
}

inline void lambda_from_number_snapshots(int numberSnapshots, float &weight){
    #pragma HLS DATAFLOW
    // log(0.5) for half decay window
    constexpr float log_0_5 = -0.6931471805599453;
    float temp1;
    float temp2;
    div_dataflow(log_0_5,numberSnapshots,temp1);
    logf_dataflow(temp1, temp2);
    expf_dataflow(temp2, weight);
}

template<int N>
void ewma_update_mean(float lambda, const hls::x_complex<float> X[N], const hls::x_complex<float> old_mean[N], hls::x_complex<float> new_mean[N]){
    for(int n=0; n<N; n++){
        #pragma HLS UNROLL
        new_mean[N] = (1-lambda)*X[N] + lambda*old_mean[N];
    }
}

template<int N>
void ewma_update_cov(float lambda, const hls::x_complex<float> X[N], const hls::x_complex<float> mean[N]){
    for(int n=0; n<N; n++){
        #pragma HLS UNROLL
        new_mean[N] = (1-lambda)*X[N] + lambda*old_mean[N];
    }
}

template<int N>
void ewma_covariance(int numberSnapshots, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm){
    hls::x_complex<float> X[N] = {0};
    #pragma HLS ARRAY_PARTITION variable=X dim=0 type=complete
    hls::x_complex<float> R[N][N] = {0};
    #pragma HLS ARRAY_PARTITION variable=R dim=0 type=complete
    hls::x_complex<float> mean[N] = {0};
    #pragma HLS ARRAY_PARTITION variable=mean dim=0 type=complete
    hls::x_complex<float> mean_next[N] = {0};
    #pragma HLS ARRAY_PARTITION variable=mean_next dim=0 type=complete
    
    accumulate_variance: for (int m=0; m<numberSnapshots; m++){
        read_data_vector: for(int n=0; n<N; n++){
        #pragma HLS PIPELINE
            X[n] = vectorXStrm.read();
        }

        calc_mean_next: for(int n=0; n<N; n++){
        #pragma HLS PIPELINE
            mean_next[n] = mean[n] + (X[n] - mean[n])/(m+1);
        }

        update_variance_row: for (int r = 0; r < N; r++){
            update_variance_col: for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
                R[r][c] = R[r][c] + (X[r]-mean[r])*hls::x_conj(X[c]-mean_next[c]);
            }
        }  

        update_mean: for(int n=0; n<N; n++){
        #pragma HLS PIPELINE
                mean[n] = mean_next[n];
        }
    }

    output_row: for (int r = 0; r < N; r++){
        output_col: for(int c = 0; c < N; c++){
        #pragma HLS PIPELINE
            matrixRStrm.write(R[r][c]/numberSnapshots); 
        }
    } 
}

#endif //__EWMA_COVARIANCE_HPP__