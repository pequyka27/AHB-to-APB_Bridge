`ifndef APB_DRIVER_SV
`define APB_DRIVER_SV


class apb_driver extends uvm_driver #(apb_seq_item);
    `uvm_component_utils(apb_driver);

    apb_vif_t vif;
    apb_seq_item item;
    
    int unsigned received_cnt;

    function new(string name= "apb_driver", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        received_cnt=0;

        if (!uvm_config_db #(apb_vif_t)::get(this, "", "apb_if", vif)) begin
            `uvm_fatal("VIF", "APB interface not found")  
        end
    endfunction

    task run_phase (uvm_phase phase);
        reset_data();

        forever begin
            seq_item_port.get_next_item(item);
            wait(vif.HRESETn===1'b1);
            
            fork
                begin
                    drive_item(item);
                end
                begin
                    wait(vif.HRESETn!==1'b1);
                    
                end
            join_any
            disable fork;
            
            reset_data();
            seq_item_port.item_done();
        end
    endtask

    task drive_item (apb_seq_item item);
        do begin
            @(vif.drv_cb);
        end while (!(vif.drv_cb.PSEL && !vif.drv_cb.PENABLE));
        //setup stage
        vif.drv_cb.PREADY<= 1'b0;

        vif.drv_cb.PSLVERR<= item.PSLVERR;
        if (!vif.drv_cb.PWRITE) begin
            //
            vif.drv_cb.PRDATA<= item.PRDATA;
        end 

        repeat (item.DELAY) @(vif.drv_cb);
    
        vif.drv_cb.PREADY<= 1'b1;

        do begin
            @(vif.drv_cb);
        end while (!(vif.drv_cb.PCLKEN===1'b1 &&
                     vif.drv_cb.PSEL===1'b1 &&
                     vif.drv_cb.PENABLE===1'b1));

        received_cnt++;
        vif.drv_cb.PREADY<= 1'b0;
    endtask

    task reset_data();
        vif.drv_cb.PREADY<= 1'b0;
        vif.drv_cb.PSLVERR<= 1'b0;
        vif.drv_cb.PRDATA<= 4'h0000;
    endtask

endclass

`endif
