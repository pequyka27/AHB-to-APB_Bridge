`ifndef APB_SEQ_ITEM
`define APB_SEQ_ITEM

class apb_seq_item extends uvm_sequence_item;
    `uvm_object_utils(apb_seq_item)

    rand logic          [31:0]          PRDATA;   // Read data for each APB slave
    rand logic                          PSLVERR;  // Error state for each APB slave  
    rand int unsigned                   DELAY;
    
    logic                               PREADY;   // Ready for each APB slave
    logic                               PCLKEN;   // APB clock enable signal                   
    logic               [ADDRWIDTH-1:0] PADDR;    // APB Address
    logic                               PENABLE;  // APB Enable
    logic                               PWRITE;   // APB Write
    logic               [3:0]           PSTRB;    // APB Byte Strobe
    logic               [2:0]           PPROT;    // APB Prot
    logic               [31:0]          PWDATA;   // APB write data
    logic                               PSEL;     // APB Select

    constraint c_delay {DELAY inside {[0:5]};}

    function new (string name= "apb_seq_item");
        super.new(name);
    endfunction

    virtual function bit do_compare(uvm_object rhs, uvm_comparer comparer);
        apb_seq_item rhs_;

        if (!$cast(rhs_,rhs))
            return 1'b0;

        return (super.do_compare(rhs, comparer) &&
                this.PRDATA=== rhs_.PRDATA &&
                this.PSLVERR=== rhs_.PSLVERR &&
                this.DELAY=== rhs_.DELAY &&
                this.PREADY=== rhs_.PREADY &&
                this.PCLKEN=== rhs_.PCLKEN &&
                this.PADDR=== rhs_.PADDR &&
                this.PENABLE=== rhs_.PENABLE &&
                this.PWRITE=== rhs_.PWRITE &&
                this.PSTRB=== rhs_.PSTRB &&
                this.PPROT=== rhs_.PPROT &&
                this.PWDATA=== rhs_.PWDATA &&
                this.PSEL===rhs_.PSEL);
    endfunction
        
endclass

`endif
