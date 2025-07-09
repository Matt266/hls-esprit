#ifndef __QR_ITERATION_HPP__
#define __QR_ITERATION_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include "matrix_multiply.hpp"
#include "qrf.hpp"
#include "utils/x_matrix_utils.hpp"

template<int N>
struct my_qr_iteration_qrf_traits {
    static const int ARCH = 1;        // Select implementation. 0=Basic. 1=Lower latency/thoughput architecture.
    static const int CALC_ROT_II = 1; // Specify the rotation calculation loop target II of the QRF_ALT architecture(1)
    static const int UPDATE_II = 4;   // Specify the pipelining target for the Q & R update loops
    static const int UNROLL_FACTOR = 1; // Specify the unrolling factor for Q & R update loops of the QRF_ALT architecture(1)
};

template<int N>
struct my_qr_iteration_mmul_traits{
    static const int RowsATrans = N;
    static const int ColsATrans = N;
    static const int RowsBTrans = N;
    static const int ColsBTrans = N;
    static const int B_UNROLL_DIM = 2; // Determine B input unroll dimension for matrixMultiply_ADD_ALT 1&2 architectures
    static const int A_FULL_UNROLL_DIM = 2; // Determine A input unroll dimension for matrixMultiplyAddTree
                                            // and matrixMultiplyFull architectures
    static const int B_FULL_UNROLL_DIM = 1; // Determine B input unroll dimension for matrixMultiplyAddTree
                                            // and matrixMultiplyFull architectures
    typedef hls::x_complex<float> INPUT_T;
    typedef typename hls::x_traits<hls::x_complex<float>, hls::x_complex<float>>::MULT_T MULT_T;
    typedef typename hls::x_traits_d<hls::x_complex<float>, ColsATrans>::ACCUM_T ACCUM_T;
    static const int ARCH = 3;          // Select implementation:
                                        // 0: matrixMultiplyDefault
                                        // 1: matrixMultiplyAlt1
                                        // 2: matrixMultiplyAlt2
                                        // 3: matrixMultiplyAddTree
                                        // 4: matrixMultiplyFull
    static const int INNER_II = 1;      // Specify the pipelining target for the inner loop
    static const int UNROLL_FACTOR = 16; // Specify the inner loop unrolling factor
};

template<int N>
void qr_single_iteration (hls::stream<hls::x_complex<float>> &matrixTinStrm, hls::stream<hls::x_complex<float>> &matrixToutStrm){
    #pragma HLS DATAFLOW

    hls::stream<hls::x_complex<float>> matrixQStrm;
    #pragma HLS STREAM variable = matrixQStrm depth = N*N
    hls::stream<hls::x_complex<float>> matrixRStrm;
    #pragma HLS STREAM variable = matrixRStrm depth = N*N

    xf::solver::qrf
        <false, N, N, hls::x_complex<float>, hls::x_complex<float>, my_qr_iteration_qrf_traits<N>>
        (matrixTinStrm, matrixQStrm, matrixRStrm);
            
    xf::solver::matrixMultiply
        <xf::solver::NoTranspose, xf::solver::NoTranspose, N, N, N, N, N, N, hls::x_complex<float>, hls::x_complex<float>, my_qr_iteration_mmul_traits<N>>
        (matrixRStrm, matrixQStrm, matrixToutStrm);
}

/**
 * @brief Calculates the covariance matrix R with M Snapshots of the N-dimensional Snapshot vector X 
 *
 *
 * @param iters                 Number of QR Iterations
 * @param vectorEigvalsStrm     Stream of eigenvalues of A
 */

template<int N, int iters=180>
void qr_iteration (hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm) {
    // values become 'NaN' after some iterations for float
    hls::stream<hls::x_complex<float>> matrixTinStrm;
    #pragma HLS STREAM variable = matrixTinStrm depth = N*N
    hls::stream<hls::x_complex<float>> matrixToutStrm;
    #pragma HLS STREAM variable = matrixToutStrm depth = N*N


    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE            
            matrixTinStrm.write(matrixAStrm.read());            
        }
    }

    iteration_loop: for(unsigned int i = 0; i < iters; i++){
        qr_single_iteration<N>(matrixTinStrm, matrixToutStrm);

        for(int r = 0; r < N; r++){
            for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE           
            matrixTinStrm.write(matrixToutStrm.read());            
            }
        }
    }

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
            hls::x_complex<float> val = matrixTinStrm.read();
            if(r==c){
                vectorEigvalsStrm.write(val);
            }
        }
    }
}


template<int N>
void copy_matrxStrm(hls::stream<hls::x_complex<float>> &matrixInStrm, hls::stream<hls::x_complex<float>> &matrixOut1Strm, hls::stream<hls::x_complex<float>> &matrixOut2Strm){
    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE           
            hls::x_complex<float> val = matrixInStrm.read();
            matrixOut1Strm.write(val); 
            matrixOut2Strm.write(val);  
        }
    }
}


