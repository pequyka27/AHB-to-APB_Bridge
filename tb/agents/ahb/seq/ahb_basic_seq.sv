`ifndef AHB_BASIC_SEQ_SV
`define AHB_BASIC_SEQ_SV

class ahb_basic_seq extends uvm_sequence #(ahb_seq_item);
    `uvm_object_utils(ahb_basic_seq)

    rand int unsigned NUM_TX=10;

    constraint c_num_tx {NUM_TX inside {[1:100]};}

    function new (string name= "ahb_basic_seq");
        super.new(name);
    endfunction

    virtual task body();
        ahb_seq_item item;

        repeat (NUM_TX) begin
            item= ahb_seq_item::type_id::create("item");

            start_item(item);

            if (!item.randomize() with {
                HTRANS  == AHB_NONSEQ;
                HSIZE   == 2;
                HADDR%4 == 0;
            })
                `uvm_fatal("RAND","AHB item randomization failed");

            finish_item(item);
        end
    endtask
        
endclass

`endif
