`ifndef DATA_PATTERN_TEST_SV
`define DATA_PATTERN_TEST_SV

class data_pattern_test extends base_test;
    `uvm_component_utils(data_pattern_test)

    function new (string name = "data_pattern_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        ahb_base_seq::type_id::set_type_override(ahb_data_pattern_seq::get_type());
        apb_base_seq::type_id::set_type_override(apb_no_err_seq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
