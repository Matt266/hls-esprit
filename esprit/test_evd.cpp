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

    qr_iteration<N>(iters, matrixAStrm, vectorEigvalsStrm);

    for(int r = 0; r < N; r++){
        hls::x_complex<float> eigval = vectorEigvalsStrm.read();

        #define print_eigval printf("%.9f %cj%.9f", eigval.real(), (eigval.imag() >= 0.0 ? '+' : '-'), fabs(eigval.imag()));

        if (abs(eigval.real() - Avals_real[r]) > tol){
            print_eigval
            return 1;
        } else if (abs(eigval.imag() - Avals_imag[r]) > tol) {
            print_eigval
            return 2;
        }
        if (std::isnan(eigval.real()) || std::isnan(eigval.real())){
            print_eigval
            return 3;
        }
    }
    return 0;
}