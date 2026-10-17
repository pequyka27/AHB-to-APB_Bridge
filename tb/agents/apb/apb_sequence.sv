`ifndef APB_SEQUENCE_SV
`define APB_SEQUENCE_SV

class apb_sequence extends uvm_sequence #(apb_seq_item);
    `uvm_object_utils(apb_sequence)

    rand int unsigned NUM_TX=10;

    constraint c_num_tx {NUM_TX inside {[1:100]};}


    function new (string name= "apb_sequence");
        super.new(name);
    endfunction

    virtual task body();
        apb_seq_item item;

        repeat (NUM_TX) begin
            item= apb_seq_item::type_id::create("item");

            start_item(item);

            if (!item.randomize() with {
                PSLVERR== 1'b0;
            })
                `uvm_fatal("RAND","APB item randomization failed");

            finish_item(item);
        end
    endtask
        
endclass

`endif
