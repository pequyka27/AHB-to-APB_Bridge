`ifndef BRIDGE_ENV_SV
`define BRIDGE_ENV_SV

class bridge_env extends uvm_env;
    `uvm_component_utils(bridge_env);

    ahb_agent ahb;
    apb_agent apb;

    function new (string name= "bridge_env", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        ahb= ahb_agent::type_id::create("ahb",this);
        apb= apb_agent::type_id::create("apb",this);
    endfunction

    virtual function void connect_phase (uvm_phase phase);
        super.connect_phase (phase);

    endfunction

endclass

`endif