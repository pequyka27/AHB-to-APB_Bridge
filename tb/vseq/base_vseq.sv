`ifndef BASE_VSEQ_SV
`define BASE_VSEQ_SV

class base_vseq extends uvm_sequence;
    `uvm_object_utils(base_vseq)

    ahb_base_seq hseq;
    apb_base_seq pseq;

    ahb_sequencer hsqr;
    apb_sequencer psqr;

    function new (string name= "base_vseq");
        super.new(name);
    endfunction

    virtual task body();
        hseq= ahb_base_seq::type_id::create("hseq");
        pseq= apb_base_seq::type_id::create("pseq");

        if (!hseq.randomize()) 
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        
        if (!pseq.randomize())
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});

        `uvm_info(get_type_name(), $sformatf("Running test"), UVM_MEDIUM)

        fork
            begin : responder_scope
                fork
                    pseq.start(psqr);
                join_none

                hseq.start(hsqr);

                pseq.kill();
                disable fork;
            end
        join
    endtask
endclass

`endif
