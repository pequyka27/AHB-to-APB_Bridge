`ifndef DUMMY_TEST_SV
`define DUMMY_TEST_SV

class dummy_test extends uvm_test;
    `uvm_component_utils(dummy_test)

    bridge_env env;

    function new (string name= "dummy_test", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env= bridge_env::type_id::create("env", this);

    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

    endfunction
    


    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);

        uvm_top.print_topology();
        uvm_top.set_report_max_quit_count(10);
    endfunction


    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        phase.raise_objection(this);

        `uvm_info(get_type_name(), "Starting dummy vseq...", UVM_MEDIUM)
        //vseq
        `uvm_info(get_type_name(), "dummy vseq finished!", UVM_MEDIUM)

        #100ns;
        phase.drop_objection(this);
    endtask
endclass

`endif