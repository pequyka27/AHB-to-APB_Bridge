`ifndef AHB_WORD_LANE_SEQ_SV
`define AHB_WORD_LANE_SEQ_SV

class ahb_word_lane_seq extends uvm_sequence #(ahb_seq_item);
    `uvm_object_utils(ahb_word_lane_seq)

    constraint c_word_lane {
        num_item== 4;
        size_mode== WORD;
    }

    function new (string name= "ahb_word_lane_seq");
        super.new(name);
    endfunction
        
endclass

`endif
