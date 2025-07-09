#include "test_evd_data.hpp"
#include "qr_iteration.hpp"
#include <hls_math.h>
#include <utils/std_complex_utils.h>

int test_eigvals (float tol) {
    
    hls::stream<hls::x_complex<float>> matrixAStrm;
    hls::stream<hls::x_complex<float>> vectorEigvalsStrm;

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            matrixAStrm.write(hls::x_complex<float>(A_real[r][c], A_imag[r][c]));
        }
    }

    qr_iteration<N, 100>(matrixAStrm, vectorEigvalsStrm);

    for(int r = 0; r < N; r++){
        hls::x_complex<float> eigval = vectorEigvalsStrm.read();

        #define print_eigval printf("%.9f %cj%.9f", eigval.real(), (eigval.imag() >= 0.0 ? '+' : '-'), fabs(eigval.imag()));

        if (abs(eigval.real() - Avals_real[r]) > tol){
            printf("\nWrong Result for Eigenvalue '%d': \n", r+1);
            print_eigval
            printf("\n");
            return 1;
        } else if (abs(eigval.imag() - Avals_imag[r]) > tol) {
            printf("\nWrong Result for Eigenvalue '%d': \n", r+1);
            print_eigval
            printf("\n");
            return 2;
        }
        if (std::isnan(eigval.real()) || std::isnan(eigval.imag())){
            printf("\nValue 'NaN' for Eigenvalue '%d': \n", r+1);
            print_eigval
            printf("\n");
            return 3;
        }
    }
    return 0;
}

//#include "utils/x_matrix_utils.hpp"

int test_eigvecs (float tol) {
    hls::x_complex<float> matrixA[N][N];
    hls::x_complex<float> matrixEigvecs[N][N];
    hls::x_complex<float> vectorEigvals[N];
    hls::x_complex<float> matrixEigvals[N][N];


    hls::stream<hls::x_complex<float>> matrixAStrm;
    hls::stream<hls::x_complex<float>> vectorEigvalsStrm;
    hls::stream<hls::x_complex<float>> matrixEigvecsStrm;

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            matrixA[r][c] = hls::x_complex<float>(A_real[r][c], A_imag[r][c]);
            matrixAStrm.write(matrixA[r][c]);
        }
    }

    qr_iteration<N, 100>(matrixAStrm, vectorEigvalsStrm, matrixEigvecsStrm);

    // validate eigvals
    for(int r = 0; r < N; r++){
        hls::x_complex<float> eigval = vectorEigvalsStrm.read();
        vectorEigvals[r] = hls::x_complex<float>(Avals_real[r], Avals_imag[r]);

        #define print_eigval printf("%.9f %cj%.9f", eigval.real(), (eigval.imag() >= 0.0 ? '+' : '-'), fabs(eigval.imag()));

        if (abs(eigval.real() - Avals_real[r]) > tol){
            printf("\nWrong Result for Eigenvalue '%d': \n", r+1);
            print_eigval
            printf("\n");
            return 1;
        } else if (abs(eigval.imag() - Avals_imag[r]) > tol) {
            printf("\nWrong Result for Eigenvalue '%d': \n", r+1);
            print_eigval
            printf("\n");
            return 2;
        }
        if (std::isnan(eigval.real()) || std::isnan(eigval.imag())){
            printf("\nValue 'NaN' for Eigenvalue '%d': \n", r+1);
            print_eigval
            printf("\n");
            return 3;
        }
    }

    for(int r = 0; r < N; r++){
        for(int c = 0; c < N; c++){
            matrixEigvecs[r][c] = matrixEigvecsStrm.read();

            if(r==c){
                matrixEigvals[r][c] = vectorEigvals[r];
            } else{
                matrixEigvals[r][c] = 0;
            }
        } 
    }


    // validate eigvecs: A*MatrixEigvecs == MatrixEigvecs*MatrixEigvals  for each element
    // LHS = A*MatrixEigvecs and RHS = MatrixEigvecs*MatrixEigvals
    hls::x_complex<float> matrixLHS[N][N];
    hls::x_complex<float> matrixRHS[N][N];
    for (int r = 0; r < N; ++r) { 
        for (int c = 0; c < N; ++c) {
            hls::x_complex<float> sum_lhs = 0.0;
            hls::x_complex<float> sum_rhs = 0.0;
            for (int k = 0; k < N; ++k) { // Dot product loop
                sum_lhs += matrixA[r][k] * matrixEigvecs[k][c];
                sum_rhs += matrixEigvecs[r][k] * matrixEigvals[k][c];
            }
            matrixLHS[r][c] = sum_lhs;
            matrixRHS[r][c] = sum_rhs;

            if(abs(matrixLHS[r][c].real() - matrixLHS[r][c].real()) > tol){
                return 4;
            } else if(abs(matrixRHS[r][c].imag() - matrixRHS[r][c].imag()) > tol){
                return 5;
            }
        }
    }

    //printf("LHS Matrix: \n");
    //xf::solver::print_matrix<N, N, hls::x_complex<float>, xf::solver::NoTranspose>(matrixLHS);
    //printf("RHS Matrix: \n");
    //xf::solver::print_matrix<N, N, hls::x_complex<float>, xf::solver::NoTranspose>(matrixRHS);

    return 0;
}

int test_evd (float tol) {
    int ret=0;
 
    ret = test_eigvals(tol);

    if (ret != 0) return ret;

    ret = test_eigvecs(tol);

    if (ret != 0) return ret+4;

    return ret;
}