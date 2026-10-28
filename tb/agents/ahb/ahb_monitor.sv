class ahb_monitor extends uvm_monitor;
    `uvm_component_utils(ahb_monitor)

    uvm_analysic_port #(ahb_seq_item) port;
    bridge_config_pkg cfg;

    virtual ahb_if #(cfg.ADDRWIDTH).MONITOR vif;
    

    function new(string name= "ahb_monitor", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        port= new("port",this);

        if (!uvm_config_db #(virtual ahb_if)::get(this, "", "ahb_if", vif))
            `uvm_fatal("VIF", {"Virtual interface not found at", get_full_name()});        
    endfunction

    task run_phase();
        logic pending=0;

        forever begin
            ahb_seq_item item;
            @(vif.mon_cb);

            if (!vif.HRESET) begin
                pending=0;
                continue;
            end

            item= ahb_seq_item::type_id::create("item");

            if (vif.mon_cb.HREADY===1'b1) begin

                if (pending) begin
                    item.HRDATA<= vif.mon_cb.HRDATA;
                    item.HRESP<= vif.mon_cb.HRESP;
                end

                if (~pending && HREADYOUT) begin
                    item.HADDR<= vif.mon_cb.HADDR;
                    item.HWRITE<= vif.mon_cb.HWRITE;
                end

            end

            
            

            

            port.write(item);
        end
    endtask



endclass