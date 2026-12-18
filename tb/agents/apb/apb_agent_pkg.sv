`ifndef APB_AGENT_PKG_SV
`define APB_AGENT_PKG_SV

package apb_agent_pkg;
    import uvm_pkg::*;
    import bridge_config_pkg::*;
    `include "uvm_macros.svh"

    typedef virtual apb_if #(ADDRWIDTH) apb_vif_t;

    `include "apb_seq_item.sv"

    `include "seq/apb_base_seq.sv"
    `include "seq/apb_child_seqs.sv"

    `include "apb_sequencer.sv"
    `include "apb_driver.sv"
    `include "apb_monitor.sv"
    `include "apb_agent.sv"
    
endpackage

`endif
