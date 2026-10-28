`ifndef AHB_DRIVER_SV
`define AHB_DRIVER_SV


class ahb_driver extends uvm_driver #(ahb_seq_item);
    `uvm_component_utils(ahb_driver);

    bridge_config_pkg cfg;
    
    virtual ahb_if #(cfg.ADDRWIDTH).DRIVER  vif;
    
    
    int unsigned received_cnt;

    function new(string name= "ahb_driver", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        received_cnt=0;

        if (!uvm_config_db #(virtual ahb_if)::get(this, "", "ahb_if", vif))
            `uvm_fatal("VIF", {"Virtual interface not found at", get_full_name()});        
    endfunction

    task run_phase (uvm_phase phase);
        forever begin
            ahb_seq_item item;

            wait(vif.HRESETn);

            seq_item_port.get_next_item(item);
            drive_item(item);
            seq_item_port.item_done();
        end
    endtask

    
    task drive_item (ahb_seq_item item);
        @(vif.drv_cb);

        vif.drv_cb.HSEL<= 1'b1;
        vif.drv_cb.HTRANS<= item.HTRANS;
        vif.drv_cb.HADDR<= item.HADDR;
        vif.drv_cb.HSIZE<= item.HSIZE;
        vif.drv_cb.HPROT<= item.HPROT;
        vif.drv_cb.HWRITE<= item.HWRITE;

        @(vif.drv_cb);
        
        vif.drv_cb.HSEL<= 1'b0;
        vif.drv_cb.HTRANS<= AHB_IDLE;
        vif.drv_cb.HWDATA<= item.HWDATA;
        do begin
            @(vif.drv_cb);
        end while (vif.drv_cb.HREADYOUT !== 1'b1);
        
        received_cnt++;
    endtask

endclass

`endif
