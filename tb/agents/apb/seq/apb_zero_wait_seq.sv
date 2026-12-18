`ifndef APB_ZERO_WAIT_SEQ_SV
`define APB_ZERO_WAIT_SEQ_SV

class apb_zero_wait_seq extends apb_base_seq;
    `uvm_component_utils(apb_zero_wait_seq)

    constraint c_zero_wait {
        error_rate== 0;
        min_wait== 0;
        max_wait== 0;
    }

    function new (string name= "apb_zero_wait_seq", uvm_component parent= null);
        super.new(name, parent);
    endfunction

endclass

`endif
