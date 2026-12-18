`ifndef APB_MONITOR
`define APB_MONITOR

class apb_monitor extends uvm_monitor;
    `uvm_component_utils(apb_monitor)

    uvm_analysis_port #(apb_seq_item) port;

    apb_vif_t vif;
    apb_seq_item item;

    function new(string name= "apb_monitor", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        port= new("port",this);

        if (!uvm_config_db #(apb_vif_t)::get(this, "", "apb_if", vif))
            `uvm_fatal("VIF", "APB interface not found");        
    endfunction

    task run_phase(uvm_phase phase);
        int unsigned wait_cnt;
        forever begin 
            wait_cnt = 0;
            do begin
                @(vif.mon_cb);
                if (vif.HRESETn !== 1'b1) begin
                    wait_cnt = 0;
                end else if (vif.mon_cb.PCLKEN  === 1'b1 &&
                             vif.mon_cb.PSEL    === 1'b1 &&
                             vif.mon_cb.PENABLE === 1'b1 &&
                             vif.mon_cb.PREADY  !== 1'b1) begin
                    wait_cnt++;
                end
            end while (!(vif.HRESETn===1'b1 &&
                         vif.mon_cb.PCLKEN===1'b1 &&
                         vif.mon_cb.PSEL===1'b1 &&
                         vif.mon_cb.PENABLE===1'b1 && 
                         vif.mon_cb.PREADY===1'b1));
            //end of access stage
            item= apb_seq_item::type_id::create("item");

            item.PSEL= vif.mon_cb.PSEL;
            item.PADDR= vif.mon_cb.PADDR; 
            item.PWRITE= vif.mon_cb.PWRITE;
            item.PSTRB= vif.mon_cb.PSTRB;
            item.PPROT= vif.mon_cb.PPROT;
            item.PSLVERR= vif.mon_cb.PSLVERR;
            item.DELAY= wait_cnt;

            if (vif.mon_cb.PWRITE) 
                item.PWDATA= vif.mon_cb.PWDATA;
            else
                item.PRDATA= vif.mon_cb.PRDATA;

            port.write(item);
        end
    endtask
endclass

`endif
