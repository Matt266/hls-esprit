#include "top.hpp"
#include "esprit.hpp"

template<int N>
void package_output(int axis_packet_size, int numberSources, hls::stream<float> &vectorDoAsStrm, hls::stream<out_pkt_t> &outStrm){
    // DoA Packet Structure:
    // | numberSources - DoA 0 - DoA 1 - ... - DoA N-1 | numberSources - ... - DoA N-1| ... | ...                             |
    // |    DoA Packet 0                               | DoA Packet 1                 | ... | DoA Packet {axis_packet_size-1} |
    // | AXI Stream Package                                                 
    // --> tlast must only be asserted on DoA N-1 of last DoA-Packet 
    static int count = 0;

    union {
        int ival;
        float fval;
    } DoA[N-1];

    out_pkt_t packet[N];

    // first element in the DOA Packet is the number of sources
    packet[0].data = numberSources;
    packet[0].last[0] = false;

    // then all N-1 DoAs come
    for(int i = 0; i < N-1; i++){
    #pragma HLS PIPELINE
        DoA[i].fval = vectorDoAsStrm.read();
        packet[i+1].data = DoA[i].ival;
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

void top(top_axil_args *args, 
        hls::stream<out_pkt_t> &outStrm){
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

    #pragma HLS STREAM variable = outStrm depth = N

    #pragma HLS DATAFLOW

    hls::stream<hls::x_complex<float>> vectorXStrm;
    #pragma HLS STREAM variable = vectorXStrm depth = N

    hls::stream<float> vectorDoAsStrm;
    #pragma HLS STREAM variable = vectorDoAsStrm depth = N-1

    int numberSources;
    esprit_args internal_args = {.Delta=args->Delta, .frequency=args->frequency, .c=args->c, .num_snapshots = args->num_snapshots, .vec_iters=args->vec_iters, .val_iters=args->val_iters};
    esprit<N>(internal_args, vectorXStrm, vectorDoAsStrm, numberSources);
    package_output<N>(args->axis_packet_size, numberSources, vectorDoAsStrm, outStrm);
}