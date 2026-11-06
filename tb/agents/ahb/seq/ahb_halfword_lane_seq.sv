`ifndef AHB_HALFWORD_LANE_SEQ_SV
`define AHB_HALFWORD_LANE_SEQ_SV

class ahb_halfword_lane_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_halfword_lane_seq)

    constraint c_halfword_lane {
        num_item== 4;
        size_mode== HALFWORD;
    }

    function new (string name= "ahb_halfword_lane_seq");
        super.new(name);
    endfunction

endclass

`endif
