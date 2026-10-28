package bridge_config_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    
    parameter int unsigned ADDRWIDTH= 16;
    parameter bit REGISTER_RDATA= 1;
    parameter bit REGISTER_WDATA= 0;

    `include "env_config.sv"
    `include "agent_config.sv"
endpackage