`ifndef ERROR_TEST_SV
`define ERROR_TEST_SV

class error_test extends base_test;
    `uvm_component_utils(error_test)

    function new (string name = "error_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        apb_base_seq::type_id::set_type_override(apb_err_with_wait_seq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
