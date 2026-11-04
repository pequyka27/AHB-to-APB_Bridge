class bridge_predictor extends uvm_component;
    `uvm_component_utils(bridge_predictor);

    function new(string name= "bridge_predictor", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    function apb_seq_item predict_apb_req(ahb_seq_item item);
        apb_seq_item exp;
        exp= apb_seq_item::type_id::create("exp");

        exp.PADDR= {item.HADDR[ADDRWIDTH-1:2], 2'b00};
        exp.PWRITE= item.HWRITE;

        if (item.HWRITE) begin
            case (item.HSIZE)
                4'b0000: exp.PSTRB= (4'b1<<item.HADDR[1:0]);
                4'b0001: exp.PSTRB= (item.HADDR[1])? 4'b1100:4'b0011;
                4'b0010: exp.PSTRB= 4'b1111;
                default: `uvm_fatal("SIZE", "Data width unsupported") 
            endcase
        end 
        else
            exp.PSTRB= 4'b0;

        exp.PWDATA= item.HWDATA;

        exp.PPROT= {~item.HPROT[0],1'b0,item.HPROT[1]};
        
        return exp;
    endfunction

    function ahb_seq_item predict_ahb_rsp(apb_seq_item item);
        ahb_seq_item exp;
        exp= ahb_seq_item::type_id::create("exp");

        exp.HRESP= item.PSLVERR;
        exp.HRDATA= item.PRDATA;

        return exp;
    endfunction

endclass
