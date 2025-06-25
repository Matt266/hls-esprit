#ifndef __QR_ITERATION_HPP__
#define __QR_ITERATION_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

#include "matrix_multiply.hpp"
#include "qrf.hpp"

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
void qr_iteration (hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &vectorEigvals) {

}

//TODO:
//void qr_iteration(hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &vectorEigvals, hls::stream<hls::x_complex<float>> &matrixEigvecs);
#endif // __QR_ITERATION_HPP__