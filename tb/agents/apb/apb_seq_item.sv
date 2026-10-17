`ifndef APB_SEQ_ITEM
`define APB_SEQ_ITEM

class apb_seq_item extends uvm_sequence_item;
    `uvm_object_utils(apb_seq_item)

    rand logic          [31:0]  PRDATA;   // Read data for each APB slave
    rand logic                  PSLVERR;  // Error state for each APB slave  
    rand int unsigned           DELAY;

    logic                       PREADY;   // Ready for each APB slave
    logic                       PCLKEN;   // APB clock enable signal
                                            
    logic               [15:0]  PADDR;    // APB Address
    logic                       PENABLE;  // APB Enable
    logic                       PWRITE;   // APB Write
    logic               [3:0]   PSTRB;    // APB Byte Strobe
    logic               [2:0]   PPROT;    // APB Prot
    logic               [31:0]  PWDATA;   // APB write data
    logic                       PSEL;     // APB Select
    logic                       APBACTIVE;// APB bus is active;for clock gating

    constraint c_delay {DELAY inside {[0:5]};}

    function new (string name= "apb_seq_item");
        super.new(name);
    endfunction
        
endclass

`endif
