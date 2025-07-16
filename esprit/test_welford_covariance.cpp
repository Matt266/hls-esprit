#include "test_welford_covariance_data.hpp"
#include "welford_covariance.hpp"

int test_welford_covariance (float tol) {
    hls::stream<hls::x_complex<float>> vectorXStrm;
    hls::stream<hls::x_complex<float>> matrixRStrm;

    // only single column of NxM Data Matrix is available at a time --> push column after column
    for(int m=0; m<M; m++){
        // push each element from each row in current column 
        for(int n=0; n<N; n++){
            vectorXStrm.write(hls::x_complex<float>(X_real[n][m], X_imag[n][m]));
        }
    }

    welford_covariance<N>(M, vectorXStrm, matrixRStrm);

    for (int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            hls::x_complex<float> R_rc = matrixRStrm.read();
            if (abs(R_rc.real() - R_real[r][c]) > tol){
                return 1;
            } else if (abs(R_rc.imag() - R_imag[r][c]) > tol) {
                return 2;
            }
        }
    } 

    return 0;
}