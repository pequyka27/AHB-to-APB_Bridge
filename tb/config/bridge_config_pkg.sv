`ifndef BRIDGE_CONFIG_PKG_SV
`define BRIDGE_CONFIG_PKG_SV

package bridge_config_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    
    parameter int unsigned ADDRWIDTH= 16;
    parameter bit REGISTER_RDATA= 1;
    parameter bit REGISTER_WDATA= 0;

    `include "agent_config.sv"
    `include "env_config.sv"
endpackage

`endif
