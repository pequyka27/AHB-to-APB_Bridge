`ifndef APB_ERR_NO_WAIT_SEQ_SV
`define APB_ERR_NO_WAIT_SEQ_SV

class apb_err_no_wait_seq extends apb_base_seq;
    `uvm_component_utils(apb_err_no_wait_seq)

    constraint c_err_no_wait {
        error_rate== 100;
        min_wait== 0;
        max_wait== 0;
    }

    function new (string name= "apb_err_no_wait_seq", uvm_component parent= null);
        super.new(name, parent);
    endfunction

endclass

`endif
