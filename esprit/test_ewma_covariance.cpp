#include "test_ewma_covariance_data.hpp"
#include "ewma_covariance.hpp"

int test_ewma_covariance (float tol) {
    hls::stream<hls::x_complex<float>> vectorXStrm;
    hls::stream<hls::x_complex<float>> matrixRStrm;
    
    // only single column of NxM Data Matrix is available at a time --> push column after column
    for(int m=0; m<M; m++){
        // push each element from each row in current column 
        for(int n=0; n<N; n++){
            vectorXStrm.write(hls::x_complex<float>(X_real[n][m], X_imag[n][m]));
        }
    }

    ewma_covariance<N, class c1>(M, vectorXStrm, matrixRStrm);
    
    for (int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            hls::x_complex<float> R_rc = matrixRStrm.read();
            std::cout << std::setw(12) << std::setprecision(9) << R_rc.real();
            if (abs(R_rc.real() - R_real[r][c]) > tol){
                return 1;
            } else if (abs(R_rc.imag() - R_imag[r][c]) > tol) {
                return 2;
            }
        }
        std::cout << std::endl;
    } 

    return 0;
}