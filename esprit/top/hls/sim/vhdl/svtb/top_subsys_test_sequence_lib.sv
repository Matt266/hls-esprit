//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
//Tool Version Limit: 2024.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef TOP_SUBSYS_TEST_SEQUENCE_LIB__SV                                              
    `define TOP_SUBSYS_TEST_SEQUENCE_LIB__SV                                          
                                                                                                    
    `define AUTOTB_TVIN_in1_real_in1_real_TDATA  "../tv/cdatafile/c.top.autotvin_in1_real.dat" 
    `define AUTOTB_TVIN_in1_imag_in1_imag_TDATA  "../tv/cdatafile/c.top.autotvin_in1_imag.dat" 
    `define AUTOTB_TVIN_in2_real_in2_real_TDATA  "../tv/cdatafile/c.top.autotvin_in2_real.dat" 
    `define AUTOTB_TVIN_in2_imag_in2_imag_TDATA  "../tv/cdatafile/c.top.autotvin_in2_imag.dat" 
    `define AUTOTB_TVIN_in3_real_in3_real_TDATA  "../tv/cdatafile/c.top.autotvin_in3_real.dat" 
    `define AUTOTB_TVIN_in3_imag_in3_imag_TDATA  "../tv/cdatafile/c.top.autotvin_in3_imag.dat" 
    `define AUTOTB_TVIN_in4_real_in4_real_TDATA  "../tv/cdatafile/c.top.autotvin_in4_real.dat" 
    `define AUTOTB_TVIN_in4_imag_in4_imag_TDATA  "../tv/cdatafile/c.top.autotvin_in4_imag.dat" 
                                                                                                    
    `include "uvm_macros.svh"                                                                     
                                                                                                    
    class top_subsys_test_sequence_lib extends uvm_sequence;                                
                                                                                                    
        function new (string name = "top_subsys_test_sequence_lib");                      
            super.new(name);                                                                        
            `uvm_info(this.get_full_name(), "new is called", UVM_LOW)                             
        endfunction                                                                                 
                                                                                                    
        `uvm_object_utils(top_subsys_test_sequence_lib)                                     
        `uvm_declare_p_sequencer(top_virtual_sequencer)                                     
                                                                                                    
        virtual task body();                                                                        
            uvm_phase starting_phase;                                                               
            virtual interface misc_interface misc_if;                                               
            top_reference_model refm;                                                       
                                                                                                    
            string file_queue_in1_real [$];                                                         
            integer bitwidth_queue_in1_real [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_in1_real_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_in1_real_seq;

            string file_queue_in1_imag [$];                                                         
            integer bitwidth_queue_in1_imag [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_in1_imag_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_in1_imag_seq;

            string file_queue_in2_real [$];                                                         
            integer bitwidth_queue_in2_real [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_in2_real_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_in2_real_seq;

            string file_queue_in2_imag [$];                                                         
            integer bitwidth_queue_in2_imag [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_in2_imag_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_in2_imag_seq;

            string file_queue_in3_real [$];                                                         
            integer bitwidth_queue_in3_real [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_in3_real_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_in3_real_seq;

            string file_queue_in3_imag [$];                                                         
            integer bitwidth_queue_in3_imag [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_in3_imag_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_in3_imag_seq;

            string file_queue_in4_real [$];                                                         
            integer bitwidth_queue_in4_real [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_in4_real_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_in4_real_seq;

            string file_queue_in4_imag [$];                                                         
            integer bitwidth_queue_in4_imag [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(16) svr_port_in4_imag_seq;            
            svr_pkg::svr_random_sequence#(16) svr_port_random_port_in4_imag_seq;

            svr_pkg::svr_slave_sequence #(33) svr_port_outStrm_seq;            

            axi_pkg::axi_busdatas_master_sequence#(7, 32) axi_master_wr_control_seq;
            axi_pkg::axi_busdatas_master_sequence#(7, 32) axi_master_poll_control_seq;

            if (!uvm_config_db#(top_reference_model)::get(p_sequencer,"", "refm", refm))
                `uvm_fatal(this.get_full_name(), "No reference model")
            `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_LOW)

            `uvm_info(this.get_full_name(), "body is called", UVM_LOW)
            starting_phase = this.get_starting_phase();
            if (starting_phase != null) begin
                `uvm_info(this.get_full_name(), "starting_phase not null", UVM_LOW)
                starting_phase.raise_objection(this);
            end
            else
                `uvm_info(this.get_full_name(), "starting_phase null" , UVM_LOW)

            misc_if = refm.misc_if;


            //phase_done.set_drain_time(this, 0ns);
            wait(refm.misc_if.reset === 1);
            ->refm.misc_if.initialed_evt;

            fork
                begin
                    fork
                        begin
                            string keystr_delay;
                            file_queue_in1_real.push_back(`AUTOTB_TVIN_in1_real_in1_real_TDATA);
                            bitwidth_queue_in1_real.push_back(16);

                            `uvm_create_on(svr_port_in1_real_seq, p_sequencer.svr_port_in1_real_sqr);
                            svr_port_in1_real_seq.misc_if = refm.misc_if;
                            svr_port_in1_real_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_in1_real_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_in1_real_seq.finish   = refm.finish;
                            svr_port_in1_real_seq.file_rd.config_file(file_queue_in1_real, bitwidth_queue_in1_real);
                            if( refm.top_cfg.port_in1_real_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_in1_real_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_in1_real_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_in1_imag.push_back(`AUTOTB_TVIN_in1_imag_in1_imag_TDATA);
                            bitwidth_queue_in1_imag.push_back(16);

                            `uvm_create_on(svr_port_in1_imag_seq, p_sequencer.svr_port_in1_imag_sqr);
                            svr_port_in1_imag_seq.misc_if = refm.misc_if;
                            svr_port_in1_imag_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_in1_imag_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_in1_imag_seq.finish   = refm.finish;
                            svr_port_in1_imag_seq.file_rd.config_file(file_queue_in1_imag, bitwidth_queue_in1_imag);
                            if( refm.top_cfg.port_in1_imag_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_in1_imag_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_in1_imag_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_in2_real.push_back(`AUTOTB_TVIN_in2_real_in2_real_TDATA);
                            bitwidth_queue_in2_real.push_back(16);

                            `uvm_create_on(svr_port_in2_real_seq, p_sequencer.svr_port_in2_real_sqr);
                            svr_port_in2_real_seq.misc_if = refm.misc_if;
                            svr_port_in2_real_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_in2_real_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_in2_real_seq.finish   = refm.finish;
                            svr_port_in2_real_seq.file_rd.config_file(file_queue_in2_real, bitwidth_queue_in2_real);
                            if( refm.top_cfg.port_in2_real_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_in2_real_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_in2_real_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_in2_imag.push_back(`AUTOTB_TVIN_in2_imag_in2_imag_TDATA);
                            bitwidth_queue_in2_imag.push_back(16);

                            `uvm_create_on(svr_port_in2_imag_seq, p_sequencer.svr_port_in2_imag_sqr);
                            svr_port_in2_imag_seq.misc_if = refm.misc_if;
                            svr_port_in2_imag_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_in2_imag_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_in2_imag_seq.finish   = refm.finish;
                            svr_port_in2_imag_seq.file_rd.config_file(file_queue_in2_imag, bitwidth_queue_in2_imag);
                            if( refm.top_cfg.port_in2_imag_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_in2_imag_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_in2_imag_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_in3_real.push_back(`AUTOTB_TVIN_in3_real_in3_real_TDATA);
                            bitwidth_queue_in3_real.push_back(16);

                            `uvm_create_on(svr_port_in3_real_seq, p_sequencer.svr_port_in3_real_sqr);
                            svr_port_in3_real_seq.misc_if = refm.misc_if;
                            svr_port_in3_real_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_in3_real_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_in3_real_seq.finish   = refm.finish;
                            svr_port_in3_real_seq.file_rd.config_file(file_queue_in3_real, bitwidth_queue_in3_real);
                            if( refm.top_cfg.port_in3_real_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_in3_real_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_in3_real_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_in3_imag.push_back(`AUTOTB_TVIN_in3_imag_in3_imag_TDATA);
                            bitwidth_queue_in3_imag.push_back(16);

                            `uvm_create_on(svr_port_in3_imag_seq, p_sequencer.svr_port_in3_imag_sqr);
                            svr_port_in3_imag_seq.misc_if = refm.misc_if;
                            svr_port_in3_imag_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_in3_imag_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_in3_imag_seq.finish   = refm.finish;
                            svr_port_in3_imag_seq.file_rd.config_file(file_queue_in3_imag, bitwidth_queue_in3_imag);
                            if( refm.top_cfg.port_in3_imag_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_in3_imag_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_in3_imag_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_in4_real.push_back(`AUTOTB_TVIN_in4_real_in4_real_TDATA);
                            bitwidth_queue_in4_real.push_back(16);

                            `uvm_create_on(svr_port_in4_real_seq, p_sequencer.svr_port_in4_real_sqr);
                            svr_port_in4_real_seq.misc_if = refm.misc_if;
                            svr_port_in4_real_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_in4_real_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_in4_real_seq.finish   = refm.finish;
                            svr_port_in4_real_seq.file_rd.config_file(file_queue_in4_real, bitwidth_queue_in4_real);
                            if( refm.top_cfg.port_in4_real_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_in4_real_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_in4_real_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_in4_imag.push_back(`AUTOTB_TVIN_in4_imag_in4_imag_TDATA);
                            bitwidth_queue_in4_imag.push_back(16);

                            `uvm_create_on(svr_port_in4_imag_seq, p_sequencer.svr_port_in4_imag_sqr);
                            svr_port_in4_imag_seq.misc_if = refm.misc_if;
                            svr_port_in4_imag_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_in4_imag_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_in4_imag_seq.finish   = refm.finish;
                            svr_port_in4_imag_seq.file_rd.config_file(file_queue_in4_imag, bitwidth_queue_in4_imag);
                            if( refm.top_cfg.port_in4_imag_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_in4_imag_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_in4_imag_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_outStrm_seq, p_sequencer.svr_port_outStrm_sqr);
                            svr_port_outStrm_seq.misc_if = refm.misc_if;
                            svr_port_outStrm_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_outStrm_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_outStrm_seq.finish   = refm.finish;
                            svr_port_outStrm_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_outStrm_seq);     
                        end                                               
                        begin
                            int control_page_idx_bak;
                            `uvm_create_on(axi_master_wr_control_seq, p_sequencer.control_sqr);
                            axi_master_wr_control_seq.misc_if = refm.misc_if;
                            axi_master_wr_control_seq.ap_done    = refm.ap_done_for_nexttrans   ;
                            axi_master_wr_control_seq.ap_ready   = refm.ap_ready_for_nexttrans  ;
                            axi_master_wr_control_seq.finish     = refm.finish ;
                            axi_master_wr_control_seq.isusr_delay = axi_pkg::NO_DELAY;
                            for(int i=0; i<4; i++) begin
                                logic[63:0] data64bit[$];
                                logic[32-1:0] databusbit[$];
                                data64bit.delete(); databusbit.delete();
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=0;
                                refm.mem_blk_pages_control_args_Delta.tobusdata(data64bit, refm.mem_blk_pages_control_args_Delta.rd_page_idx, 32);
                                foreach(data64bit[i]) databusbit[i]=data64bit[i][32-1:0];
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=1;
                                axi_master_wr_control_seq.datamerge_inavg(databusbit, 0, 20, 1);
                                data64bit.delete(); databusbit.delete();
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=0;
                                refm.mem_blk_pages_control_args_frequency.tobusdata(data64bit, refm.mem_blk_pages_control_args_frequency.rd_page_idx, 32);
                                foreach(data64bit[i]) databusbit[i]=data64bit[i][32-1:0];
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=1;
                                axi_master_wr_control_seq.datamerge_inavg(databusbit, 0, 28, 1);
                                data64bit.delete(); databusbit.delete();
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=0;
                                refm.mem_blk_pages_control_args_c.tobusdata(data64bit, refm.mem_blk_pages_control_args_c.rd_page_idx, 32);
                                foreach(data64bit[i]) databusbit[i]=data64bit[i][32-1:0];
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=1;
                                axi_master_wr_control_seq.datamerge_inavg(databusbit, 0, 36, 1);
                                data64bit.delete(); databusbit.delete();
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=0;
                                refm.mem_blk_pages_control_args_num_snapshots.tobusdata(data64bit, refm.mem_blk_pages_control_args_num_snapshots.rd_page_idx, 32);
                                foreach(data64bit[i]) databusbit[i]=data64bit[i][32-1:0];
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=1;
                                axi_master_wr_control_seq.datamerge_inavg(databusbit, 0, 44, 1);
                                data64bit.delete(); databusbit.delete();
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=0;
                                refm.mem_blk_pages_control_args_vec_iters.tobusdata(data64bit, refm.mem_blk_pages_control_args_vec_iters.rd_page_idx, 32);
                                foreach(data64bit[i]) databusbit[i]=data64bit[i][32-1:0];
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=1;
                                axi_master_wr_control_seq.datamerge_inavg(databusbit, 0, 52, 1);
                                data64bit.delete(); databusbit.delete();
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=0;
                                refm.mem_blk_pages_control_args_val_iters.tobusdata(data64bit, refm.mem_blk_pages_control_args_val_iters.rd_page_idx, 32);
                                foreach(data64bit[i]) databusbit[i]=data64bit[i][32-1:0];
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=1;
                                axi_master_wr_control_seq.datamerge_inavg(databusbit, 0, 60, 1);
                                data64bit.delete(); databusbit.delete();
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=0;
                                refm.mem_blk_pages_control_args_axis_packet_size.tobusdata(data64bit, refm.mem_blk_pages_control_args_axis_packet_size.rd_page_idx, 32);
                                foreach(data64bit[i]) databusbit[i]=data64bit[i][32-1:0];
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=1;
                                axi_master_wr_control_seq.datamerge_inavg(databusbit, 0, 68, 1);
                                data64bit.delete(); databusbit.delete();
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=0;
                                refm.mem_blk_pages_control_args_invert_channel.tobusdata(data64bit, refm.mem_blk_pages_control_args_invert_channel.rd_page_idx, 32);
                                foreach(data64bit[i]) databusbit[i]=data64bit[i][32-1:0];
                                axi_master_wr_control_seq.StableAxiliteNoUpdate=1;
                                axi_master_wr_control_seq.datamerge_inavg(databusbit, 0, 76, 1);
                                `uvm_send(axi_master_wr_control_seq);
                                @(posedge refm.misc_if.clock); //wait address 2 rsp done
                                @(posedge refm.misc_if.clock);
                                refm.write_data_finish_control = 1;
                                `uvm_info("control data writting thread", $sformatf("%0dth(total 4): waiting for all write data finish event",i), UVM_LOW)
                                wait(refm.allaxilite_write_data_finish.triggered);
                                refm.write_data_finish_control = 0;
                            end // end of configuration loop 
                            begin // configure start to enable DUT
                                int i=4;
                                fork
                                    begin
                                        axi_master_wr_control_seq.wr_addr_data.push_back( 4+(16<<32) );
                                        axi_master_wr_control_seq.wr_addr_data.push_back( (1<<0)+(0<<32) );
                                        `uvm_info("control start dut by axilite", $sformatf("%0dth(total 4): begin to set start bit",i), UVM_LOW)
                                        `uvm_send(axi_master_wr_control_seq);
                                    end
                                    begin
                                        `uvm_info("control wait for ap_ready for next trans", $sformatf("%0dth(total 4): begin to wait",i), UVM_LOW)
                                        wait(refm.dut2tb_ap_ready.triggered);
                                        #0.01; //make sure mem incr_rd_page_idx is called first
                                    end
                                join
                            end
                        end
                        begin
                            wait(refm.misc_if.tb2dut_ap_start==1);
                            for(int j=0; j<4; j=j+refm.ap_done_cnt) begin
                                fork
                                    forever begin
                                        `uvm_create_on(axi_master_poll_control_seq, p_sequencer.control_sqr);
                                        axi_master_poll_control_seq.isusr_delay = axi_pkg::NO_DELAY;
                                        axi_master_poll_control_seq.misc_if = refm.misc_if;
                                        axi_master_poll_control_seq.rd_addr.push_back(0);
                                        `uvm_send(axi_master_poll_control_seq)
                                        repeat(20) @(posedge misc_if.clock);
                                    end
                                    begin
                                        `uvm_info("test finish control", $sformatf("%0dth(total 4) ap_done_for_nexttrans begin to wait",j), UVM_LOW)
                                        @refm.dut2tb_ap_done;
                                    end
                                join_any
                                disable fork;
                                 repeat(18) @(posedge misc_if.clock);
                            end
                        end
                        begin
                            wait(svr_port_in1_real_seq&&svr_port_in1_imag_seq&&svr_port_in2_real_seq&&svr_port_in2_imag_seq&&svr_port_in3_real_seq&&svr_port_in3_imag_seq&&svr_port_in4_real_seq&&svr_port_in4_imag_seq);
                            forever begin
                                wait(svr_port_in1_real_seq.one_sect_read&&svr_port_in1_imag_seq.one_sect_read&&svr_port_in2_real_seq.one_sect_read&&svr_port_in2_imag_seq.one_sect_read&&svr_port_in3_real_seq.one_sect_read&&svr_port_in3_imag_seq.one_sect_read&&svr_port_in4_real_seq.one_sect_read&&svr_port_in4_imag_seq.one_sect_read);
                                svr_port_in1_real_seq.one_sect_read = 0;
                                svr_port_in1_imag_seq.one_sect_read = 0;
                                svr_port_in2_real_seq.one_sect_read = 0;
                                svr_port_in2_imag_seq.one_sect_read = 0;
                                svr_port_in3_real_seq.one_sect_read = 0;
                                svr_port_in3_imag_seq.one_sect_read = 0;
                                svr_port_in4_real_seq.one_sect_read = 0;
                                svr_port_in4_imag_seq.one_sect_read = 0;
                                -> refm.allsvr_input_done;
                            end
                        end
                    join
                end

                begin
                    for(int j=0; j<4; j=j+refm.ap_done_cnt) @refm.ap_done_for_nexttrans;
                    `uvm_info(this.get_full_name(), "autotb finished", UVM_LOW)
                    -> refm.finish;
                    refm.misc_if.finished = 1;
                    @(posedge refm.misc_if.clock);
                    refm.misc_if.finished = 0;
                    @(posedge refm.misc_if.clock);
                    -> refm.misc_if.finished_evt;
                end
            join_any
            repeat(5) @(posedge refm.misc_if.clock); //5 cycles delay for finish stuff. 5 is haphazard value

            p_sequencer.svr_port_in1_real_sqr.stop_sequences();
            p_sequencer.svr_port_in1_imag_sqr.stop_sequences();
            p_sequencer.svr_port_in2_real_sqr.stop_sequences();
            p_sequencer.svr_port_in2_imag_sqr.stop_sequences();
            p_sequencer.svr_port_in3_real_sqr.stop_sequences();
            p_sequencer.svr_port_in3_imag_sqr.stop_sequences();
            p_sequencer.svr_port_in4_real_sqr.stop_sequences();
            p_sequencer.svr_port_in4_imag_sqr.stop_sequences();
            p_sequencer.svr_port_outStrm_sqr.stop_sequences();
            p_sequencer.control_sqr.stop_sequences();
            disable fork;
                                                                                                    
            starting_phase.drop_objection(this);                                                    
                                                                                                    
        endtask                                                                                     
    endclass                                                                                        
                                                                                                    
`endif                                                                                              
