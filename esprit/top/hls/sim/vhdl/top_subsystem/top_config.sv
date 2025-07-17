//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
//Tool Version Limit: 2024.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef TOP_CONFIG__SV                        
    `define TOP_CONFIG__SV                    
                                                            
    class top_config extends uvm_object;            
                                                            
        int check_ena;                                      
        int cover_ena;                                      
        svr_pkg::svr_config port_in1_real_cfg;
        svr_pkg::svr_config port_in1_imag_cfg;
        svr_pkg::svr_config port_in2_real_cfg;
        svr_pkg::svr_config port_in2_imag_cfg;
        svr_pkg::svr_config port_in3_real_cfg;
        svr_pkg::svr_config port_in3_imag_cfg;
        svr_pkg::svr_config port_in4_real_cfg;
        svr_pkg::svr_config port_in4_imag_cfg;
        svr_pkg::svr_config port_outStrm_cfg;
        axi_pkg::axi_cfg control_cfg;

        `uvm_object_utils_begin(top_config)         
        `uvm_field_object(port_in1_real_cfg, UVM_DEFAULT)
        `uvm_field_object(port_in1_imag_cfg, UVM_DEFAULT)
        `uvm_field_object(port_in2_real_cfg, UVM_DEFAULT)
        `uvm_field_object(port_in2_imag_cfg, UVM_DEFAULT)
        `uvm_field_object(port_in3_real_cfg, UVM_DEFAULT)
        `uvm_field_object(port_in3_imag_cfg, UVM_DEFAULT)
        `uvm_field_object(port_in4_real_cfg, UVM_DEFAULT)
        `uvm_field_object(port_in4_imag_cfg, UVM_DEFAULT)
        `uvm_field_object(port_outStrm_cfg, UVM_DEFAULT)
        `uvm_field_object(control_cfg, UVM_DEFAULT);
        `uvm_field_int   (check_ena , UVM_DEFAULT)          
        `uvm_field_int   (cover_ena , UVM_DEFAULT)          
        `uvm_object_utils_end                               

        function new (string name = "top_config");
            super.new(name);                                
            port_in1_real_cfg = svr_pkg::svr_config::type_id::create("port_in1_real_cfg");
            port_in1_imag_cfg = svr_pkg::svr_config::type_id::create("port_in1_imag_cfg");
            port_in2_real_cfg = svr_pkg::svr_config::type_id::create("port_in2_real_cfg");
            port_in2_imag_cfg = svr_pkg::svr_config::type_id::create("port_in2_imag_cfg");
            port_in3_real_cfg = svr_pkg::svr_config::type_id::create("port_in3_real_cfg");
            port_in3_imag_cfg = svr_pkg::svr_config::type_id::create("port_in3_imag_cfg");
            port_in4_real_cfg = svr_pkg::svr_config::type_id::create("port_in4_real_cfg");
            port_in4_imag_cfg = svr_pkg::svr_config::type_id::create("port_in4_imag_cfg");
            port_outStrm_cfg = svr_pkg::svr_config::type_id::create("port_outStrm_cfg");
        control_cfg = axi_pkg::axi_cfg::type_id::create("control_cfg");
        endfunction                                         
                                                            
    endclass                                                
                                                            
`endif                                                      
