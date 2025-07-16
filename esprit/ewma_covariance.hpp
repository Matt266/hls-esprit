#ifndef __EWMA_COVARIANCE_HPP__
#define __EWMA_COVARIANCE_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include <hls_math.h>
#include <hls_task.h>

inline void div_dataflow(float numerator, float denominator, float &out){
    out = numerator/denominator;
}

inline void logf_dataflow(float in, float &out){
    out = hls::logf(in);
}
inline void expf_dataflow(float in, float &out){
    out = hls::expf(in);
}

inline void lambda_from_number_snapshots(int numberSnapshots, float &lambda){
    #pragma HLS DATAFLOW
    // log(0.5) for half decay window
    constexpr float log_0_5 = -0.6931471805599453;
    float temp1;
    float temp2;
    div_dataflow(log_0_5,numberSnapshots,temp1);
    logf_dataflow(temp1, temp2);
    expf_dataflow(temp2, lambda);
}

inline void push_lambda_to_stream(float lambda, hls::stream<float> &lambdaStrm){
    lambdaStrm.write(lambda);
}

inline void read_lambda_from_stream(hls::stream<float> &lambdaStrm, bool &readLambdaStrm, float &lambda){
    readLambdaStrm = lambdaStrm.read_nb(lambda);
}

template<int N>
void read_snapshots(hls::stream<hls::x_complex<float>> &vectorXStrm, hls::x_complex<float> X[N]){
    for(int n = 0; n < N; n++){
    #pragma HLS PIPELINE
        X[n] = vectorXStrm.read();
    }
}

template<int N>
void ewma_update_mean(float lambda, const hls::x_complex<float> X[N], const hls::x_complex<float> old_mean[N], hls::x_complex<float> new_mean[N]){
    for(int n=0; n<N; n++){
        #pragma HLS UNROLL
        new_mean[N] = (1-lambda)*X[N] + lambda*old_mean[N];
    }
}

template<int N>
void ewma_update_cov(float lambda, const hls::x_complex<float> X[N], const hls::x_complex<float> mean[N], hls::x_complex<float> R[N][N]){
        update_variance_row: for (int r = 0; r < N; r++){
            update_variance_col: for(int c = 0; c < N; c++){
            #pragma HLS UNROLL
                R[r][c] = (1-lambda)*(X[r]-mean[r])*hls::x_conj(X[c]-mean[c]) + lambda*R[r][c];
            }
        } 
}

template<int N>
void output_cov(bool readLambdaStream, const hls::x_complex<float> R[N][N], hls::stream<hls::x_complex<float>> &matrixRStrm){
    if(readLambdaStream){
        output_row: for (int r = 0; r < N; r++){
            output_col: for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
                matrixRStrm.write(R[r][c]); 
            }
        } 
    }
}

template<int N>
void writeback_mean(const hls::x_complex<float> new_mean[N], hls::x_complex<float> old_mean[N]){
    for(int n=0; n<N; n++){
        #pragma HLS UNROLL
        old_mean[N] = new_mean[N];
    }
}

template<int N>
void ewma_update_single(hls::stream<hls::x_complex<float>> &vectorXStrm, float lambda, hls::x_complex<float> mean[N], hls::x_complex<float> mean_next[N], hls::x_complex<float> R[N][N]){
    #pragma HLS DATAFLOW
    hls::x_complex<float> X[N] = {0};
    #pragma HLS ARRAY_PARTITION variable=X dim=0 type=complete
    read_snapshots(vectorXStrm, X);
    ewma_update_mean(lambda, X, mean, mean_next);
    ewma_update_cov(lambda, X, mean, R);
}

template<int N>
void ewma_task(hls::stream<float> &lambdaStrm, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm){
    static hls::x_complex<float> R[N][N] = {0};
    #pragma HLS ARRAY_PARTITION variable=R dim=0 type=complete

    static hls::x_complex<float> mean[N] = {0};
    #pragma HLS ARRAY_PARTITION variable=mean dim=0 type=complete

    hls::x_complex<float> mean_next[N] = {0};
    #pragma HLS ARRAY_PARTITION variable=mean_next dim=0 type=complete

    bool readLambdaStream;
    float lambda;

    read_lambda_from_stream(lambdaStrm, readLambdaStream, lambda);
    ewma_update_single<N>(vectorXStrm, lambda, mean, mean_next, R);
    writeback_mean<N>(mean_next, mean);
    output_cov<N>(readLambdaStream, R, matrixRStrm);
}

// output hls_thread_local stream to a standard stream, so that task-usage doesn't bleed intto calling function
template<int N>
void localRStrmToRStrm(hls::stream<hls::x_complex<float>> &inMatrixRStrm, hls::stream<hls::x_complex<float>> &outMatrixRStrm){
    for (int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
        #pragma HLS PIPELINE
            outMatrixRStrm.write(inMatrixRStrm.read());
        }
    } 
}

template<int N>
void ewma_covariance(int numberSnapshots, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm){
    #pragma HLS DATAFLOW
    float lambda;
    hls_thread_local hls::stream<float> lambdaStrm; 
    hls_thread_local hls::stream<float> localRStrm;
    lambda_from_number_snapshots(numberSnapshots, lambda);
    push_lambda_to_stream(lambda, lambdaStrm);
    hls_thread_local hls::task t1(ewma_task<N>, lambdaStrm, vectorXStrm, matrixRStrm);
    localRStrmToRStrm<N>(localRStrm, matrixRStrm);
}

#endif //__EWMA_COVARIANCE_HPP__