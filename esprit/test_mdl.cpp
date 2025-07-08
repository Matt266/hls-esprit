#include "test_mdl_data.hpp"
#include "mdl.hpp"
#include <cstdio>
#include <hls_math.h>
#include <utils/std_complex_utils.h>

int test_mdl (void){
    hls::stream<hls::x_complex<float>> vectorEigvals3Strm;
    hls::stream<hls::x_complex<float>> vectorEigvals2Strm;
    hls::stream<hls::x_complex<float>> vectorEigvals1Strm;
    hls::x_complex<float> matrixX[N][N];

    for(int r = 0; r < N; r++){
            vectorEigvals3Strm.write(hls::x_complex<float>(eigvals_3_sources_real[r], eigvals_3_sources_real[r]));
            vectorEigvals2Strm.write(hls::x_complex<float>(eigvals_3_sources_real[r], eigvals_3_sources_real[r]));
            vectorEigvals1Strm.write(hls::x_complex<float>(eigvals_1_sources_real[r], eigvals_1_sources_real[r]));
    }

    float tol = 1e-6;
    int estimate_3, estimate_2, estimate_1;
    mdl<N>(tol, numberSnapshots, vectorEigvals3Strm, estimate_3);
    mdl<N>(tol, numberSnapshots, vectorEigvals2Strm, estimate_2);
    mdl<N>(tol, numberSnapshots, vectorEigvals1Strm, estimate_1);

    if(estimate_3 != mdl_3_sources){
        printf("Wrong MDL Estimate for 3 sources. Got: '%d'\n", estimate_3);
        return 3;
    }

    if(estimate_2 != mdl_2_sources){
        printf("Wrong MDL Estimate for 2 sources. Got: '%d'\n", estimate_2);
        return 2;
    }

    if(estimate_1 != mdl_1_sources){
        printf("Wrong MDL Estimate for 1 source. Got: '%d'\n", estimate_1);
        return 1;
    }

    return 0;
}