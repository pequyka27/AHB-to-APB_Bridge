`ifndef AHB_SEQ_ITEM
`define AHB_SEQ_ITEM

class ahb_seq_item extends uvm_sequence_item;
    `uvm_object_utils(ahb_seq_item)
    rand logic           [15:0] HADDR;    // Address
    rand logic           [1:0]  HTRANS;   // Transfer control
    rand logic           [2:0]  HSIZE;    // Transfer size
    rand logic           [3:0]  HPROT;    // Protection control
    rand logic                  HWRITE;   // Write control
    rand logic           [31:0] HWDATA;   // Write data

    logic                [31:0] HRDATA;   // Read data output
    logic                       HRESP;    // Device response    

    function new (string name= "ahb_seq_item");
        super.new(name);
    endfunction
        
endclass

`endif
