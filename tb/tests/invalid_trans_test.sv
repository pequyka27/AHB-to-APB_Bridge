`ifndef INVALID_TRANS_TEST_SV
`define INVALID_TRANS_TEST_SV

class invalid_trans_test extends base_test;
    `uvm_component_utils(invalid_trans_test)

    function new (string name = "invalid_trans_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        ahb_base_seq::type_id::set_type_override(ahb_high_invalid_trans_seq::get_type());
        apb_base_seq::type_id::set_type_override(apb_no_err_seq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
