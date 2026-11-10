`ifndef BRIDGE_SCOREBOARD_SV
`define BRIDGE_SCOREBOARD_SV

class bridge_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(bridge_scoreboard)

    uvm_analysis_export #(apb_seq_item) apb_in;
    uvm_analysis_export #(ahb_seq_item) ahb_in;

    bridge_predictor predictor;
    bridge_comparator comparator;

    int unsigned req_fail_cnt, rsp_fail_cnt;
    int unsigned match_cnt, error_cnt;

    function new (string name= "bridge_scoreboard", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        apb_in= new("apb_in", this);
        ahb_in= new("ahb_in", this);

        predictor= bridge_predictor::type_id::create("predictor", this);
        comparator= bridge_comparator::type_id::create("comparator", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        ahb_in.connect(predictor.ahb_in);
        apb_in.connect(predictor.apb_in);

        apb_in.connect(comparator.act_apb_req.analysis_export);
        ahb_in.connect(comparator.act_ahb_rsp.analysis_export);

        predictor.exp_apb_port.connect(comparator.exp_apb_req.analysis_export);
        predictor.exp_ahb_port.connect(comparator.exp_ahb_rsp.analysis_export);
    endfunction

    virtual function void check_phase(uvm_phase phase);
        super.check_phase(phase);
        
        if (!comparator.act_ahb_rsp.is_empty() ||
            !comparator.exp_ahb_rsp.is_empty() ||
            !comparator.act_apb_req.is_empty() || 
            !comparator.exp_apb_req.is_empty()) 
            begin
                `uvm_error("SB_LEFTOVER", $sformatf("FIFO has leftover item!\nAHB Act:%0d Exp:%0d | APB Act:%0d Exp:%0d", comparator.act_ahb_rsp.used(), comparator.exp_ahb_rsp.used(), comparator.act_apb_req.used(), comparator.exp_apb_req.used()))
            end
    endfunction

    virtual function void report_phase (uvm_phase phase);
        super.report_phase(phase);

        match_cnt= comparator.match_cnt;
        error_cnt= comparator.error_cnt;
        req_fail_cnt= comparator.req_fail_cnt;
        rsp_fail_cnt= comparator.rsp_fail_cnt;

        `uvm_info("SCOREBOARD", "==================================================", UVM_NONE)
        `uvm_info("SCOREBOARD", "             SCOREBOARD FINAL REPORT              ", UVM_NONE)
        `uvm_info("SCOREBOARD", "==================================================", UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("  COMPLETED TRANSACTIONS   : %0d", match_cnt+error_cnt), UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("    MATCHED TRANSACTIONS    : %0d", match_cnt), UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("    FAIL TRANSACTIONS      : %0d", error_cnt), UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("    REQUEST FAILURES       : %0d", req_fail_cnt), UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("    RESPONSE FAILURES      : %0d", rsp_fail_cnt), UVM_NONE)
        `uvm_info("SCOREBOARD", "--------------------------------------------------", UVM_NONE)
        if (comparator.error_cnt==0 && 
            comparator.match_cnt > 0 &&
            comparator.act_ahb_rsp.is_empty() &&
            comparator.exp_ahb_rsp.is_empty() &&
            comparator.act_apb_req.is_empty() && 
            comparator.exp_apb_req.is_empty()) 
            begin
                `uvm_info("SCOREBOARD", "  >>> STATUS: [TEST PASSED] ALL DATA MATCHED! <<< ", UVM_NONE)
            end 
        else begin
            `uvm_error("SCOREBOARD", "  >>> STATUS: [TEST FAILED] SIMULATION HAS ERRORS! <<<")
        end
        `uvm_info("SCOREBOARD", "==================================================", UVM_NONE)
    endfunction
endclass

`endif
