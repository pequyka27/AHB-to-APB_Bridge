`ifndef RAND_TEST_SV
`define RAND_TEST_SV

class rand_test extends base_test;
    `uvm_component_utils(rand_test)

    base_vseq vseq;

    function new (string name= "rand_test", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        vseq= base_vseq::type_id::create("vseq");
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        vseq.hsqr= env.ahb.sqr;
        vseq.psqr= env.apb.sqr;
        vseq.comparator = env.sb.comparator;
        vseq.ahb_vif = env.ahb.drv.vif;
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        phase.raise_objection(this);

        `uvm_info(get_type_name(), "Starting rand vseq...", UVM_MEDIUM)

        fork
            begin
                vseq.start(null);
                `uvm_info(get_type_name(), "rand vseq finished!", UVM_MEDIUM)
            end
            begin
                #(TIMEOUT);
                `uvm_fatal("TIMEOUT","Item transfer did not finish")
            end
        join_any
        disable fork;
        
        #100ns;
        phase.drop_objection(this);
    endtask
endclass


`endif
