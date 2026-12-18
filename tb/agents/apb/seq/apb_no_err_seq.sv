`ifndef APB_NO_ERR_SEQ_SV
`define APB_NO_ERR_SEQ_SV

class apb_no_err_seq extends apb_base_seq;
    `uvm_component_utils(apb_no_err_seq)

    constraint c_no_err {
        error_rate== 0;
        min_wait inside {[0:3]};
    }

    function new (string name= "apb_no_err_seq", uvm_component parent= null);
        super.new(name, parent);
    endfunction

endclass

`endif
