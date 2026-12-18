`ifndef REGRESSION_TEST_SV
`define REGRESSION_TEST_SV

class regression_test extends base_test;
    `uvm_component_utils(regression_test)

    function new (string name = "regression_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        base_vseq::type_id::set_type_override(regression_vseq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
