#ifndef __QR_ITERATION_HPP__
#define __QR_ITERATION_HPP__

#include "hls_stream.h"
#include "hls_x_complex.h"

void qr_iteration (int iters, hls::stream<hls::x_complex<float>> &matrixAStrm, hls::stream<hls::x_complex<float>> &vectorEigvalsStrm);

#endif // __QR_ITERATION_HPP__