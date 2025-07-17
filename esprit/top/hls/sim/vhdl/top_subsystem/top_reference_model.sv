//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
//Tool Version Limit: 2024.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef TOP_REFERENCE_MODEL_SV
`define TOP_REFERENCE_MODEL_SV

class top_reference_model extends uvm_component;
`define TV_IN_args_Delta "../tv/cdatafile/c.top.autotvin_args_Delta.dat"
`define TV_OUT_args_Delta ""
`define TV_IN_args_frequency "../tv/cdatafile/c.top.autotvin_args_frequency.dat"
`define TV_OUT_args_frequency ""
`define TV_IN_args_c "../tv/cdatafile/c.top.autotvin_args_c.dat"
`define TV_OUT_args_c ""
`define TV_IN_args_num_snapshots "../tv/cdatafile/c.top.autotvin_args_num_snapshots.dat"
`define TV_OUT_args_num_snapshots ""
`define TV_IN_args_vec_iters "../tv/cdatafile/c.top.autotvin_args_vec_iters.dat"
`define TV_OUT_args_vec_iters ""
`define TV_IN_args_val_iters "../tv/cdatafile/c.top.autotvin_args_val_iters.dat"
`define TV_OUT_args_val_iters ""
`define TV_IN_args_axis_packet_size "../tv/cdatafile/c.top.autotvin_args_axis_packet_size.dat"
`define TV_OUT_args_axis_packet_size ""
`define TV_IN_args_invert_channel "../tv/cdatafile/c.top.autotvin_args_invert_channel.dat"
`define TV_OUT_args_invert_channel ""
    bit  write_data_finish_control;
    event allaxilite_write_data_finish;
    event allsvr_input_done;
    event allsvr_output_done;
    event write_start_finish;
    int trans_num_total = 4;
    int trans_num_idx;
    int ap_done_cnt=1;
    event dut2tb_ap_ready;
    event dut2tb_ap_done;
    event ap_ready_for_nexttrans;
    event ap_done_for_nexttrans;
    event finish;
    top_config top_cfg;
    virtual interface misc_interface misc_if;

    mem_model_pages#(32,8) mem_blk_pages_control_args_Delta;
    mem_model_pages#(32,8) mem_blk_pages_control_args_frequency;
    mem_model_pages#(32,8) mem_blk_pages_control_args_c;
    mem_model_pages#(32,8) mem_blk_pages_control_args_num_snapshots;
    mem_model_pages#(32,8) mem_blk_pages_control_args_vec_iters;
    mem_model_pages#(32,8) mem_blk_pages_control_args_val_iters;
    mem_model_pages#(32,8) mem_blk_pages_control_args_axis_packet_size;
    mem_model_pages#(8,8) mem_blk_pages_control_args_invert_channel;
    int svr_in1_real_delay;
    covergroup svr_in1_real_cov;
        delay: coverpoint svr_in1_real_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    int svr_in1_imag_delay;
    covergroup svr_in1_imag_cov;
        delay: coverpoint svr_in1_imag_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    int svr_in2_real_delay;
    covergroup svr_in2_real_cov;
        delay: coverpoint svr_in2_real_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    int svr_in2_imag_delay;
    covergroup svr_in2_imag_cov;
        delay: coverpoint svr_in2_imag_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    int svr_in3_real_delay;
    covergroup svr_in3_real_cov;
        delay: coverpoint svr_in3_real_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    int svr_in3_imag_delay;
    covergroup svr_in3_imag_cov;
        delay: coverpoint svr_in3_imag_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    int svr_in4_real_delay;
    covergroup svr_in4_real_cov;
        delay: coverpoint svr_in4_real_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    int svr_in4_imag_delay;
    covergroup svr_in4_imag_cov;
        delay: coverpoint svr_in4_imag_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    int svr_outStrm_delay;
    covergroup svr_outStrm_cov;
        delay: coverpoint svr_outStrm_delay
        {
            bins norm[2] = { [0 : 1] };
        }
    endgroup
    
    `uvm_component_utils_begin(top_reference_model)
        `uvm_field_int (trans_num_idx, UVM_DEFAULT)
    `uvm_component_utils_end

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual misc_interface)::get(this, "", "misc_if", misc_if))
            `uvm_fatal(this.get_full_name(), "No misc_if from high level")
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new (name, parent);
        svr_in1_real_cov = new;
        svr_in1_imag_cov = new;
        svr_in2_real_cov = new;
        svr_in2_imag_cov = new;
        svr_in3_real_cov = new;
        svr_in3_imag_cov = new;
        svr_in4_real_cov = new;
        svr_in4_imag_cov = new;
        svr_outStrm_cov = new;
        trans_num_idx= 0;
    endfunction

    virtual task run_phase(uvm_phase phase);
        string fpath[$];
misc_if.dut2tb_ap_done = 0;

        fpath.push_back(`TV_IN_args_Delta);
        mem_blk_pages_control_args_Delta = mem_model_pages#(32,8)::type_id::create("mem_blk_pages_control_args_Delta");
        mem_blk_pages_control_args_Delta.tvinload_pagechk_atinit(fpath, 1*((32+7)/8), 0, 20);
        fpath.delete;


        fpath.push_back(`TV_IN_args_frequency);
        mem_blk_pages_control_args_frequency = mem_model_pages#(32,8)::type_id::create("mem_blk_pages_control_args_frequency");
        mem_blk_pages_control_args_frequency.tvinload_pagechk_atinit(fpath, 1*((32+7)/8), 0, 28);
        fpath.delete;


        fpath.push_back(`TV_IN_args_c);
        mem_blk_pages_control_args_c = mem_model_pages#(32,8)::type_id::create("mem_blk_pages_control_args_c");
        mem_blk_pages_control_args_c.tvinload_pagechk_atinit(fpath, 1*((32+7)/8), 0, 36);
        fpath.delete;


        fpath.push_back(`TV_IN_args_num_snapshots);
        mem_blk_pages_control_args_num_snapshots = mem_model_pages#(32,8)::type_id::create("mem_blk_pages_control_args_num_snapshots");
        mem_blk_pages_control_args_num_snapshots.tvinload_pagechk_atinit(fpath, 1*((32+7)/8), 0, 44);
        fpath.delete;


        fpath.push_back(`TV_IN_args_vec_iters);
        mem_blk_pages_control_args_vec_iters = mem_model_pages#(32,8)::type_id::create("mem_blk_pages_control_args_vec_iters");
        mem_blk_pages_control_args_vec_iters.tvinload_pagechk_atinit(fpath, 1*((32+7)/8), 0, 52);
        fpath.delete;


        fpath.push_back(`TV_IN_args_val_iters);
        mem_blk_pages_control_args_val_iters = mem_model_pages#(32,8)::type_id::create("mem_blk_pages_control_args_val_iters");
        mem_blk_pages_control_args_val_iters.tvinload_pagechk_atinit(fpath, 1*((32+7)/8), 0, 60);
        fpath.delete;


        fpath.push_back(`TV_IN_args_axis_packet_size);
        mem_blk_pages_control_args_axis_packet_size = mem_model_pages#(32,8)::type_id::create("mem_blk_pages_control_args_axis_packet_size");
        mem_blk_pages_control_args_axis_packet_size.tvinload_pagechk_atinit(fpath, 1*((32+7)/8), 0, 68);
        fpath.delete;


        fpath.push_back(`TV_IN_args_invert_channel);
        mem_blk_pages_control_args_invert_channel = mem_model_pages#(8,8)::type_id::create("mem_blk_pages_control_args_invert_channel");
        mem_blk_pages_control_args_invert_channel.tvinload_pagechk_atinit(fpath, 1*((8+7)/8), 0, 76);
        fpath.delete;

        fork
            forever begin
                wait(write_data_finish_control);
                `uvm_info("", "trigger_allaxilite_data_write_finish", UVM_LOW)
                @(posedge misc_if.clock);
                write_data_finish_control = 0;
                -> allaxilite_write_data_finish;
            end
            forever begin
                //this is pipeline case
                forever begin
                    @(negedge misc_if.clock);
                    if(misc_if.dut2tb_ap_ready===1) break;
                end
                @(posedge misc_if.clock);
                fork
                    begin
                        @(negedge misc_if.clock);
                        -> misc_if.dut2tb_ap_ready_evt;
                    end
                join_none
                @allaxilite_write_data_finish;
                @(posedge misc_if.clock);
                -> ap_ready_for_nexttrans;
                `uvm_info(this.get_full_name(), "trigger event ap_ready_for_nexttrans", UVM_LOW)
                fork
                    begin
                        misc_if.ap_ready_for_nexttrans = 1;
                        @(posedge misc_if.clock);
                        misc_if.ap_ready_for_nexttrans = 0;
                    end
                join_none
            end
            forever begin
                forever begin
                    @(negedge misc_if.clock);
                    if(misc_if.dut2tb_ap_done===1) break;
                end
                @(posedge misc_if.clock);
                fork
                    begin
                        @(negedge misc_if.clock);
                        -> misc_if.dut2tb_ap_done_evt;
                    end
                join_none
                -> ap_done_for_nexttrans;
                `uvm_info(this.get_full_name(), "trigger event ap_done_for_nexttrans", UVM_LOW)
                fork
                    begin
                        misc_if.ap_done_for_nexttrans = 1;
                        @(posedge misc_if.clock);
                        misc_if.ap_done_for_nexttrans = 0;
                    end
                join_none
            end

            forever begin
                forever begin
                    @(negedge misc_if.clock);
                    if (misc_if.dut2tb_ap_ready === 1)   break;
                end
                @(posedge misc_if.clock);
                `uvm_info(this.get_full_name(), "trigger event DUT2TB_AP_READY", UVM_LOW)
                -> dut2tb_ap_ready;
                 misc_if.tb2dut_ap_start = 0;
            end
        join
    endtask

    virtual function void write_svr_master_in1_real(svr_transfer#(16) tr);
    //  trans_size++;
        svr_in1_real_delay = tr.delay;
        svr_in1_real_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_svr_master_in1_imag(svr_transfer#(16) tr);
    //  trans_size++;
        svr_in1_imag_delay = tr.delay;
        svr_in1_imag_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_svr_master_in2_real(svr_transfer#(16) tr);
    //  trans_size++;
        svr_in2_real_delay = tr.delay;
        svr_in2_real_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_svr_master_in2_imag(svr_transfer#(16) tr);
    //  trans_size++;
        svr_in2_imag_delay = tr.delay;
        svr_in2_imag_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_svr_master_in3_real(svr_transfer#(16) tr);
    //  trans_size++;
        svr_in3_real_delay = tr.delay;
        svr_in3_real_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_svr_master_in3_imag(svr_transfer#(16) tr);
    //  trans_size++;
        svr_in3_imag_delay = tr.delay;
        svr_in3_imag_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_svr_master_in4_real(svr_transfer#(16) tr);
    //  trans_size++;
        svr_in4_real_delay = tr.delay;
        svr_in4_real_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_svr_master_in4_imag(svr_transfer#(16) tr);
    //  trans_size++;
        svr_in4_imag_delay = tr.delay;
        svr_in4_imag_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_svr_slave_outStrm(svr_transfer#(33) tr);
    //  trans_size++;
        svr_outStrm_delay = tr.delay;
        svr_outStrm_cov.sample();
        `uvm_info(this.get_full_name(), "port a collected one pkt", UVM_DEBUG);
    endfunction

    virtual function void write_axi_wtr_control(axi_pkg::axi_transfer tr);
        if(tr.addr == 0 && tr.len == 0 && tr.data[0][0]==1) begin //addr 0 and bit 0 are parameter
            -> write_start_finish;
            misc_if.tb2dut_ap_start = 1;
        end
    endfunction
    virtual function void write_axi_rtr_control(axi_pkg::axi_transfer tr);
            `uvm_info("receive axi read data", tr.sprint(), UVM_HIGH)
        if(tr.addr == 0 && tr.len == 0) begin
            if(tr.data[0][2]==1) begin  //bit 1 is parameter
                ap_done_cnt = 4;
                `uvm_info("status polling", "ap_done is polled", UVM_LOW);
                fork
                    begin
                        misc_if.dut2tb_ap_done = 1;
                        @(posedge misc_if.clock);
                        #0;
                        misc_if.dut2tb_ap_done = 0;
                        misc_if.tb2dut_ap_continue = 0;
                        -> dut2tb_ap_done;
                    end
                join_none
            end
            begin
                misc_if.dut2tb_ap_idle = tr.data[0][2];
            end
        end else begin
        end
    endfunction
endclass
`endif
