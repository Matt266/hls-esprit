#include "qr_iteration.hpp"
#include "test_evd_data.hpp"

hls::stream<hls::x_complex<float>> matrixAStrm;
hls::stream<hls::x_complex<float>> vectorEigvalsStrm;

int test_evd (float tol=1e-6) {
    int ret = 0;

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            matrixAStrm.write(hls::x_complex<float>(A_real[r][c], A_imag[r][c]));
        }
    }

   qr_iteration<N>(300, matrixAStrm, vectorEigvalsStrm);


    for(int r = 0; r < N; r++){
       hls::x_complex<float> eigval = vectorEigvalsStrm.read();
        if (abs(eigval.real() - Avals_real[r]) > tol){
            ret = 1;
        } else if (abs(eigval.imag() - Avals_real[r]) > tol) {
            ret = 2;
        }
    }
    return ret;
}