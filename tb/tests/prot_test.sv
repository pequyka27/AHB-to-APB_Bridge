`ifndef PROT_TEST_SV
`define PROT_TEST_SV

class prot_test extends base_test;
    `uvm_component_utils(prot_test)

    function new (string name = "prot_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        ahb_base_seq::type_id::set_type_override(ahb_bias_prot_seq::get_type());
        apb_base_seq::type_id::set_type_override(apb_no_err_seq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
