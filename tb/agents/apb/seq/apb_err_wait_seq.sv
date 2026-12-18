`ifndef APB_ERR_WAIT_SEQ_SV
`define APB_ERR_WAIT_SEQ_SV

class apb_err_wait_seq extends apb_base_seq;
    `uvm_component_utils(apb_err_wait_seq)

    constraint c_err_wait {
        error_rate== 100;
        min_wait inside {[1:4]};
        max_wait inside {[4:8]};
    }

    function new (string name= "apb_err_wait_seq", uvm_component parent= null);
        super.new(name, parent);
    endfunction

endclass

`endif
