//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
//Tool Version Limit: 2024.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef TOP_SUBSYSTEM_MONITOR_SV
`define TOP_SUBSYSTEM_MONITOR_SV

`uvm_analysis_imp_decl(_svr_master_in1_real)
`uvm_analysis_imp_decl(_svr_master_in1_imag)
`uvm_analysis_imp_decl(_svr_master_in2_real)
`uvm_analysis_imp_decl(_svr_master_in2_imag)
`uvm_analysis_imp_decl(_svr_master_in3_real)
`uvm_analysis_imp_decl(_svr_master_in3_imag)
`uvm_analysis_imp_decl(_svr_master_in4_real)
`uvm_analysis_imp_decl(_svr_master_in4_imag)
`uvm_analysis_imp_decl(_svr_slave_outStrm)
`uvm_analysis_imp_decl(_axi_wtr_control)
`uvm_analysis_imp_decl(_axi_rtr_control)

class top_subsystem_monitor extends uvm_component;

    top_reference_model refm;
    top_scoreboard scbd;

    `uvm_component_utils_begin(top_subsystem_monitor)
    `uvm_component_utils_end

    uvm_analysis_imp_svr_master_in1_real#(svr_pkg::svr_transfer#(16), top_subsystem_monitor) svr_master_in1_real_imp;
    uvm_analysis_imp_svr_master_in1_imag#(svr_pkg::svr_transfer#(16), top_subsystem_monitor) svr_master_in1_imag_imp;
    uvm_analysis_imp_svr_master_in2_real#(svr_pkg::svr_transfer#(16), top_subsystem_monitor) svr_master_in2_real_imp;
    uvm_analysis_imp_svr_master_in2_imag#(svr_pkg::svr_transfer#(16), top_subsystem_monitor) svr_master_in2_imag_imp;
    uvm_analysis_imp_svr_master_in3_real#(svr_pkg::svr_transfer#(16), top_subsystem_monitor) svr_master_in3_real_imp;
    uvm_analysis_imp_svr_master_in3_imag#(svr_pkg::svr_transfer#(16), top_subsystem_monitor) svr_master_in3_imag_imp;
    uvm_analysis_imp_svr_master_in4_real#(svr_pkg::svr_transfer#(16), top_subsystem_monitor) svr_master_in4_real_imp;
    uvm_analysis_imp_svr_master_in4_imag#(svr_pkg::svr_transfer#(16), top_subsystem_monitor) svr_master_in4_imag_imp;
    uvm_analysis_imp_svr_slave_outStrm#(svr_pkg::svr_transfer#(33), top_subsystem_monitor) svr_slave_outStrm_imp;
    uvm_analysis_imp_axi_wtr_control#(axi_pkg::axi_transfer, top_subsystem_monitor) control_wtr_imp;
    uvm_analysis_imp_axi_rtr_control#(axi_pkg::axi_transfer, top_subsystem_monitor) control_rtr_imp;

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(top_reference_model)::get(this, "", "refm", refm))
            `uvm_fatal(this.get_full_name(), "No refm from high level")
        `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM)
        scbd = top_scoreboard::type_id::create("scbd", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new(name, parent);
        svr_master_in1_real_imp = new("svr_master_in1_real_imp", this);
        svr_master_in1_imag_imp = new("svr_master_in1_imag_imp", this);
        svr_master_in2_real_imp = new("svr_master_in2_real_imp", this);
        svr_master_in2_imag_imp = new("svr_master_in2_imag_imp", this);
        svr_master_in3_real_imp = new("svr_master_in3_real_imp", this);
        svr_master_in3_imag_imp = new("svr_master_in3_imag_imp", this);
        svr_master_in4_real_imp = new("svr_master_in4_real_imp", this);
        svr_master_in4_imag_imp = new("svr_master_in4_imag_imp", this);
        svr_slave_outStrm_imp = new("svr_slave_outStrm_imp", this);
        control_wtr_imp = new("control_wtr_imp", this);
        control_rtr_imp = new("control_rtr_imp", this);
    endfunction

    virtual function void write_svr_master_in1_real(svr_transfer#(16) tr);
        refm.write_svr_master_in1_real(tr);
        scbd.write_svr_master_in1_real(tr);
    endfunction

    virtual function void write_svr_master_in1_imag(svr_transfer#(16) tr);
        refm.write_svr_master_in1_imag(tr);
        scbd.write_svr_master_in1_imag(tr);
    endfunction

    virtual function void write_svr_master_in2_real(svr_transfer#(16) tr);
        refm.write_svr_master_in2_real(tr);
        scbd.write_svr_master_in2_real(tr);
    endfunction

    virtual function void write_svr_master_in2_imag(svr_transfer#(16) tr);
        refm.write_svr_master_in2_imag(tr);
        scbd.write_svr_master_in2_imag(tr);
    endfunction

    virtual function void write_svr_master_in3_real(svr_transfer#(16) tr);
        refm.write_svr_master_in3_real(tr);
        scbd.write_svr_master_in3_real(tr);
    endfunction

    virtual function void write_svr_master_in3_imag(svr_transfer#(16) tr);
        refm.write_svr_master_in3_imag(tr);
        scbd.write_svr_master_in3_imag(tr);
    endfunction

    virtual function void write_svr_master_in4_real(svr_transfer#(16) tr);
        refm.write_svr_master_in4_real(tr);
        scbd.write_svr_master_in4_real(tr);
    endfunction

    virtual function void write_svr_master_in4_imag(svr_transfer#(16) tr);
        refm.write_svr_master_in4_imag(tr);
        scbd.write_svr_master_in4_imag(tr);
    endfunction

    virtual function void write_svr_slave_outStrm(svr_transfer#(33) tr);
        refm.write_svr_slave_outStrm(tr);
        scbd.write_svr_slave_outStrm(tr);
    endfunction

    virtual function void write_axi_wtr_control(axi_transfer tr);
        refm.write_axi_wtr_control(tr);
        scbd.write_axi_wtr_control(tr);
    endfunction

    virtual function void write_axi_rtr_control(axi_transfer tr);
        refm.write_axi_rtr_control(tr);
        scbd.write_axi_rtr_control(tr);
    endfunction
endclass
`endif
