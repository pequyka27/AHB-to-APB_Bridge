`ifndef APB_DRIVER_SV
`define APB_DRIVER_SV


class apb_driver extends uvm_driver #(apb_seq_item);
    `uvm_component_utils(apb_driver);

    virtual apb_if vif;
    
    int unsigned received_cnt;

    function new(string name= "apb_driver", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        received_cnt=0;

        if (!uvm_config_db #(virtual apb_if)::get(this, "", "apb_if", vif))
            `uvm_fatal("VIF", {"Virtual interface not found at", get_full_name()});        
    endfunction

    task run_phase (uvm_phase phase);
        forever begin
            apb_seq_item item;

            wait(vif.HRESETn);

            seq_item_port.get_next_item(item);
            drive_item(item);
            seq_item_port.item_done();

        end

    endtask

    task drive_item (apb_seq_item item);
        do begin
            @(vif.drv_cb);
        end while (!(vif.drv_cb.PSEL===1'b1 && vif.drv_cb.PENABLE===1'b0));
        
        vif.drv_cb.PRDATA<= item.PRDATA;
        vif.drv_cb.PSLVERR<= item.PSLVERR;

        if (item.DELAY>0) begin
            vif.drv_cb.PREADY<= 1'b0;

            do begin
                @(vif.drv_cb);
            end while (!(vif.drv_cb.PENABLE===1'b1 && vif.drv_cb.PSEL===1'b1 && vif.drv_cb.PCLKEN===1'b1));
            repeat(item.DELAY-1) @(vif.drv_cb);
        end

        vif.drv_cb.PREADY<= 1'b1;

        @(vif.drv_cb);
        received_cnt++;
    endtask

endclass

`endif
