`ifndef AHB_BYTE_LANE_SEQ_SV
`define AHB_BYTE_LANE_SEQ_SV

class ahb_byte_lane_seq extends uvm_sequence #(ahb_seq_item);
    `uvm_object_utils(ahb_byte_lane_seq)

    function new (string name= "ahb_byte_lane_seq");
        super.new(name);
    endfunction

    virtual task body();
        ahb_seq_item item;

        for (int i=0; i<8; i++) begin
            item= ahb_seq_item::type_id::create("item");

            start_item(item);

            if (!item.randomize() with {
                HTRANS     == AHB_NONSEQ;
                HWRITE     == (i<4)? 1'b1:1'b0;
                HSIZE      == 0; //byte
                HADDR[1:0] == 2'b00+i%4; //4 lanes to choose
            }) 
            begin
                `uvm_fatal("RAND","AHB item randomization failed");
            end
            
            finish_item(item);
        end

    endtask
        
endclass

`endif
