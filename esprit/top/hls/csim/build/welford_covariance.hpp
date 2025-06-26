#ifndef __WELFORD_COVARIANCE_HPP__
#define __WELFORD_COVARIANCE_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

void welford_covariance(int M, hls::stream<hls::x_complex<float>> &vectorXStrm, hls::stream<hls::x_complex<float>> &matrixRStrm);

#endif //__WELFORD_COVARIANCE_HPP__