`ifndef APB_AGENT_SV
`define APB_AGENT_SV

class apb_agent extends uvm_agent;
    `uvm_component_utils(apb_agent);

    uvm_analysis_port #(apb_seq_item) port;

    agent_config cfg;
    
    apb_sequencer sqr;
    apb_driver drv;
    apb_monitor mon;
    

    function new (string name= "apb_agent", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db #(agent_config)::get(this, "", "cfg", cfg))
            `uvm_fatal("CONFIG", {"Agent config not found at", get_full_name()});
        

        mon= apb_monitor::type_id::create("mon",this);
        if (cfg.is_active==UVM_ACTIVE) begin
            drv= apb_driver::type_id::create("drv", this);
            sqr= apb_sequencer::type_id::create("sqr", this);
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
