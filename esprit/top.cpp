#include "top.hpp"
#include "esprit.hpp"

void top(top_axil_args *args, 
        hls::stream<hls::x_complex<float>> &vectorXStrm,
        hls::stream<float> &vectorDoAsStrm,
        hls::stream<int> &NumberSourcesStrm){
    #pragma HLS INTERFACE mode=s_axilite port=return
    #pragma HLS INTERFACE port=return mode=ap_ctrl_hs


    #pragma HLS disaggregate variable = args
    #pragma HLS interface s_axilite port = args->Delta
    #pragma HLS interface s_axilite port = args->frequency
    #pragma HLS interface s_axilite port = args->c

    #pragma HLS DATAFLOW

    int numberSources;
    esprit_args internal_args = {.Delta = args->Delta, .frequency = args->frequency, .c=args->c, .num_snapshots = num_snapshots};
    esprit<N, 50, 100>(internal_args, vectorXStrm, vectorDoAsStrm, numberSources);
    NumberSourcesStrm.write(numberSources);
}