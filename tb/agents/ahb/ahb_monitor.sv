`ifndef AHB_MONITOR
`define AHB_MONITOR

class ahb_monitor extends uvm_monitor;
    `uvm_component_utils(ahb_monitor)

    uvm_analysis_port #(ahb_seq_item) port;

    ahb_vif_t vif;
    ahb_seq_item pending_item;

    function new(string name= "ahb_monitor", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        port= new("port",this);

        if (!uvm_config_db #(ahb_vif_t)::get(this, "", "ahb_if", vif))
            `uvm_fatal("VIF", "AHB interface not found");        
    endfunction

    task run_phase(uvm_phase phase);
        pending_item= null;

        forever begin 
            wait(vif.HRESETn===1'b1);

            fork
                begin
                    forever begin
                        @(vif.mon_cb);

                        if (vif.HRESETn===1'b1 && vif.mon_cb.HREADY===1'b1) 
                            collect_transaction();
                    end
                end
                begin
                    wait(vif.HRESETn!==1'b1);
                end
            join_any
            disable fork;

            pending_item= null;
        end
    endtask

    task collect_transaction();
        if (pending_item!=null) begin
            pending_item.HRESP= vif.mon_cb.HRESP;
            if (pending_item.HWRITE===1'b1) 
                pending_item.HWDATA= vif.mon_cb.HWDATA;
            else
                pending_item.HRDATA= vif.mon_cb.HRDATA;

            port.write(pending_item);
            pending_item= null;
        end
        if (vif.mon_cb.HSEL && (vif.mon_cb.HTRANS===AHB_NONSEQ||vif.mon_cb.HTRANS===AHB_SEQ)) begin
            pending_item= ahb_seq_item::type_id::create("pending_item");

            pending_item.HTRANS= vif.mon_cb.HTRANS;
            pending_item.HPROT= vif.mon_cb.HPROT;
            pending_item.HWRITE= vif.mon_cb.HWRITE;
            pending_item.HADDR= vif.mon_cb.HADDR;
            pending_item.HSIZE= vif.mon_cb.HSIZE;
        end
    endtask

endclass

`endif
