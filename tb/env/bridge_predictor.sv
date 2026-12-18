`ifndef BRIDGE_PREDICTOR_SV
`define BRIDGE_PREDICTOR_SV

`uvm_analysis_imp_decl(_ahb)
`uvm_analysis_imp_decl(_apb)

class bridge_predictor extends uvm_component;
    `uvm_component_utils(bridge_predictor)

    uvm_analysis_imp_ahb #(ahb_seq_item, bridge_predictor) ahb_in;
    uvm_analysis_imp_apb #(apb_seq_item, bridge_predictor) apb_in;

    uvm_analysis_port #(apb_seq_item) exp_apb_port;
    uvm_analysis_port #(ahb_seq_item) exp_ahb_port;

    function new(string name= "bridge_predictor", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        ahb_in= new("ahb_in", this);
        apb_in= new("apb_in", this);

        exp_apb_port= new("exp_apb_port", this);
        exp_ahb_port= new("exp_ahb_port", this);
    endfunction

    function void write_ahb(ahb_seq_item item);
        apb_seq_item exp;
        exp= apb_seq_item::type_id::create("exp");

        exp.PADDR= {item.HADDR[ADDRWIDTH-1:2], 2'b00};
        exp.PWRITE= item.HWRITE;

        if (item.HWRITE) begin
            case (item.HSIZE)
                3'b000: exp.PSTRB= (4'b1<<item.HADDR[1:0]);
                3'b001: exp.PSTRB= (item.HADDR[1])? 4'b1100:4'b0011;
                3'b010: exp.PSTRB= 4'b1111;
                default: `uvm_fatal("SIZE", "Data width unsupported") 
            endcase
        end 
        else begin
            exp.PSTRB= 4'b0000;
        end

        exp.PWDATA= item.HWDATA;
        exp.PPROT= {~item.HPROT[0],1'b0,item.HPROT[1]};
        
        exp_apb_port.write  (exp);
    endfunction

    function void write_apb(apb_seq_item item);
        ahb_seq_item exp;
        exp= ahb_seq_item::type_id::create("exp");

        exp.HRESP= item.PSLVERR;
        exp.HRDATA= item.PRDATA;

        exp_ahb_port.write(exp);
    endfunction

endclass

`endif
