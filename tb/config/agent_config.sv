`ifndef AGENT_CONFIG_SV
`define AGENT_CONFIG_SV

class agent_config extends uvm_object;
    `uvm_object_utils(agent_config)

    uvm_active_passive_enum is_active = UVM_ACTIVE;

    function new (string name= "agent_config");
        super.new(name);
    endfunction

endclass

`endif