template<int N>
void qr_single_iteration(hls::stream<hls::x_complex<float>> &matrixTinStrm, hls::stream<hls::x_complex<float>> &matrixToutStrm, hls::stream<hls::x_complex<float>> &matrixUinStrm,  hls::stream<hls::x_complex<float>> &matrixUoutStrm){
    #pragma HLS DATAFLOW

    hls::stream<hls::x_complex<float>> matrixQStrm1;
    #pragma HLS STREAM variable = matrixQStrm1 depth = N*N
    hls::stream<hls::x_complex<float>> matrixQStrm2;
    #pragma HLS STREAM variable = matrixQStrm2 depth = N*N
    hls::stream<hls::x_complex<float>> matrixQStrm3;
    #pragma HLS STREAM variable = matrixQStrm3 depth = N*N
    hls::stream<hls::x_complex<float>> matrixRStrm;
    #pragma HLS STREAM variable = matrixRStrm depth = N*N

    xf::solver::qrf
        <false, N, N, hls::x_complex<float>, hls::x_complex<float>, my_qr_iteration_qrf_traits<N>>
        (matrixTinStrm, matrixQStrm1, matrixRStrm);

    //printf("Q Matrix:\n");
    //for(int r = 0; r < N; r++){
    //    printf("    ");
    //    for(int c = 0; c < N; c++){
    //        hls::x_complex<float> val = matrixQStrm1.read();
    //        matrixQStrm1.write(val);
    //        printf("  %.24f", val);
    //    }
    //    printf("\n");
    //}

    //printf("R Matrix:\n");
    //for(int r = 0; r < N; r++){
    //    printf("    ");
    //    for(int c = 0; c < N; c++){
    //        hls::x_complex<float> val = matrixRStrm.read();
    //        matrixRStrm.write(val);
    //        printf("  %.24f", val);
    //    }
    //    printf("\n");
    //}

    // split the one output FIFOs into two identical
    copy_matrxStrm<N>(matrixQStrm1, matrixQStrm2, matrixQStrm3);
            
    // T = R*Q for next iteration
    xf::solver::matrixMultiply
        <xf::solver::NoTranspose, xf::solver::NoTranspose, N, N, N, N, N, N, hls::x_complex<float>, hls::x_complex<float>, my_qr_iteration_mmul_traits<N>>
        (matrixRStrm, matrixQStrm2, matrixToutStrm);

    // U = U*Q for accumulating eigenvectors
    xf::solver::matrixMultiply
        <xf::solver::NoTranspose, xf::solver::NoTranspose, N, N, N, N, N, N, hls::x_complex<float>, hls::x_complex<float>, my_qr_iteration_mmul_traits<N>>
        (matrixUinStrm, matrixQStrm3, matrixUoutStrm);
}

/**
 * @brief Calculates the covariance matrix R with M Snapshots of the N-dimensional Snapshot vector X 
 *
 *
 * @param iters                 Number of QR Iterations
 * @param vectorEigvalsStrm     Stream of eigenvalues of A
 * @param vectorEigvecsStrm     Stream of eigenvectors of A
 */
 
template<int N, int iters=180>
void qr_iteration(hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm, hls::stream<hls::x_complex<float>> &matrixEigvecsStrm){
    // values become 'NaN' after some iterations for float
    hls::stream<hls::x_complex<float>> matrixTinStrm;
    #pragma HLS STREAM variable = matrixTinStrm depth = N*N
    hls::stream<hls::x_complex<float>> matrixToutStrm;
    #pragma HLS STREAM variable = matrixToutStrm depth = N*N
    hls::stream<hls::x_complex<float>> matrixUinStrm;
    #pragma HLS STREAM variable = matrixUinStrm depth = N*N
    hls::stream<hls::x_complex<float>> matrixUoutStrm;
    #pragma HLS STREAM variable = matrixUoutStrm depth = N*N

    // Initialize Uin with identity matrix
    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
            if(r==c){         
            matrixUinStrm.write(1);   
            } else {
            matrixUinStrm.write(0);
            }  
        }
    }

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE            
            matrixTinStrm.write(matrixAStrm.read());            
        }
    }

    iteration_loop: for(unsigned int i = 0; i < iters; i++){
        //printf("\nDebug QR Iteration iter='%d'\n", i);
        qr_single_iteration<N>(matrixTinStrm, matrixToutStrm, matrixUinStrm, matrixUoutStrm);

        for(int r = 0; r < N; r++){
            for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE           
            matrixTinStrm.write(matrixToutStrm.read());
            matrixUinStrm.write(matrixUoutStrm.read());            
            }
        }
    }

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            #pragma HLS PIPELINE
            hls::x_complex<float> val_eigval = matrixTinStrm.read();
            hls::x_complex<float> val_eigvec = matrixUinStrm.read();

            matrixEigvecsStrm.write(val_eigvec);

            if(r==c){
                vectorEigvalsStrm.write(val_eigval);
            }
        }
    }
}

#endif // __QR_ITERATION_HPP__