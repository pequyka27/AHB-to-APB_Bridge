`ifndef RD_WT_TEST_SV
`define RD_WT_TEST_SV

class rd_wt_test extends base_test;
    `uvm_component_utils(rd_wt_test)

    function new (string name = "rd_wt_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        ahb_base_seq::type_id::set_type_override(ahb_rd_wt_seq::get_type());
        apb_base_seq::type_id::set_type_override(apb_no_err_seq::get_type());
        super.build_phase(phase);
    endfunction

endclass

`endif
