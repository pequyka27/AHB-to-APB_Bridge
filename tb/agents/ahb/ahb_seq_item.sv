`ifndef AHB_SEQ_ITEM
`define AHB_SEQ_ITEM

class ahb_seq_item extends uvm_sequence_item;
    `uvm_object_utils(ahb_seq_item)
    rand logic           [ADDRWIDTH-1:0] HADDR;    // Address
    rand logic           [1:0]  HTRANS;   // Transfer control
    rand logic           [2:0]  HSIZE;    // Transfer size
    rand logic           [3:0]  HPROT;    // Protection control
    rand logic                  HWRITE;   // Write control
    rand logic           [31:0] HWDATA;   // Write data

    logic                [31:0] HRDATA;   // Read data output
    logic                       HRESP;    // Device response    

    constraint c_legal_size {HSIZE inside {[0:2]};}
    constraint c_aligned_addr {HADDR%(1<<HSIZE) == 0;}

    function new (string name= "ahb_seq_item");
        super.new(name);
    endfunction

    virtual function void do_copy(uvm_object rhs);
        ahb_seq_item rhs_;
        super.do_copy(rhs);

        if (!$cast(rhs_,rhs))
            `uvm_fatal("COPY","Cannot cast to ahb_seq_item")

        this.HADDR= rhs_.HADDR;
        this.HTRANS= rhs_.HTRANS;
        this.HSIZE= rhs_.HSIZE;
        this.HPROT= rhs_.HPROT;
        this.HWRITE= rhs_.HWRITE;
        this.HWDATA= rhs_.HWDATA;
        this.HRDATA= rhs_.HRDATA;
        this.HRESP= rhs_.HRESP;
    endfunction

    virtual function logic do_compare(uvm_object rhs, uvm_comparer comparer);
        ahb_seq_item rhs_;

        if (!$cast(rhs_,rhs))
            return 1'b0;

        return (super.do_compare(rhs, comparer) &&
                this.HADDR=== rhs_.HADDR &&
                this.HTRANS=== rhs_.HTRANS &&
                this.HSIZE=== rhs_.HSIZE &&
                this.HPROT=== rhs_.HPROT &&
                this.HWRITE=== rhs_.HWRITE &&
                this.HWDATA=== rhs_.HWDATA &&
                this.HRDATA=== rhs_.HRDATA &&
                this.HRESP=== rhs_.HRESP);
    endfunction
        
endclass

`endif
