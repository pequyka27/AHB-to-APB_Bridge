`ifndef BASE_VSEQ_SV
`define BASE_VSEQ_SV

class base_vseq extends uvm_sequence;
    `uvm_object_utils(base_vseq)

    ahb_sequence hseq;
    apb_sequence pseq;

    ahb_sequencer hsqr;
    apb_sequencer psqr;

    function new (string name= "base_vseq");
        super.new(name);
    endfunction

    virtual task pre_body();
        hseq= ahb_sequence::type_id::create("hseq");
        pseq= apb_sequence::type_id::create("pseq");
    endtask

endclass

`endif
