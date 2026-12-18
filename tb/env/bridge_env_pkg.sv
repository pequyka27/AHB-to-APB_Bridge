`ifndef BRIDGE_ENV_PKG_SV
`define BRIDGE_ENV_PKG_SV

package bridge_env_pkg;
    import uvm_pkg::*;
    import bridge_config_pkg::*;
    import ahb_agent_pkg::*;
    import apb_agent_pkg::*;

    `include "uvm_macros.svh"

    `include "ahb_cov.sv"
    `include "apb_cov.sv"
    `include "bridge_predictor.sv"
    `include "bridge_comparator.sv"
    `include "bridge_scoreboard.sv"
    `include "bridge_env.sv"
endpackage

`endif
