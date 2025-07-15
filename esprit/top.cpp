#include "top.hpp"
#include "esprit.hpp"

#include <iostream>
#include <iomanip>

constexpr int N = 4;

template<int N>
void package_output(int axis_packet_size, int numberSources, hls::stream<float> &vectorDoAsStrm, hls::stream<out_pkt_t> &outStrm){
    // DoA Packet Structure:
    // | numberSources - DoA 0 - DoA 1 - ... - DoA N-1 | numberSources - ... - DoA N-1| ... | ...                             |
    // |    DoA Packet 0                               | DoA Packet 1                 | ... | DoA Packet {axis_packet_size-1} |
    // | AXI Stream Package                                                 
    // --> tlast must only be asserted on DoA N-1 of last DoA-Packet 
    static int count = 0;

    out_pkt_t packet[N];

    // first element in the DOA Packet is the number of sources
    packet[0].data = numberSources;
    packet[0].last[0] = false;

    // then all N-1 DoAs come
    for(int i = 0; i < N-1; i++){
    #pragma HLS PIPELINE
        union {
            int ival;
            float fval;
        } DoA;
        DoA.fval = vectorDoAsStrm.read();

        packet[i+1].data = DoA.ival;
        packet[i+1].last[0] = false;
    }


    // generate tlast at the and of the packet size
    if(axis_packet_size <= 0){
        // don't generate tlast
        count = 0;
    } else {
        if(count < (axis_packet_size-1)){
            count = count + 1;
        } else{
            count = 0;
            packet[N-1].last[0] = true;
        }
    }

    // write packaged data to output stream
    for(int i = 0; i < N; i++){
    #pragma HLS PIPELINE
        outStrm.write(packet[i]);
    }
}

void receive_input(uint8_t invert_channel,
                    int num_snapshots,
                    hls::stream<fxd_16_1_t> &in1_real,
                    hls::stream<fxd_16_1_t> &in1_imag,
                    hls::stream<fxd_16_1_t> &in2_real,
                    hls::stream<fxd_16_1_t> &in2_imag,
                    hls::stream<fxd_16_1_t> &in3_real,
                    hls::stream<fxd_16_1_t> &in3_imag,
                    hls::stream<fxd_16_1_t> &in4_real,
                    hls::stream<fxd_16_1_t> &in4_imag,
                    hls::stream<hls::x_complex<float>> &vectorXStrm)
{
    float in_real[N];
    float in_imag[N];

    for(int k = 0; k < num_snapshots; k++){

        in_real[0] = (invert_channel & INVERT_IN1_REAL) ? -float(in1_real.read()) : float(in1_real.read());
        in_imag[0] = (invert_channel & INVERT_IN1_IMAG) ? -float(in1_imag.read()) : float(in1_imag.read());
        in_real[1] = (invert_channel & INVERT_IN2_REAL) ? -float(in2_real.read()) : float(in2_real.read());
        in_imag[1] = (invert_channel & INVERT_IN2_IMAG) ? -float(in2_imag.read()) : float(in2_imag.read());
        in_real[2] = (invert_channel & INVERT_IN3_REAL) ? -float(in3_real.read()) : float(in3_real.read());
        in_imag[2] = (invert_channel & INVERT_IN3_IMAG) ? -float(in3_imag.read()) : float(in3_imag.read());
        in_real[3] = (invert_channel & INVERT_IN4_REAL) ? -float(in4_real.read()) : float(in4_real.read());
        in_imag[3] = (invert_channel & INVERT_IN4_IMAG) ? -float(in4_imag.read()) : float(in4_imag.read());

        for(int i = 0; i < N; i++){
            #pragma HLS PIPELINE
            vectorXStrm.write(hls::x_complex<float>(in_real[i], in_imag[i]));
        }
    }
}

void top(top_axil_args *args, 
        hls::stream<fxd_16_1_t> &in1_real,
        hls::stream<fxd_16_1_t> &in1_imag,
        hls::stream<fxd_16_1_t> &in2_real,
        hls::stream<fxd_16_1_t> &in2_imag,
        hls::stream<fxd_16_1_t> &in3_real,
        hls::stream<fxd_16_1_t> &in3_imag,
        hls::stream<fxd_16_1_t> &in4_real,
        hls::stream<fxd_16_1_t> &in4_imag,
        hls::stream<out_pkt_t> &outStrm
){
    #pragma HLS INTERFACE mode=s_axilite port=return
    #pragma HLS INTERFACE port=return mode=ap_ctrl_hs

    #pragma HLS disaggregate variable = args
    #pragma HLS interface s_axilite port = args->Delta
    #pragma HLS interface s_axilite port = args->frequency
    #pragma HLS interface s_axilite port = args->c
    #pragma HLS interface s_axilite port = args->num_snapshots
    #pragma HLS interface s_axilite port = args->vec_iters
    #pragma HLS interface s_axilite port = args->val_iters
    #pragma HLS interface s_axilite port = args->axis_packet_size
    #pragma HLS interface s_axilite port = args->invert_channel

    #pragma HLS INTERFACE mode=axis port=outStrm
    
    #pragma HLS INTERFACE mode=axis port=in1_real
    #pragma HLS INTERFACE mode=axis port=in1_imag
	#pragma HLS INTERFACE mode=axis port=in2_real
    #pragma HLS INTERFACE mode=axis port=in2_imag
	#pragma HLS INTERFACE mode=axis port=in3_real
    #pragma HLS INTERFACE mode=axis port=in3_imag
	#pragma HLS INTERFACE mode=axis port=in4_real
    #pragma HLS INTERFACE mode=axis port=in4_imag

    #pragma HLS DATAFLOW

    hls::stream<hls::x_complex<float>> vectorXStrm;
    #pragma HLS STREAM variable = vectorXStrm depth = N
    hls::stream<float> vectorDoAsStrm;
    #pragma HLS STREAM variable = vectorDoAsStrm depth = N-1

    int numberSources;
    esprit_args internal_args = {.Delta=args->Delta, .frequency=args->frequency, .c=args->c, .num_snapshots = args->num_snapshots, .vec_iters=args->vec_iters, .val_iters=args->val_iters};
    receive_input(args->invert_channel, args->num_snapshots, in1_real, in1_imag, in2_real, in2_imag, in3_real, in3_imag, in4_real, in4_imag, vectorXStrm);
    esprit<N>(internal_args, vectorXStrm, vectorDoAsStrm, numberSources);
    package_output<N>(args->axis_packet_size, numberSources, vectorDoAsStrm, outStrm);
}