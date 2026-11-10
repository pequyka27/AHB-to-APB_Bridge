`ifndef HEAVY_WAIT_TEST_SV
`define HEAVY_WAIT_TEST_SV

class heavy_wait_test extends base_test;
    `uvm_component_utils(heavy_wait_test)

    function new (string name = "heavy_wait_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        apb_base_seq::type_id::set_type_override(apb_heavy_wait_seq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
