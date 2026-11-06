`ifndef APB_BASE_SEQ_SV
`define APB_BASE_SEQ_SV

class apb_base_seq extends uvm_sequence #(apb_seq_item);
    `uvm_object_utils(apb_base_seq)

    rand int unsigned error_rate;
    rand int unsigned min_wait, max_wait;

    constraint c_error_rate {
        error_rate inside {[0:100]};
        soft error_rate== 0.2;
        }
    constraint c_wait_cycle {
        min_wait>=0;
        max_wait>=min_wait;
        soft min_wait== 0;
        soft max_wait== 3;
        }


    function new (string name= "apb_base_seq");
        super.new(name);
    endfunction

    virtual task body();
        apb_seq_item item;

        forever begin
            item= apb_seq_item::type_id::create("item");
            start_item(item);

            if (!item.randomize() with {
                PSLVERR dist {1'b1:=error_rate};
                DELAY inside {[min_wait:max_wait]};
            })
                `uvm_fatal("RAND","apb item randomization failed");

            finish_item(item);
        end
    endtask
        
endclass

`endif
