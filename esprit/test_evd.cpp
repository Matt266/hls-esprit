#include "test_evd_data.hpp"
#include "qr_iteration.hpp"

int test_evd (int iters, float tol) {
    
    hls::stream<hls::x_complex<float>> matrixAStrm;
    hls::stream<hls::x_complex<float>> vectorEigvalsStrm;

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            matrixAStrm.write(hls::x_complex<double>(A_real[r][c], A_imag[r][c]));
        }
    }

    qr_iteration(iters, matrixAStrm, vectorEigvalsStrm);

    for(int r = 0; r < N; r++){
        hls::x_complex<float> eigval = vectorEigvalsStrm.read();

        //printf("%.6f %cj%.6f", eigval.real(), (eigval.imag() >= 0.0 ? '+' : '-'), fabs(eigval.imag()));

        if (abs(eigval.real() - Avals_real[r]) > tol){
            return 1;
        } else if (abs(eigval.imag() - Avals_imag[r]) > tol) {
            return 2;
        }
        if (std::isnan(eigval.real()) || std::isnan(eigval.real())){
            return 3;
        }
    }
    return 0;
}