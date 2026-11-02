`ifndef AHB_MONITOR
`define AHB_MONITOR

class ahb_monitor extends uvm_monitor;
    `uvm_component_utils(ahb_monitor)

    uvm_analysis_port #(ahb_seq_item) port;

    ahb_vif_t vif;
    ahb_seq_item item;
    ahb_seq_item prev_item;


    function new(string name= "ahb_monitor", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        port= new("port",this);
        prev_item= ahb_seq_item::type_id::create("prev_item");

        if (!uvm_config_db #(ahb_vif_t)::get(this, "", "ahb_if", vif))
            `uvm_fatal("VIF", "AHB interface not found");        
    endfunction

    task run_phase(uvm_phase phase);
        forever begin 
            do begin
                @(vif.mon_cb);
            end while (vif.mon_cb.HREADY!==1'b1);
            //start curr addr stage
            item= apb_seq_item::type_id::create("item");

            //get prev control & addr 
            item.do_copy(prev_item);
            //curr data
            item.HRESP= vif.mon_cb.HRESP;
            if (vif.mon_cb.HWRITE===1'b1)
                item.HWDATA= vif.mon_cb.HWDATA;
            else 
                item.HRDATA= vif.mon_cb.HRDATA;

            //current control & addr signal 
            prev_item.HADDR= vif.mon_cb.HADDR;
            prev_item.HTRANS= vif.mon_cb.HTRANS;
            prev_item.HSIZE= vif.mon_cb.HSIZE;
            prev_item.HPROT= vif.mon_cb.HPROT;
            prev_item.HWRITE= vif.mon_cb.HWRITE;

            port.write(item);
        end
    endtask
endclass

`endif
