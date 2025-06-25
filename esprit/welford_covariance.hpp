#ifndef __WELFORD_COVARIANCE_HPP__
#define __WELFORD_COVARIANCE_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

/**
 * @brief Calculates the covariance matrix R with M Snapshots of the N-dimensional Snapshot vector X 
 *
 * @tparam N               Length of Input vector X and number of rows and columns of output matrix R
 *
 * @param M                Number of Snapshots to use for calculation 
 * @param vectorXStrm      Stream of Input Snapshot/Data vector X
 * @param matrixRStrm      Stream of Output covariance matrix R
 */
template <int N>
void welford_covariance(int M, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm){
    hls::x_complex<float> X[N] = {0};
    hls::x_complex<float> R[N][N] = {0};
    hls::x_complex<float> mean[N] = {0};
    hls::x_complex<float> mean_next[N] = {0};
    
    accumulate_variance: for (int m=0; m<M; m++){

        // read in new data vector
        read_data_vector: for(int n=0; n<N; n++){
        #pragma HLS PIPELINE
            X[n] = vectorXStrm.read();
        }

        // calculate new mean
        calc_mean_next: for(int n=0; n<N; n++){
        #pragma HLS PIPELINE
            mean_next[n] = mean[n] + (X[n] - mean[n])/(m+1);
        }

        // update covariance using data and both means
        update_variance_row: for (int r = 0; r < N; r++){
            update_variance_col: for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
                R[r][c] = R[r][c] + (X[r]-mean[r])*hls::x_conj(X[c]-mean_next[c]);
            }
        }  

        // overwrite old with new mean
        update_mean: for(int n=0; n<N; n++){
        #pragma HLS PIPELINE
                mean[n] = mean_next[n];
        }
    }

    // normalize R and write it to stream
    output_row: for (int r = 0; r < N; r++){
        output_col: for(int c = 0; c < N; c++){
        #pragma HLS PIPELINE
            matrixRStrm.write(R[r][c]/M); 
        }
    } 
}
#endif //__WELFORD_COVARIANCE_HPP__