`ifndef BASE_VSEQ_SV
`define BASE_VSEQ_SV

class base_vseq extends uvm_sequence;
    `uvm_object_utils(base_vseq)

    uvm_event ev_item_done;

    ahb_rand_seq hseq;
    apb_rand_seq pseq;

    ahb_sequencer hsqr;
    apb_sequencer psqr;

    int unsigned ahb_item_cnt;

    function new (string name= "base_vseq");
        super.new(name);
    endfunction

    virtual task body();
        ev_item_done= uvm_event_pool::get_global("ev_item_done");

        hseq= ahb_sequence::type_id::create("hseq");
        pseq= apb_sequence::type_id::create("pseq");

        if (!hseq.randomize()) 
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        

        if (!pseq.randomize())
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});

        `uvm_info(get_type_name(), $sformatf("Running test with %0d transactions", item_count), UVM_MEDIUM)

        fork
            begin
                hseq.start(hsqr);
            end
            begin
                pseq.start(psqr);

                ev_item_done.wait_trigger();
                ahb_item_cnt= ev_item_done.get_trigger_data();
                #(100ns);
            end
        join_any
        disable fork;
    endtask
endclass

`endif
