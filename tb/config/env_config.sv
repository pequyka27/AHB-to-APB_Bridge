`ifndef env_CONFIG_SV
`define env_CONFIG_SV

class env_config extends uvm_object;
    `uvm_object_utils(env_config)

    uvm_active_passive_enum is_active_ahb = UVM_ACTIVE;
    uvm_active_passive_enum is_active_apb = UVM_ACTIVE;

    agent_config apb_agent_config;
    agent_config ahb_agent_config;

    function new (string name= "env_config");
        super.new(name);
    endfunction

endclass

`endif
