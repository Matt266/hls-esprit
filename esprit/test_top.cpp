#include "test_top_data.hpp"
#include "top.hpp"
#include <hls_math.h>
#include <utils/std_complex_utils.h>

#include <stdexcept>
#include <algorithm>

struct top_package{
    float DoAs[N-1];
    int numberSources;
    bool last[N];
};

struct top_axis_package{
    top_package sub_pkg[axis_packet_size];
};

top_package pop_top_package(hls::stream<out_pkt_t> &Strm){
    top_package pkg;

    for(int i = 0; i < N; i++){
        union {
            int ival;
            float fval;
        } data;

        out_pkt_t val = Strm.read();

        data.ival = val.data;
        if (i == 0) {
            pkg.numberSources = data.ival;
        } else {
            pkg.DoAs[i-1] = data.fval;
        }

        pkg.last[i] = val.last[0];
        if ((i < N-1) && (val.last[0] != false)) {
            std::cout << ("TLAST Was Asserted Within A DoA Package") << std::endl;
            throw std::exception();
        }
    }
    return pkg;
}

top_axis_package pop_top_axis_package(hls::stream<out_pkt_t> &Strm){
    top_axis_package pkg;

    for(int i = 0; i < axis_packet_size; i++){
        pkg.sub_pkg[i] = pop_top_package(Strm);
    }

    for(int i = 0; i < axis_packet_size; i++){
        for(int j = 0; j < N; j++){
            if ((i == axis_packet_size-1) && (j == N-1)){
                if(!pkg.sub_pkg[i].last[j]){
                    std::cout << ("TLAST Was Not Asserted At Last Data Word") << std::endl;
                    throw std::exception();
                }
            } else{
                if(pkg.sub_pkg[i].last[j]){
                    std::cout << ("TLAST Was Asserted Before The Last Data In An AXIS Package") << std::endl;
                    throw std::exception();
                }
            }
        }
    }

    return pkg;
}

int validate_top_output(const top_package &pkg, const float (&expectedDoAs)[N-1], float expectedNumberSources, int test_case, float tol){

    int ret = 0;
    float expDoAs[N-1];
    float pkgDoAs[N-1];
    std::copy(std::begin(expectedDoAs), std::end(expectedDoAs), std::begin(expDoAs));
    std::copy(std::begin(pkg.DoAs), std::end(pkg.DoAs), std::begin(pkgDoAs));

    std::sort(std::begin(pkgDoAs), std::end(pkgDoAs));
    std::sort(std::begin(expDoAs), std::end(expDoAs));
    for(int r = 0; r < (N-1); r++){
        if(abs(pkgDoAs[r] - expDoAs[r]) > tol){
            ret = r+1;
        }
    }

    if(pkg.numberSources != expectedNumberSources){
        ret =  N;    
    }

    if(ret != 0){
        std::cout << "Top Test '" << test_case << "' Failed!" << std::endl;
        std::cout << "Expected Values" << std::endl;
        for(int r = 0; r < (N-1); r++){
            std::cout << std::setw(12) << std::setprecision(9) << expDoAs[r];
        }
        std::cout << std::endl;
        std::cout << "Got Values" << std::endl;
        for(int r = 0; r < (N-1); r++){
            std::cout << std::setw(12) << std::setprecision(9) << pkgDoAs[r];
        }
        std::cout << std::endl;
        std::cout << "Expected Number Sources: " << std::endl;
        std::cout << std::setw(12) << std::setprecision(9) << pkg.numberSources << std::endl;
        std::cout << "Got Number Sources: " << std::endl;
        std::cout << std::setw(12) << std::setprecision(9) << pkg.numberSources << std::endl;
    }

    return ret;
}

int test_top_single (uint8_t invert_channel, float tol){

    top_axil_args test_args = {
        .Delta = Delta,
        .frequency = frequency,
        .c = c0,
        .num_snapshots = numberSnapshots/axis_packet_size,
        .vec_iters = vec_iters,
        .val_iters = val_iters,
        .axis_packet_size = axis_packet_size,
        .invert_channel = invert_channel,
    };

    hls::stream<fxd_16_1_t> in1_real;
    hls::stream<fxd_16_1_t> in1_imag;
    hls::stream<fxd_16_1_t> in2_real;
    hls::stream<fxd_16_1_t> in2_imag;
    hls::stream<fxd_16_1_t> in3_real;
    hls::stream<fxd_16_1_t> in3_imag;
    hls::stream<fxd_16_1_t> in4_real;
    hls::stream<fxd_16_1_t> in4_imag;
    hls::stream<out_pkt_t> outStrm;

    for(int c = 0; c < numberSnapshots; c++){
        // invert input, so top() can invert it back
        in1_real.write((invert_channel & INVERT_IN1_REAL) ? -(X_real[0][c]) : (X_real[0][c]));
        in1_imag.write((invert_channel & INVERT_IN1_IMAG) ? -(X_imag[0][c]) : (X_imag[0][c]));
        in2_real.write((invert_channel & INVERT_IN2_REAL) ? -(X_real[1][c]) : (X_real[1][c]));
        in2_imag.write((invert_channel & INVERT_IN2_IMAG) ? -(X_imag[1][c]) : (X_imag[1][c]));
        in3_real.write((invert_channel & INVERT_IN3_REAL) ? -(X_real[2][c]) : (X_real[2][c]));
        in3_imag.write((invert_channel & INVERT_IN3_IMAG) ? -(X_imag[2][c]) : (X_imag[2][c]));
        in4_real.write((invert_channel & INVERT_IN4_REAL) ? -(X_real[3][c]) : (X_real[3][c]));
        in4_imag.write((invert_channel & INVERT_IN4_IMAG) ? -(X_imag[3][c]) : (X_imag[3][c]));
    }

    for(int i = 0; i < axis_packet_size; i++ ){
        top(&test_args,
            in1_real,
            in1_imag,
            in2_real,
            in2_imag,
            in3_real,
            in3_imag,
            in4_real,
            in4_imag,
            outStrm);
    }

    top_axis_package out = pop_top_axis_package(outStrm);

    int ret;
    ret = validate_top_output(out.sub_pkg[0], DoAs_est0, number_sources_est0, 1, tol);
    if(ret != 0){printf("Top Test Case Return Value: %d\n", ret); return 1;}
    ret = validate_top_output(out.sub_pkg[1], DoAs_est1, number_sources_est1, 2, tol);
    if(ret != 0){printf("Top Test Case Return Value: %d\n", ret); return 2;}
    ret = validate_top_output(out.sub_pkg[2], DoAs_est2, number_sources_est2, 3, tol);
    if(ret != 0){printf("Top Test Case Return Value: %d\n", ret); return 3;}
    ret = validate_top_output(out.sub_pkg[3], DoAs_est3, number_sources_est3, 4, tol);
    if(ret != 0){printf("Top Test Case Return Value: %d\n", ret); return 4;}

    return 0;
}

int test_top (float tol){
    return test_top_single(0,  tol);
}