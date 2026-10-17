`ifndef AHB_SEQUENCE_SV
`define AHB_SEQUENCE_SV

class ahb_sequence extends uvm_sequence #(ahb_seq_item);
    `uvm_object_utils(ahb_sequence)

    rand int unsigned NUM_TX=10;

    constraint c_num_tx {NUM_TX inside {[1:100]};}


    function new (string name= "ahb_sequence");
        super.new(name);
    endfunction

    virtual task body();
        ahb_seq_item item;

        repeat (NUM_TX) begin
            item= ahb_seq_item::type_id::create("item");

            start_item(item);

            if (!item.randomize() with {
                HTRANS== AHB_NONSEQ;
            })
                `uvm_fatal("RAND","AHB item randomization failed");

            finish_item(item);
        end
    endtask
        
endclass

`endif
