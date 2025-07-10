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

int test_esprit_single(float tol, const float X_real[N][numberSnapshots], const float X_imag[N][numberSnapshots], int test_case){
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
    printf("ESPRIT Debug Test %d\n", test_case);
    esprit<N>(args, vectorXStrm, vectorDoAsStrm, numberSources);

    printf("DoAs Vector: \n");
    for(int r = 0; r < (N-1); r++){
        vectorDoAs[r] = vectorDoAsStrm.read();
        printf("    %.12f\n", vectorDoAs[r]);
    }
    printf("Number Sources: %d\n", numberSources);
    printf("...\n");
    printf("...\n");
    printf("ESPRIT Debug End\n");

    

    return 0;
}

int test_esprit (float tol){
    int ret=0;
 
    ret = test_esprit_single(tol, X0_real, X0_imag, 0);
    if (ret != 0) return 1;

    ret = test_esprit_single(tol, X1_real, X1_imag, 1);
    if (ret != 0) return 2;

    ret = test_esprit_single(tol, X2_real, X2_imag, 2);
    if (ret != 0) return 3;

    ret = test_esprit_single(tol, X3_real, X3_imag, 3);
    if (ret != 0) return 4;

    ret = test_esprit_single(tol, X4_real, X4_imag, 4);
    if (ret != 0) return 5;

    return ret;
}