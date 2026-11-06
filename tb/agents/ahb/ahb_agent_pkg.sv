package ahb_agent_pkg;
    import uvm_pkg::*;
    import bridge_config_pkg::*;
    `include "uvm_macros.svh"

    localparam logic[1:0] AHB_IDLE= 2'b00;
    localparam logic[1:0] AHB_BUSY= 2'b01;
    localparam logic[1:0] AHB_NONSEQ= 2'b10;
    localparam logic[1:0] AHB_SEQ= 2'b11;

    typedef virtual ahb_if #(ADDRWIDTH) ahb_vif_t;
    typedef enum {BYTE= 2'b00, HALFWORD= 2'b01, WORD= 2'b10, RAND} ahb_size_e;

    `include "ahb_seq_item.sv"
    

    `include "seq/ahb_base_seq.sv"
    `include "seq/ahb_byte_lane_seq.sv"
    `include "seq/ahb_halfword_lane_seq.sv"
    `include "seq/ahb_word_lane_seq.sv"
    `include "seq/ahb_privilege_prot_seq.sv"
    `include "seq/ahb_invalid_trans_seq.sv"

    `include "ahb_sequencer.sv"
    `include "ahb_driver.sv"
    `include "ahb_monitor.sv"
    `include "ahb_agent.sv"
    
endpackage
