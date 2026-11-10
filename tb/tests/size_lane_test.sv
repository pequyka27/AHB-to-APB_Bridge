`ifndef SIZE_LANE_TEST_SV
`define SIZE_LANE_TEST_SV

class size_lane_test extends base_test;
    `uvm_component_utils(size_lane_test)

    function new (string name = "size_lane_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        ahb_base_seq::type_id::set_type_override(ahb_size_lane_seq::get_type());
        apb_base_seq::type_id::set_type_override(apb_no_err_seq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
