#include "test_ls_data.hpp"
#include "least_squares.hpp"
#include <hls_math.h>
#include <utils/std_complex_utils.h>

int test_ls (float tol){
    hls::stream<hls::x_complex<float>> matrixAStrm;
    hls::stream<hls::x_complex<float>> matrixBStrm;
    hls::stream<hls::x_complex<float>> matrixXStrm;
    hls::x_complex<float> matrixX[N][N];

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            matrixAStrm.write(hls::x_complex<float>(A_real[r][c], A_imag[r][c]));
            matrixBStrm.write(hls::x_complex<float>(B_real[r][c], B_imag[r][c]));
        }
    }

    least_squares<N>(matrixAStrm, matrixBStrm, matrixXStrm);

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            matrixX[r][c] = matrixXStrm.read();
        }
    }

    //#include "utils/x_matrix_utils.hpp"
    //printf("LS Debug Start\n");
    //printf("X Matrix: \n");
    //xf::solver::print_matrix<N, N, hls::x_complex<float>, xf::solver::NoTranspose>(matrixX);
    //printf("...\n");
    //printf("...\n");
    //printf("LS Debug End\n");

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            if (abs(matrixX[r][c].real() - X_real[r][c]) > tol){
                return 1;
            } else if (abs(matrixX[r][c].imag() - X_imag[r][c]) > tol) {
                return 2;
            }
        }
    }

    return 0;
}