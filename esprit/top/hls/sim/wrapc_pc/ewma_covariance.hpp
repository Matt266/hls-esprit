#ifndef __EWMA_COVARIANCE_HPP__
#define __EWMA_COVARIANCE_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <hls_math.h>
#include <hls_task.h>

inline void lambda_from_number_snapshots(int numberSnapshots, hls::stream<float> &lambdaStrm){
    // log(0.5) for half decay window
    const float log_0_5 = -0.6931471805599453;
    float lambda = hls::expf(hls::logf(log_0_5/numberSnapshots));
    lambdaStrm.write(lambda);
}

template<int N>
void ewma_update_single(hls::stream<hls::x_complex<float>> &vectorXStrm, float lambda, hls::x_complex<float> mean[N], hls::x_complex<float> mean_next[N], hls::x_complex<float> R[N][N]){
    hls::x_complex<float> X[N] = {0};

    #pragma HLS ARRAY_PARTITION variable=X dim=0 type=complete
    for(int n = 0; n < N; n++){
        #pragma HLS PIPELINE
        X[n] = vectorXStrm.read();
    }

    for(int n=0; n<N; n++){
        #pragma HLS PIPELINE
        mean_next[n] = hls::x_complex<float>(1-lambda)*X[n] + hls::x_complex<float>(lambda)*mean[n];
    }

    for (int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
        #pragma HLS PIPELINE
            R[r][c] = hls::x_complex<float>(1-lambda)*(X[r]-mean_next[r])*hls::x_conj(X[c]-mean_next[c]) + hls::x_complex<float>(lambda)*R[r][c];
        }
    }
}

template<int N>
void ewma_task(hls::stream<float> &lambdaStrm, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm){
    static hls::x_complex<float> R[N][N] = {0};
    #pragma HLS ARRAY_PARTITION variable=R dim=0 type=complete

    static hls::x_complex<float> mean[N] = {0};
    #pragma HLS ARRAY_PARTITION variable=mean dim=0 type=complete

    static hls::x_complex<float> mean_next[N] = {0};
    #pragma HLS ARRAY_PARTITION variable=mean_next dim=0 type=complete

    bool readLambdaStream;
    float lambda;

    readLambdaStream = lambdaStrm.read_nb(lambda);

    ewma_update_single<N>(vectorXStrm, lambda, mean, mean_next, R);

    for(int n=0; n<N; n++){
    #pragma HLS UNROLL
        mean[n] = mean_next[n];
    }

    if(readLambdaStream){
        for (int r = 0; r < N; r++){
            for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
                matrixRStrm.write(R[r][c]);
            }
        } 
    }
}

// output hls_thread_local stream to a standard stream, so that task-usage doesn't bleed intto calling function
template<int N>
void output_rstrm(hls::stream<hls::x_complex<float>> &inMatrixRStrm, hls::stream<hls::x_complex<float>> &outMatrixRStrm){
    for (int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
        #pragma HLS PIPELINE
            outMatrixRStrm.write(inMatrixRStrm.read());
        }
    } 
}


// each typename identifies a unique task region at compile time
template<int N, typename>
void ewma_covariance(int numberSnapshots, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm){
    #pragma HLS DATAFLOW
    hls_thread_local hls::stream<float> lambdaStrm;
    hls_thread_local  hls::stream<hls::x_complex<float>> localRStrm;
    lambda_from_number_snapshots(numberSnapshots, lambdaStrm);
    hls_thread_local hls::task t1(ewma_task<N>, lambdaStrm, vectorXStrm, localRStrm);
    output_rstrm<N>(localRStrm, matrixRStrm);
}

#endif //__EWMA_COVARIANCE_HPP__