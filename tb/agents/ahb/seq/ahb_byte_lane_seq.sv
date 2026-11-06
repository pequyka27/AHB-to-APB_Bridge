`ifndef AHB_BYTE_LANE_SEQ_SV
`define AHB_BYTE_LANE_SEQ_SV

class ahb_byte_lane_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_byte_lane_seq)

    constraint c_byte_lane {
        num_item== 4;
        size_mode== BYTE;
    }

    function new (string name= "ahb_byte_lane_seq");
        super.new(name);
    endfunction

endclass

`endif
