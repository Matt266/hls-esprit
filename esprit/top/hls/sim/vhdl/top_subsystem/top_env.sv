//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
//Tool Version Limit: 2024.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef TOP_ENV__SV                                                                                   
    `define TOP_ENV__SV                                                                               
                                                                                                                    
                                                                                                                    
    class top_env extends uvm_env;                                                                          
                                                                                                                    
        top_virtual_sequencer top_virtual_sqr;                                                      
        top_config top_cfg;                                                                         
                                                                                                                    
        svr_pkg::svr_env#(16) env_master_svr_in1_real;
        svr_pkg::svr_env#(16) env_master_svr_in1_imag;
        svr_pkg::svr_env#(16) env_master_svr_in2_real;
        svr_pkg::svr_env#(16) env_master_svr_in2_imag;
        svr_pkg::svr_env#(16) env_master_svr_in3_real;
        svr_pkg::svr_env#(16) env_master_svr_in3_imag;
        svr_pkg::svr_env#(16) env_master_svr_in4_real;
        svr_pkg::svr_env#(16) env_master_svr_in4_imag;
        svr_pkg::svr_env#(33) env_slave_svr_outStrm;
        axi_pkg::axi_env#(7,4,4,3,1) axi_lite_control;
                                                                                                                    
        top_reference_model   refm;                                                                         
                                                                                                                    
        top_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(top_env)                                                                 
        `uvm_field_object (env_master_svr_in1_real,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_in1_imag,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_in2_real,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_in2_imag,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_in3_real,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_in3_imag,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_in4_real,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_in4_imag,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_outStrm,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (top_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (top_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "top_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void top_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        top_cfg = top_config::type_id::create("top_cfg", this);                           
                                                                                                                    
        top_cfg.port_in1_real_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_in1_real  = svr_env#(16)::type_id::create("env_master_svr_in1_real", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_in1_real*", "cfg", top_cfg.port_in1_real_cfg);
        top_cfg.port_in1_real_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_in1_real_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_in1_real_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_in1_real_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 
        top_cfg.port_in1_imag_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_in1_imag  = svr_env#(16)::type_id::create("env_master_svr_in1_imag", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_in1_imag*", "cfg", top_cfg.port_in1_imag_cfg);
        top_cfg.port_in1_imag_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_in1_imag_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_in1_imag_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_in1_imag_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 
        top_cfg.port_in2_real_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_in2_real  = svr_env#(16)::type_id::create("env_master_svr_in2_real", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_in2_real*", "cfg", top_cfg.port_in2_real_cfg);
        top_cfg.port_in2_real_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_in2_real_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_in2_real_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_in2_real_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 
        top_cfg.port_in2_imag_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_in2_imag  = svr_env#(16)::type_id::create("env_master_svr_in2_imag", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_in2_imag*", "cfg", top_cfg.port_in2_imag_cfg);
        top_cfg.port_in2_imag_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_in2_imag_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_in2_imag_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_in2_imag_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 
        top_cfg.port_in3_real_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_in3_real  = svr_env#(16)::type_id::create("env_master_svr_in3_real", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_in3_real*", "cfg", top_cfg.port_in3_real_cfg);
        top_cfg.port_in3_real_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_in3_real_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_in3_real_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_in3_real_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 
        top_cfg.port_in3_imag_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_in3_imag  = svr_env#(16)::type_id::create("env_master_svr_in3_imag", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_in3_imag*", "cfg", top_cfg.port_in3_imag_cfg);
        top_cfg.port_in3_imag_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_in3_imag_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_in3_imag_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_in3_imag_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 
        top_cfg.port_in4_real_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_in4_real  = svr_env#(16)::type_id::create("env_master_svr_in4_real", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_in4_real*", "cfg", top_cfg.port_in4_real_cfg);
        top_cfg.port_in4_real_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_in4_real_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_in4_real_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_in4_real_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 
        top_cfg.port_in4_imag_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_in4_imag  = svr_env#(16)::type_id::create("env_master_svr_in4_imag", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_in4_imag*", "cfg", top_cfg.port_in4_imag_cfg);
        top_cfg.port_in4_imag_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_in4_imag_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_in4_imag_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_in4_imag_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 
        top_cfg.port_outStrm_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_outStrm  = svr_env#(33)::type_id::create("env_slave_svr_outStrm", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_outStrm*", "cfg", top_cfg.port_outStrm_cfg);
        top_cfg.port_outStrm_cfg.prt_type = svr_pkg::AXIS;
        top_cfg.port_outStrm_cfg.is_active = svr_pkg::SVR_ACTIVE;
        top_cfg.port_outStrm_cfg.spec_cfg = svr_pkg::NORMAL;
        top_cfg.port_outStrm_cfg.reset_level = svr_pkg::RESET_LEVEL_LOW;
 

        top_cfg.control_cfg.set_default();
        top_cfg.control_cfg.drv_type = axi_pkg::MASTER;
        top_cfg.control_cfg.reset_level = axi_pkg::RESET_LEVEL_LOW;
        uvm_config_db#(axi_pkg::axi_cfg)::set(this, "axi_lite_control*", "cfg", top_cfg.control_cfg);
        axi_lite_control = axi_pkg::axi_env#(7,4,4,3,1)::type_id::create("axi_lite_control", this);



        refm = top_reference_model::type_id::create("refm", this);


        uvm_config_db#(top_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = top_subsystem_monitor::type_id::create("subsys_mon", this);


        top_virtual_sqr = top_virtual_sequencer::type_id::create("top_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void top_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        top_virtual_sqr.svr_port_in1_real_sqr = env_master_svr_in1_real.m_agt.sqr;
        env_master_svr_in1_real.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_in1_real_imp);
 
        top_virtual_sqr.svr_port_in1_imag_sqr = env_master_svr_in1_imag.m_agt.sqr;
        env_master_svr_in1_imag.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_in1_imag_imp);
 
        top_virtual_sqr.svr_port_in2_real_sqr = env_master_svr_in2_real.m_agt.sqr;
        env_master_svr_in2_real.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_in2_real_imp);
 
        top_virtual_sqr.svr_port_in2_imag_sqr = env_master_svr_in2_imag.m_agt.sqr;
        env_master_svr_in2_imag.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_in2_imag_imp);
 
        top_virtual_sqr.svr_port_in3_real_sqr = env_master_svr_in3_real.m_agt.sqr;
        env_master_svr_in3_real.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_in3_real_imp);
 
        top_virtual_sqr.svr_port_in3_imag_sqr = env_master_svr_in3_imag.m_agt.sqr;
        env_master_svr_in3_imag.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_in3_imag_imp);
 
        top_virtual_sqr.svr_port_in4_real_sqr = env_master_svr_in4_real.m_agt.sqr;
        env_master_svr_in4_real.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_in4_real_imp);
 
        top_virtual_sqr.svr_port_in4_imag_sqr = env_master_svr_in4_imag.m_agt.sqr;
        env_master_svr_in4_imag.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_in4_imag_imp);
 
        top_virtual_sqr.svr_port_outStrm_sqr = env_slave_svr_outStrm.s_agt.sqr;
        env_slave_svr_outStrm.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_outStrm_imp);
 
        if(top_cfg.control_cfg.drv_type==axi_pkg::MASTER ||top_cfg.control_cfg.drv_type==axi_pkg::SLAVE)
            top_virtual_sqr.control_sqr = axi_lite_control.vsqr;
        axi_lite_control.item_wtr_port.connect(subsys_mon.control_wtr_imp);
        axi_lite_control.item_rtr_port.connect(subsys_mon.control_rtr_imp);
        refm.top_cfg = top_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task top_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "top_env is running", UVM_LOW)
    endtask


`endif
