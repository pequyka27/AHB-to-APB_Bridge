`ifndef BRIDGE_SEQ_PKG_SV
`define BRIDGE_SEQ_PKG_SV

package bridge_seq_pkg;
    import uvm_pkg::*;
    import ahb_agent_pkg::*;
    import apb_agent_pkg::*;
    import bridge_env_pkg::*;

    `include "uvm_macros.svh"

    `include "base_vseq.sv"
    `include "regression_vseq.sv"

endpackage

`endif
