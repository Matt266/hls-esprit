#include "test_doa_retrieval_data.hpp"
#include "doa_retrieval.hpp"
#include <hls_math.h>
#include <utils/std_complex_utils.h>

//#include "utils/x_matrix_utils.hpp"

int test_doa_retrieval (float tol){
    hls::stream<hls::x_complex<float>> vectorPhasorsStrm;
    hls::stream<float> vectorDoAsStrm;
    float DoAs[N][1];

    for(int r = 0; r < N; r++){
            vectorPhasorsStrm.write(hls::x_complex<float>(phasors_real[r], phasors_imag[r]));
    }

    retrieve_doas<N>(Delta, frequency, c0, vectorPhasorsStrm, vectorDoAsStrm);

    for(int r = 0; r < N; r++){
        DoAs[r][0] = vectorDoAsStrm.read();
    }

    //printf("DoA Retrieval Debug Start\n");
    //printf("DoAs: \n");
    //xf::solver::print_matrix<N, 1, float, xf::solver::NoTranspose>(DoAs);
    //printf("...\n");
    //printf("...\n");
    //printf("DoA Retrieval Debug End\n");

    for(int r = 0; r < N; r++){
        if (abs(DoAs[r][0] - angles_est[r]) > tol){
            return 1;
        }
    }

    return 0;
}