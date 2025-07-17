//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
//Tool Version Limit: 2024.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef TOP_VIRTUAL_SEQUENCER__SV                        
    `define TOP_VIRTUAL_SEQUENCER__SV                    
                                                                       
    class top_virtual_sequencer extends uvm_sequencer;         
        svr_master_sequencer#(16) svr_port_in1_real_sqr;
        svr_master_sequencer#(16) svr_port_in1_imag_sqr;
        svr_master_sequencer#(16) svr_port_in2_real_sqr;
        svr_master_sequencer#(16) svr_port_in2_imag_sqr;
        svr_master_sequencer#(16) svr_port_in3_real_sqr;
        svr_master_sequencer#(16) svr_port_in3_imag_sqr;
        svr_master_sequencer#(16) svr_port_in4_real_sqr;
        svr_master_sequencer#(16) svr_port_in4_imag_sqr;
        svr_slave_sequencer#(33) svr_port_outStrm_sqr;
        axi_pkg::axi_virtual_sequencer control_sqr; 
 
        function new (string name, uvm_component parent);              
            super.new(name, parent);                                   
            //`uvm_info(this.get_full_name(), "new is called", UVM_LOW)
        endfunction                                                    
                                                                       
        `uvm_component_utils_begin(top_virtual_sequencer)      
        `uvm_component_utils_end                                       
                                                                       
    endclass

`endif
