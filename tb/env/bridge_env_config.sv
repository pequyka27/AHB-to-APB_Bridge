`ifndef BRIDGE_ENV_CONFIG_SV
`define BRIDGE_ENV_CONFIG_SV

class bridge_env_config extends uvm_object;
    `uvm_object_utils(bridge_env_config)

    int unsigned ADDRWIDTH = 16;
    bit REGISTER_RDATA = 1;
    bit REGISTER_WDATA = 0;

    uvm_active_passive_enum is_active_ahb = UVM_ACTIVE;
    uvm_active_passive_enum is_active_apb = UVM_ACTIVE;

    function new (string name= "bridge_env_config");
        super.new(name);
    endfunction

endclass

`endif