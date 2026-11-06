`ifndef AHB_PRIVILEGE_PROT_SEQ_SV
`define AHB_PRIVILEGE_PROT_SEQ_SV

class ahb_privilege_prot_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_privilege_prot_seq)

    constraint c_privilege_prot {
        prot_bias[1] ==1;
    }

    function new (string name= "ahb_privilege_prot_seq");
        super.new(name);
    endfunction
        
endclass

`endif
