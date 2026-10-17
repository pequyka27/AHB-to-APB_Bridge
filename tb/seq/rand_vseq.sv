`ifndef RAND_VSEQ_SV
`define RAND_VSEQ_SV

class rand_vseq extends base_vseq;
    `uvm_object_utils(rand_vseq)

    function new(string name= "rand_vseq");
        super.new(name);
    endfunction

    virtual task body();
        int unsigned tx_count;

        if (!hseq.randomize()) 
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        tx_count= hseq.NUM_TX;

        if (!pseq.randomize() with {NUM_TX==tx_count;})
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});

        `uvm_info(get_type_name(), $sformatf("Running random stress with %0d transactions", tx_count), UVM_MEDIUM)

        fork
            begin
                hseq.start(hsqr);
            end
            begin
                pseq.start(psqr);
            end
        join

        `uvm_info(get_type_name(), "Random stress complete", UVM_MEDIUM)
    endtask
endclass

`endif
