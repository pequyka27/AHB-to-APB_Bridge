`ifndef AHB_INVALID_TRANS_SEQ_SV
`define AHB_INVALID_TRANS_SEQ_SV

class ahb_invalid_trans_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_invalid_trans_seq)

    constraint c_invalid_trans {
        trans_valid_rate== 90;
        select_rate== 90;
    }

    function new (string name= "ahb_invalid_trans_seq");
        super.new(name);
    endfunction
        
endclass

`endif
