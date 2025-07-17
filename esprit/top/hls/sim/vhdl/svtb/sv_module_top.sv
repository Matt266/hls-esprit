//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
//Tool Version Limit: 2024.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef SV_MODULE_TOP_SV
`define SV_MODULE_TOP_SV


`timescale 1ns/1ps


`include "uvm_macros.svh"
import uvm_pkg::*;
import file_agent_pkg::*;
import svr_pkg::*;
import top_subsystem_pkg::*;
`include "top_subsys_test_sequence_lib.sv"
`include "top_test_lib.sv"


module sv_module_top;


    misc_interface              misc_if ( .clock(apatb_top_top.AESL_clock), .reset(apatb_top_top.AESL_reset) );
    assign misc_if.dut2tb_ap_ready = apatb_top_top.AESL_inst_top.ap_ready;
    initial begin
        uvm_config_db #(virtual misc_interface)::set(null, "uvm_test_top.top_env.*", "misc_if", misc_if);
    end


    svr_if #(16)  svr_in1_real_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign svr_in1_real_if.ready = apatb_top_top.in1_real_TREADY;
    assign apatb_top_top.in1_real_TVALID = svr_in1_real_if.valid;
    assign apatb_top_top.in1_real_TDATA = svr_in1_real_if.data[15:0];
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_in1_real.*", "vif", svr_in1_real_if);
    end


    svr_if #(16)  svr_in1_imag_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign svr_in1_imag_if.ready = apatb_top_top.in1_imag_TREADY;
    assign apatb_top_top.in1_imag_TVALID = svr_in1_imag_if.valid;
    assign apatb_top_top.in1_imag_TDATA = svr_in1_imag_if.data[15:0];
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_in1_imag.*", "vif", svr_in1_imag_if);
    end


    svr_if #(16)  svr_in2_real_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign svr_in2_real_if.ready = apatb_top_top.in2_real_TREADY;
    assign apatb_top_top.in2_real_TVALID = svr_in2_real_if.valid;
    assign apatb_top_top.in2_real_TDATA = svr_in2_real_if.data[15:0];
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_in2_real.*", "vif", svr_in2_real_if);
    end


    svr_if #(16)  svr_in2_imag_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign svr_in2_imag_if.ready = apatb_top_top.in2_imag_TREADY;
    assign apatb_top_top.in2_imag_TVALID = svr_in2_imag_if.valid;
    assign apatb_top_top.in2_imag_TDATA = svr_in2_imag_if.data[15:0];
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_in2_imag.*", "vif", svr_in2_imag_if);
    end


    svr_if #(16)  svr_in3_real_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign svr_in3_real_if.ready = apatb_top_top.in3_real_TREADY;
    assign apatb_top_top.in3_real_TVALID = svr_in3_real_if.valid;
    assign apatb_top_top.in3_real_TDATA = svr_in3_real_if.data[15:0];
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_in3_real.*", "vif", svr_in3_real_if);
    end


    svr_if #(16)  svr_in3_imag_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign svr_in3_imag_if.ready = apatb_top_top.in3_imag_TREADY;
    assign apatb_top_top.in3_imag_TVALID = svr_in3_imag_if.valid;
    assign apatb_top_top.in3_imag_TDATA = svr_in3_imag_if.data[15:0];
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_in3_imag.*", "vif", svr_in3_imag_if);
    end


    svr_if #(16)  svr_in4_real_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign svr_in4_real_if.ready = apatb_top_top.in4_real_TREADY;
    assign apatb_top_top.in4_real_TVALID = svr_in4_real_if.valid;
    assign apatb_top_top.in4_real_TDATA = svr_in4_real_if.data[15:0];
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_in4_real.*", "vif", svr_in4_real_if);
    end


    svr_if #(16)  svr_in4_imag_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign svr_in4_imag_if.ready = apatb_top_top.in4_imag_TREADY;
    assign apatb_top_top.in4_imag_TVALID = svr_in4_imag_if.valid;
    assign apatb_top_top.in4_imag_TDATA = svr_in4_imag_if.data[15:0];
    initial begin
        uvm_config_db #( virtual svr_if#(16) )::set(null, "uvm_test_top.top_env.env_master_svr_in4_imag.*", "vif", svr_in4_imag_if);
    end


    svr_if #(33)  svr_outStrm_if    (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign apatb_top_top.outStrm_TREADY = svr_outStrm_if.ready;
    assign svr_outStrm_if.valid = apatb_top_top.outStrm_TVALID;
    assign svr_outStrm_if.data[31:0] = apatb_top_top.outStrm_TDATA;
    assign svr_outStrm_if.data[32:32] = apatb_top_top.outStrm_TLAST;
    initial begin
        uvm_config_db #( virtual svr_if#(33) )::set(null, "uvm_test_top.top_env.env_slave_svr_outStrm.*", "vif", svr_outStrm_if);
    end


    axi_if #(7,4,4,3,1)  axi_control_if (.clk  (apatb_top_top.AESL_clock), .rst(apatb_top_top.AESL_reset));
    assign apatb_top_top.control_AWADDR = axi_control_if.AWADDR;
    assign apatb_top_top.control_AWVALID = axi_control_if.AWVALID;
    assign axi_control_if.AWREADY = apatb_top_top.control_AWREADY;
    assign apatb_top_top.control_WVALID = axi_control_if.WVALID;
    assign axi_control_if.WREADY = apatb_top_top.control_WREADY;
    assign apatb_top_top.control_WDATA = axi_control_if.WDATA;
    assign apatb_top_top.control_WSTRB = axi_control_if.WSTRB;
    assign apatb_top_top.control_ARADDR = axi_control_if.ARADDR;
    assign apatb_top_top.control_ARVALID = axi_control_if.ARVALID;
    assign axi_control_if.ARREADY = apatb_top_top.control_ARREADY;
    assign axi_control_if.RVALID = apatb_top_top.control_RVALID;
    assign apatb_top_top.control_RREADY = axi_control_if.RREADY;
    assign axi_control_if.RDATA = apatb_top_top.control_RDATA;
    assign axi_control_if.RRESP = apatb_top_top.control_RRESP;
    assign axi_control_if.BVALID = apatb_top_top.control_BVALID;
    assign apatb_top_top.control_BREADY = axi_control_if.BREADY;
    assign axi_control_if.BRESP = apatb_top_top.control_BRESP;
    assign axi_control_if.BID = 0;
    assign axi_control_if.RID = 0;
    assign axi_control_if.RLAST = 1;
    initial begin
        uvm_config_db #( virtual axi_if#(7,4,4,3,1) )::set(null, "uvm_test_top.top_env.axi_lite_control.*", "vif", axi_control_if);
    end


    initial begin
        run_test();
    end
endmodule
`endif
