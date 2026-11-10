`ifndef BASE_TEST_SV
`define BASE_TEST_SV

class base_test extends uvm_test;
    `uvm_component_utils(base_test)

    env_config cfg;
    bridge_env env;
    base_vseq vseq;

    function new (string name= "base_test", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        cfg= env_config::type_id::create("cfg");
        cfg.apb_agent_config= agent_config::type_id::create("apb_agent_config");
        cfg.ahb_agent_config= agent_config::type_id::create("ahb_agent_config");

        cfg.apb_agent_config.is_active= UVM_ACTIVE;
        cfg.ahb_agent_config.is_active= UVM_ACTIVE;
    
        uvm_config_db #(env_config)::set(this, "env", "cfg", cfg);

        env= bridge_env::type_id::create("env", this);
        vseq= base_vseq::type_id::create("vseq");
    endfunction    

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        vseq.hsqr= env.ahb.sqr;
        vseq.psqr= env.apb.sqr;
    endfunction

    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);

        uvm_top.print_topology();
        uvm_top.set_report_max_quit_count(10);
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        phase.raise_objection(this);

        `uvm_info(get_type_name(), $sformatf("Starting %s...", get_type_name()), UVM_MEDIUM)

        fork
            begin
                vseq.start(null);
                `uvm_info(get_type_name(), $sformatf("%s finished!", get_type_name()), UVM_MEDIUM)
            end
            begin
                #(TIMEOUT);
                `uvm_fatal("TIMEOUT","Item transfer did not finish")
            end
        join_any
        disable fork;
        
        #100ns;
        phase.drop_objection(this);
    endtask
endclass

`endif
