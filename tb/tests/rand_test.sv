`ifndef RAND_TEST_SV
`define RAND_TEST_SV

class rand_test extends base_test;
    `uvm_component_utils(rand_test)

    function new (string name= "rand_test", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        apb_base_seq::type_id::set_type_override(apb_no_err_seq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
