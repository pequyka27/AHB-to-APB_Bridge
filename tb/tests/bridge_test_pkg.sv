`ifndef BRIDGE_TEST_PKG_SV
`define BRIDGE_TEST_PKG_SV

package bridge_test_pkg;
    import uvm_pkg::*;
    import bridge_config_pkg::*;
    import ahb_agent_pkg::*;
    import apb_agent_pkg::*;
    import bridge_env_pkg::*;
    import bridge_seq_pkg::*;

    localparam TIMEOUT = 10ms;

    `include "uvm_macros.svh"

    `include "base_test.sv"
    `include "rand_test.sv"
    `include "size_lane_test.sv"
    `include "rd_wt_test.sv"
    `include "data_pattern_test.sv"
    `include "prot_test.sv"
    `include "zero_wait_test.sv"
    `include "heavy_wait_test.sv"
    `include "error_test.sv"
    `include "invalid_trans_test.sv"
    `include "regression_test.sv"

endpackage

`endif
