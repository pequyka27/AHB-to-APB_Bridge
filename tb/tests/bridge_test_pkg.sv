package bridge_test_pkg;
    import uvm_pkg::*;
    import bridge_config_pkg::*;
    import ahb_agent_pkg::*;
    import apb_agent_pkg::*;
    import bridge_env_pkg::*;
    import bridge_seq_pkg::*;

    localparam TIMEOUT = 1ms;

    `include "uvm_macros.svh"

    `include "base_test.sv"
    `include "rand_test.sv"

endpackage