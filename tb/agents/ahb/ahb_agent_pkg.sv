package ahb_agent_pkg;
    import uvm_pkg::*;
    import bridge_config_pkg::*;

    localparam logic[1:0] AHB_IDLE= 2'b00;
    localparam logic[1:0] AHB_BUSY= 2'b01;
    localparam logic[1:0] AHB_NONSEQ= 2'b10;
    localparam logic[1:0] AHB_SEQ= 2'b11;

    `include "uvm_macros.svh"
    
    `include "ahb_seq_item.sv"
    `include "ahb_sequence.sv"
    `include "ahb_sequencer.sv"
    `include "ahb_driver.sv"
    `include "ahb_agent.sv"    

endpackage
