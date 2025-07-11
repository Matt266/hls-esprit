#include "test_esprit_data.hpp"
#include "esprit.hpp"
#include <hls_math.h>
#include <utils/std_complex_utils.h>


esprit_args args = {
    .Delta = Delta, 
    .frequency = frequency, 
    .c=c0, 
    .num_snapshots = numberSnapshots,
    .vec_iters = vec_iters,
    .val_iters = val_iters,
};

int test_esprit_single(float tol, const float X_real[N][numberSnapshots], const float X_imag[N][numberSnapshots], const float DoAs[N-1], int test_case){
    hls::stream<hls::x_complex<float>> vectorXStrm;
    hls::stream<float> vectorDoAsStrm;
    float vectorDoAs[N-1];
    int numberSources;

    // snapshots arrive one column at a time -> inner loop is rows
    for(int c = 0; c < numberSnapshots; c++){
        for(int r = 0; r < N; r++){
            vectorXStrm.write(hls::x_complex<float>(X_real[r][c], X_imag[r][c]));
        }
    }

    esprit<N>(args, vectorXStrm, vectorDoAsStrm, numberSources);

    int ret = 0; 

    for(int r = 0; r < (N-1); r++){
        vectorDoAs[r] = vectorDoAsStrm.read();
        if(abs(vectorDoAs[r] - DoAs[r]) > tol){
            //std::cout << "ESPRIT Test '" << test_case << "' Failed!" << std::endl;
            //std::cout << "Expected: " << DoAs[r] << std::endl;
            //std::cout << "Got:      " << vectorDoAs[r] << std::endl;
            ret = 1;
        }
    }

    std::cout << "ESPRIT Test '" << test_case << "' Debug" << std::endl;
    std::cout << "Expected Values" << std::endl;
    for(int r = 0; r < (N-1); r++){
        std::cout << std::setw(12) << std::setprecision(9) << DoAs[r];
    }
    std::cout << std::endl;
    std::cout << "Got Values" << std::endl;
    for(int r = 0; r < (N-1); r++){
        std::cout << std::setw(12) << std::setprecision(9) << vectorDoAs[r];
    }
    std::cout << std::endl;
    std::cout << "Estimated Number Sources: " << std::endl;
    std::cout << std::setw(12) << std::setprecision(9) << numberSources << std::endl;
    
    return ret;
}

int test_esprit (float tol){
    int ret=0;
 
    ret = test_esprit_single(tol, X0_real, X0_imag, DoAs_est0, 0);
    if (ret != 0) return 1;

    ret = test_esprit_single(tol, X1_real, X1_imag, DoAs_est1, 1);
    if (ret != 0) return 2;

    ret = test_esprit_single(tol, X2_real, X2_imag, DoAs_est2, 2);
    if (ret != 0) return 3;

    ret = test_esprit_single(tol, X3_real, X3_imag, DoAs_est3, 3);
    //if (ret != 0) return 4;

    ret = test_esprit_single(tol, X4_real, X4_imag, DoAs_est4, 4);
    //if (ret != 0) return 5;

    return ret;
}