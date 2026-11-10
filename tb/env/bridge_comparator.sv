`ifndef BRIDGE_COMPARATOR_SV
`define BRIDGE_COMPARATOR_SV

class bridge_comparator extends uvm_component;
    `uvm_component_utils(bridge_comparator)

    uvm_tlm_analysis_fifo #(apb_seq_item) act_apb_req;
    uvm_tlm_analysis_fifo #(ahb_seq_item) act_ahb_rsp;

    uvm_tlm_analysis_fifo #(ahb_seq_item) exp_ahb_rsp;
    uvm_tlm_analysis_fifo #(apb_seq_item) exp_apb_req;

    ahb_seq_item act_ahb, exp_ahb;
    apb_seq_item act_apb, exp_apb;

    bit req_ok, rsp_ok;
    int unsigned req_fail_cnt, rsp_fail_cnt;
    int unsigned match_cnt, error_cnt;

    function new(string name= "bridge_comparator", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        act_apb_req= new("act_apb_req", this);
        act_ahb_rsp= new("act_ahb_rsp", this);

        exp_ahb_rsp= new("exp_ahb_rsp", this);
        exp_apb_req= new("exp_apb_req", this);

        req_fail_cnt=0;
        rsp_fail_cnt=0;
        match_cnt=0; 
        error_cnt=0;
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        forever begin
            act_apb_req.get(act_apb);
            exp_apb_req.get(exp_apb);
            req_ok= _check_apb_req(act_apb, exp_apb);

            act_ahb_rsp.get(act_ahb);
            exp_ahb_rsp.get(exp_ahb);
            rsp_ok= _check_ahb_rsp(act_ahb, exp_ahb);
    
            if (req_ok && rsp_ok) match_cnt++;
            else error_cnt++;
        end
    endtask

    function bit _check_apb_req(apb_seq_item actual, apb_seq_item exp);
        if (actual.PADDR!== exp.PADDR ||
            actual.PWRITE!== exp.PWRITE ||
            actual.PSTRB!== exp.PSTRB ||
            actual.PPROT!== exp.PPROT ||
            (exp.PWRITE===1'b1) && (actual.PWDATA!== exp.PWDATA))
            begin
                req_fail_cnt++;
                `uvm_error("SB_MISMATCH", $sformatf("APB Request Mismatch!\nEXP: %s\nACT: %s", exp.sprint(), actual.sprint()))
                return 0;
            end
        return 1;
    endfunction

    function bit _check_ahb_rsp(ahb_seq_item actual, ahb_seq_item exp);
        if (actual.HRESP!== exp.HRESP ||
            actual.HWRITE===1'b0 && exp.HRESP===1'b0 && actual.HRDATA!== exp.HRDATA)
            begin
                rsp_fail_cnt++;
                `uvm_error("SB_MISMATCH", $sformatf("AHB Request Mismatch!\nEXP: %s\nACT: %s", exp.sprint(), actual.sprint()))
                return 0;
            end
        return 1;
    endfunction

endclass

`endif
