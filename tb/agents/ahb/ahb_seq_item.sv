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

    virtual function void do_copy(uvm_object rhs);
        ahb_seq_item rhs_;
        super.do_copy(rhs);

        if (!$cast(rhs_,rhs))
            `uvm_fatal("COPY","Cannot cast to ahb_seq_item")

        this.HADDR= rhs.HADDR;
        this.HTRANS= rhs.HTRANS;
        this.HSIZE= rhs.HSIZE;
        this.HPROT= rhs.HPROT;
        this.HWRITE= rhs.HWRITE;
        this.HWDATA= rhs.HWDATA;
        this.HRDATA= rhs.HRDATA;
        this.HRESP= rhs.HRESP;
    endfunction
        
endclass

`endif
