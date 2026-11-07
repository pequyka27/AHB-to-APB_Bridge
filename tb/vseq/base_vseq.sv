`ifndef BASE_VSEQ_SV
`define BASE_VSEQ_SV

class base_vseq extends uvm_sequence;
    `uvm_object_utils(base_vseq)

    uvm_event ev_item_done;
    bridge_comparator comparator;
    ahb_vif_t ahb_vif;

    ahb_base_seq hseq;
    apb_base_seq pseq;

    ahb_sequencer hsqr;
    apb_sequencer psqr;

    function new (string name= "base_vseq");
        super.new(name);
    endfunction

    virtual task body();
        ev_item_done= uvm_event_pool::get_global("ev_item_done");
        if (comparator == null || ahb_vif == null)
            `uvm_fatal("VSEQ_CONFIG", "Comparator and AHB interface must be connected")
        comparator.start_batch();

        hseq= ahb_base_seq::type_id::create("hseq");
        pseq= apb_base_seq::type_id::create("pseq");

        if (!hseq.randomize()) 
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        

        if (!pseq.randomize())
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});

        `uvm_info(get_type_name(), $sformatf("Running test"), UVM_MEDIUM)

        // Keep the reactive APB sequence alive until stimulus and checking finish.
        fork
            begin : responder_scope
                fork
                    pseq.start(psqr);
                join_none

                hseq.start(hsqr);
                // Driver item_done means issued, not necessarily accepted/completed.
                // Allow the last address phase to be accepted, then drain data phase.
                do @(ahb_vif.mon_cb);
                while (ahb_vif.mon_cb.HREADY !== 1'b1);
                do @(ahb_vif.mon_cb);
                while (ahb_vif.mon_cb.HREADY !== 1'b1);

                comparator.set_expected_count(hseq.valid_item_count);
                ev_item_done.wait_on();
                pseq.kill();
                disable fork;
            end
        join
    endtask
endclass

`endif
