`ifndef AHB_BASE_SEQ_SV
`define AHB_BASE_SEQ_SV

class ahb_base_seq extends uvm_sequence #(ahb_seq_item);
    `uvm_object_utils(ahb_base_seq)

    rand int unsigned num_item; //num of transfer
    rand ahb_size_e size_mode;   //data width transfer
    rand bit force_aligned; //
    // rand bit[31:0] min_addr, max_addr;
    rand int unsigned wt_rate; //read rate
    rand bit[3:0] prot_bias; //protection mode priority
    rand int unsigned trans_valid_rate; //seq or non_seq rate
    rand int unsigned select_rate;

    bit use_prot_bias;
    bit force_addr=0;
    bit force_wdata;
    bit [ADDRWIDTH-1:0] start_addr;
    bit [31:0] rdata;
    int unsigned valid_item_count;

    constraint c_default {
        num_item inside {[0:5000]};
        wt_rate inside {[0:100]};
        trans_valid_rate inside {[0:100]};
        select_rate inside {[0:100]};

        soft num_item== 10;
        soft size_mode== RAND;
        soft force_aligned== 1'b1;
        soft wt_rate== 50;
        soft prot_bias== 2'b01;
        soft trans_valid_rate== 100;
        soft select_rate== 100;
    }

    function new (string name= "ahb_base_seq");
        super.new(name);
    endfunction

    virtual task pre_start();
        super.pre_start();
        valid_item_count = 0;
        set_response_queue_depth(-1);
    endtask

    virtual task body();
        fork
            generate_items();
            begin
                for (int i=0; i<num_item; i++) begin
                    uvm_sequence_item rsp;
                    get_response(rsp);
                end
            end
        join
    endtask

    virtual task generate_items();    
        for (int i=0; i<num_item; i++) begin
            send_one_item();
        end
    endtask

    task send_one_item();
        ahb_seq_item item;
        item= ahb_seq_item::type_id::create("item");

        start_item(item);
        randomize_item(item);
        finish_item(item);
        if (item.HSEL === 1'b1 && item.HTRANS[1] === 1'b1)
            valid_item_count++;
    endtask

    function void randomize_item(ahb_seq_item item);
        if (!std::randomize(use_prot_bias) with {use_prot_bias dist {1'b1:=80, 1'b0:=20};})
            `uvm_fatal("RAND","Prot bias randomization failed");

        if (!item.randomize() with {
            if (size_mode==RAND) {
                HSIZE inside {3'b000, 3'b001, 3'b010};
            } 
            else
                HSIZE== size_mode;

            if (force_aligned) {
                HADDR%(1<<HSIZE)== 0;
            }

            if (force_addr) {
                HADDR== start_addr;
            }

            HWRITE dist {1'b1:= wt_rate, 1'b0:= (100-wt_rate)};
            
            if (use_prot_bias) {
                HPROT== prot_bias;
            } 
            else {
                HPROT!=prot_bias;
            }

            if (trans_valid_rate == 100)
                HTRANS inside {AHB_NONSEQ, AHB_SEQ};
            else if (trans_valid_rate == 0)
                HTRANS inside {AHB_IDLE, AHB_BUSY};
            else
                HTRANS dist {[AHB_IDLE:AHB_BUSY]:/ (100-trans_valid_rate), [AHB_NONSEQ:AHB_SEQ]:/ trans_valid_rate};

            if (select_rate == 100)
                HSEL == 1'b1;
            else if (select_rate == 0)
                HSEL == 1'b0;
            else
                HSEL dist {1'b1:= select_rate, 1'b0:= (100-select_rate)};

            if (force_wdata) {
                HWDATA == rdata;
            }
            
        })
            `uvm_fatal("RAND","AHB item randomization failed");
    endfunction
    
endclass

`endif
