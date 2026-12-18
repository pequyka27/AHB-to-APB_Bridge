`ifndef APB_LONG_WAIT_SEQ_SV
`define APB_LONG_WAIT_SEQ_SV

class apb_long_wait_seq extends apb_base_seq;
    `uvm_component_utils(apb_long_wait_seq)

    constraint c_long_wait {
        error_rate== 0;
        min_wait inside {[5:10]};
        max_wait inside {[10:15]};
    }

    function new (string name= "apb_long_wait_seq", uvm_component parent= null);
        super.new(name, parent);
    endfunction

endclass

`endif
