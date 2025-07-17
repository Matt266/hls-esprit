#ifndef __LEAST_SQUARES_HPP__
#define __LEAST_SQUARES_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"
#include "matrix_multiply.hpp"
#include "qr_inverse.hpp"

/*
 * Least Squares solution for ESPRIT with padding
 * and ULA with subarrays with maximum overlap:
 * ==> least squares Ex (A) * Psi (X) = Ey (B)
 * Ex and Ey are padded and therefore square matrices
 * of size (N-1)x(N-1) for an ULA of N elements
 *
 * qr_inverse.hpp only supports square matrices,
 * which in my case is fine as Ex and Ey are square.
 * ==> least squares will only be implemented for
 *     square A, X, and B of same size NxN
*/

template<int N>
struct my_least_squares_mmul_traits{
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

/**
 * @brief Calculates the least squares solution of AX=B
 *
 * @tparam N              Size of Square Matrices A, X and B 
 * @param matrixAStrm     Matrix A Input Stream
 * @param matrixBStrm     Matrix B Input Stream
 * @param matrixXStrm     Matrix X Output Stream
 */

template <int N>
void least_squares(hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &matrixBStrm, hls::stream<hls::x_complex<float>> &matrixXStrm){
    #pragma HLS DATAFLOW

    hls::stream<hls::x_complex<float>> matrixInverseAStrm;
    #pragma HLS STREAM variable = matrixInverseAStrm depth = N*N

    int A_singular_unused;

        // inv(A) = R^-1 * Q^H with Q,R = qr(A)
        xf::solver::qrInverse<N, hls::x_complex<float>, hls::x_complex<float>>(matrixAStrm, matrixInverseAStrm, A_singular_unused);

        // X = inv(A)*B
        xf::solver::matrixMultiply
        <xf::solver::NoTranspose, xf::solver::NoTranspose, N, N, N, N, N, N, hls::x_complex<float>, hls::x_complex<float>, my_least_squares_mmul_traits<N>>
        (matrixInverseAStrm, matrixBStrm, matrixXStrm);
}

#endif // __LEAST_SQUARES_HPP__