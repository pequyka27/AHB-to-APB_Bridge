`ifndef AHB_AGENT_SV
`define AHB_AGENT_SV

class ahb_agent extends uvm_agent;
    `uvm_component_utils(ahb_agent);

    uvm_analysis_port #(ahb_seq_item) port;

    agent_config cfg;
    
    ahb_sequencer sqr;
    ahb_driver drv;
    ahb_monitor mon;
    

    function new (string name= "ahb_agent", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db #(agent_config)::get(this, "", "cfg", cfg))
            `uvm_fatal("CONFIG", {"Agent config not found at", get_full_name()});
        

        mon= ahb_monitor::type_id::create("mon",this);
        if (cfg.is_active==UVM_ACTIVE) begin
            drv= ahb_driver::type_id::create("drv", this);
            sqr= ahb_sequencer::type_id::create("sqr", this);
        end
    endfunction

    virtual function void connect_phase (uvm_phase phase);
        super.connect_phase(phase);

        port=mon.port;

        if (cfg.is_active==UVM_ACTIVE)
            drv.seq_item_port.connect(sqr.seq_item_export);

    endfunction

endclass

`endif
