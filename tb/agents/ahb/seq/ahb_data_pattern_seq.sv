`ifndef AHB_DATA_PATTERN_SEQ_SV
`define AHB_DATA_PATTERN_SEQ_SV

class ahb_data_pattern_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_data_pattern_seq)

    constraint c_data_pattern {
        num_item== 70;
        size_mode== WORD;
        force_aligned== 1;
        wt_rate== 100;
        select_rate== 100;
        trans_valid_rate== 100;
    }

    function new (string name= "ahb_data_pattern_seq");
        super.new(name);
    endfunction

    virtual task generate_items();
        force_wdata = 1;

        for (int i=0; i<num_item; i++) begin
            case (i)
                0: rdata= 32'h0000_0000;
                1: rdata= 32'hFFFF_FFFF;
                2: rdata= 32'hAAAA_AAAA;
                3: rdata= 32'h5555_5555;
                4: rdata= 32'hA1B2_C3D4;
                5: rdata= 32'h5E4D_3C2B;
                default: begin
                    if (i < 38)
                        rdata = 32'h0000_0001 << (i - 6);
                    else
                        rdata = ~(32'h0000_0001 << (i - 38));
                end
            endcase
            send_one_item();
        end
    endtask
        
endclass

`endif
