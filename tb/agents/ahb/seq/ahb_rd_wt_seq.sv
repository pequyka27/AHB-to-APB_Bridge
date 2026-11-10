`ifndef AHB_RD_WT_SEQ_SV
`define AHB_RD_WT_SEQ_SV

class ahb_rd_wt_seq extends ahb_base_seq;
    `uvm_object_utils(ahb_rd_wt_seq)

    constraint c_rd_wt {
        num_item inside {[10:20]};
        select_rate== 100;
        trans_valid_rate== 100;
        force_aligned== 1;
    }

    function new (string name= "ahb_rd_wt_seq");
        super.new(name);
    endfunction

    virtual task generate_items();
        bit [7:0] rd_wt_stream;

        rd_wt_stream = 8'b1100_1100;

        for (int i=0; i<num_item; i++) begin
            wt_rate= (rd_wt_stream[0])? 100:0;
            send_one_item();

            rd_wt_stream= {rd_wt_stream[0], rd_wt_stream[7:1]};
        end
    endtask
        
endclass

`endif
