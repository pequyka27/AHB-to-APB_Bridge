`ifndef AHB_DRIVER_SV
`define AHB_DRIVER_SV

class ahb_driver extends uvm_driver #(ahb_seq_item);
    `uvm_component_utils(ahb_driver)

    ahb_vif_t vif;
    ahb_seq_item addr_item;
    ahb_seq_item data_item;

    int unsigned received_cnt;

    function new(string name= "ahb_driver", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        received_cnt=0;

        if (!uvm_config_db #(ahb_vif_t)::get(this, "", "ahb_if", vif))
            `uvm_fatal("VIF", "AHB interface not found");        
    endfunction

    task run_phase (uvm_phase phase);
        reset();
        forever begin
            wait(vif.HRESETn===1'b1);
            
            fork
                begin
                    @(vif.drv_cb);

                    if (data_item!=null && data_item.HWRITE) begin
                        vif.drv_cb.HWDATA<= data_item.HWDATA;
                    end 

                    if (vif.drv_cb.HREADY===1'b1) begin
                        if (data_item!=null) begin
                            ahb_seq_item rsp;
                            $cast(rsp, data_item.clone());
                            rsp.set_id_info(data_item);
                            rsp.HRDATA= vif.drv_cb.HRDATA;
                            rsp.HRESP= vif.drv_cb.HRESP;
                            seq_item_port.put_response(rsp);
                            data_item= null;
                        end

                        seq_item_port.try_next_item(addr_item);

                        drive_item(addr_item);
                    end
                end
                begin
                    wait(vif.HRESETn!==1'b1);
                end
            join_any
            disable fork;
            
            if (vif.HRESETn!==1'b1)
                reset();
        end
    endtask

    task drive_item (ahb_seq_item addr_item);
        if (addr_item!=null) begin
            vif.drv_cb.HSEL<= addr_item.HSEL;
            vif.drv_cb.HTRANS<= addr_item.HTRANS;
            vif.drv_cb.HPROT<= addr_item.HPROT;
            vif.drv_cb.HWRITE<= addr_item.HWRITE;
            vif.drv_cb.HADDR<= addr_item.HADDR;
            vif.drv_cb.HSIZE<= addr_item.HSIZE;

            data_item= addr_item;
            this.addr_item= null;

            seq_item_port.item_done();
            received_cnt++;
        end else begin
            vif.drv_cb.HSEL<= 1'b0;
            vif.drv_cb.HTRANS<= AHB_IDLE; 
        end
    endtask

    task reset();
        vif.drv_cb.HSEL<= 1'b0;
        vif.drv_cb.HTRANS<= AHB_IDLE;
        vif.drv_cb.HPROT<= 4'b0000;
        vif.drv_cb.HWRITE<= 1'b0;
        vif.drv_cb.HADDR<= 16'h00;
        vif.drv_cb.HSIZE<= 2'b00;
        vif.drv_cb.HWDATA<=32'h0000;

        this.addr_item= null;
        this.data_item= null;
    endtask

endclass

`endif
