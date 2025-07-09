#ifndef __WELFORD_COVARIANCE_HPP__
#define __WELFORD_COVARIANCE_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

template<int N>
void welford_covariance(int numberSnapshots, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm){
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

#endif //__WELFORD_COVARIANCE_HPP__