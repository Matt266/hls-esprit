#include "test_doa_retrieval_data.hpp"
#include "doa_retrieval.hpp"
#include <hls_math.h>
#include <utils/std_complex_utils.h>

int test_doa_retrieval (float tol){
    hls::stream<hls::x_complex<float>> vectorPhasorsStrm;
    hls::stream<float> vectorDoAsStrm;
    float DoAs[N];

    for(int r = 0; r < N; r++){
            vectorPhasorsStrm.write(hls::x_complex<float>(phasors_real[r], phasors_imag[r]));
    }

    retrieve_doas<N>(Delta, frequency, c0, vectorPhasorsStrm, vectorDoAsStrm);

    for(int r = 0; r < N; r++){
        DoAs[r] = vectorDoAsStrm.read();
    }

    for(int r = 0; r < N; r++){
        if (abs(DoAs[r] - angles_est[r]) > tol){
            std::cout << "Wrong DoA. Got: " << std::setprecision(9) << DoAs[r] << " Expected: " << std::setprecision(9) << angles_est[r] << std::endl;
            return 1;
        }
    }

    return 0;
}