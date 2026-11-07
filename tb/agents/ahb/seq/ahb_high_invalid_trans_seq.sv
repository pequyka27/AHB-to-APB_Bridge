`ifndef AHB_HIGH_INVALID_TRANS_SEQ_SV
`define AHB_HIGH_INVALID_TRANS_SEQ_SV

class ahb_high_invalid_trans_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_high_invalid_trans_seq)

    constraint c_invalid_trans {
        num_item inside {[50:100]};
        trans_valid_rate== 20;
        select_rate== 20;
    }

    function new (string name= "ahb_high_invalid_trans_seq");
        super.new(name);
    endfunction
        
endclass

`endif
