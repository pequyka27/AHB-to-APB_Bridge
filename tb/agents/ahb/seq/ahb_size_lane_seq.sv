`ifndef AHB_SIZE_LANE_SEQ_SV
`define AHB_SIZE_LANE_SEQ_SV

class ahb_size_lane_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_size_lane_seq)

    constraint c_size_lane {
        force_aligned== 1;
        num_item== 14;
        select_rate== 100;
        trans_valid_rate== 100;
    }

    function new (string name= "ahb_size_lane_seq");
        super.new(name);
    endfunction

    virtual task generate_items();
        int unsigned lane_idx;
        force_addr= 1;
        
        for (int i=0 ; i<num_item; i++) begin
            lane_idx= i%7;

            if (lane_idx<4) begin
                size_mode= BYTE;
                start_addr= 'h1000+lane_idx;
            end
            else if (lane_idx<6) begin
                size_mode= HALFWORD;
                start_addr= 'h1000+ 2*(lane_idx-4);
            end
            else begin    
                size_mode= WORD;
                start_addr= 'h1000;
            end
            wt_rate= (i<7)? 100:0;

            send_one_item();
        end

    endtask

endclass

`endif
