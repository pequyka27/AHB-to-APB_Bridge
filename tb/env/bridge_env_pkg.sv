package bridge_env_pkg;
    import uvm_pkg::*;
    import bridge_config_pkg::*;
    import ahb_agent_pkg::*;
    import apb_agent_pkg::*;

    `include "uvm_macros.svh"

    `include "bridge_predictor.sv"
    `include "bridge_comparator.sv"
    `include "bridge_scoreboard.sv"
    `include "bridge_env.sv"
endpackage