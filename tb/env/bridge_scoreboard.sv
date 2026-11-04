class bridge_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(bridge_scoreboard)

    uvm_analysis_export #(apb_seq_item) apb_export;
    uvm_analysis_export #(ahb_seq_item) ahb_export;

    bridge_predictor predictor;
    bridge_comparator comparator;

    int req_fail_cnt, rsp_fail_cnt;
    int match_count, error_count;

    function new (string name= "bridge_scoreboard", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        apb_export= new("apb_export", this);
        ahb_export= new("ahb_export", this);

        predictor= bridge_predictor::type_id::create("predictor", this);
        comparator= bridge_comparator::type_id::create("comparator", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        apb_export.connect(comparator.apb_fifo.analysis_export);
        ahb_export.connect(comparator.ahb_fifo.analysis_export);

        comparator.predictor= predictor;
    endfunction

    virtual function void report_phase (uvm_phase phase);
        super.report_phase(phase);

        match_count=comparator.match_count;
        error_count=comparator.error_count;
        req_fail_cnt=comparator.req_fail_cnt;
        rsp_fail_cnt=comparator.rsp_fail_cnt;

        `uvm_info("SCOREBOARD", "==================================================", UVM_NONE)
        `uvm_info("SCOREBOARD", "             SCOREBOARD FINAL REPORT              ", UVM_NONE)
        `uvm_info("SCOREBOARD", "==================================================", UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("  COMPLETED TRANSACTIONS   : %0d", match_count+error_count), UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("    PASSED TRANSACTIONS    : %0d", match_count), UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("    FAIL TRANSACTIONS      : %0d", error_count), UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("    REQUEST FAILURES       : %0d", req_fail_cnt), UVM_NONE)
        `uvm_info("SCOREBOARD", $sformatf("    RESPONSE FAILURES      : %0d", rsp_fail_cnt), UVM_NONE)
        `uvm_info("SCOREBOARD", "--------------------------------------------------", UVM_NONE)
        if (error_count==0) begin
            `uvm_info("SCOREBOARD", "  >>> STATUS: [TEST PASSED] ALL DATA MATCHED! <<< ", UVM_NONE)
        end else begin
            `uvm_error("SCOREBOARD", "  >>> STATUS: [TEST FAILED] SIMULATION HAS ERRORS! <<<")
        end
        `uvm_info("SCOREBOARD", "==================================================", UVM_NONE)
    endfunction
endclass
