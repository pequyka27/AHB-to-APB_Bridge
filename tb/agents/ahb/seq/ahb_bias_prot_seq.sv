`ifndef AHB_BIAS_PROT_SEQ_SV
`define AHB_BIAS_PROT_SEQ_SV

class ahb_bias_prot_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_bias_prot_seq)

    constraint c_privilege_prot {
        num_item inside {[5:10]};
        select_rate== 100;
        trans_valid_rate== 100;
        force_aligned== 1;
        prot_bias[1]== 1;
    }

    function new (string name= "ahb_bias_prot_seq");
        super.new(name);
    endfunction
        
endclass

`endif
