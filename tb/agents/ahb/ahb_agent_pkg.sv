package apb_agent_pkg;
    import uvm_pkg::*;
    import bridge_config_pkg::*;
    `include "uvm_macros.svh"

    localparam logic[1:0] AHB_IDLE= 2'b00;
    localparam logic[1:0] AHB_BUSY= 2'b01;
    localparam logic[1:0] AHB_NONSEQ= 2'b10;
    localparam logic[1:0] AHB_SEQ= 2'b11;

    typedef virtual apb_if #(ADDRWIDTH) apb_vif_t;

    `include "apb_seq_item.sv"
    `include "apb_sequence.sv"
    `include "apb_sequencer.sv"
    `include "apb_driver.sv"
    `include "apb_monitor.sv"
    `include "apb_agent.sv"
    
endpackage
