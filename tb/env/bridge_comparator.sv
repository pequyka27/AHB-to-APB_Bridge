class bridge_comparator extends uvm_component;
    `uvm_component_utils(bridge_comparator);

    uvm_tlm_analysis_fifo #(apb_seq_item) apb_fifo;
    uvm_tlm_analysis_fifo #(ahb_seq_item) ahb_fifo;

    ahb_seq_item ahb_expect, ahb_item;
    apb_seq_item apb_expect, apb_item;
    bridge_predictor predictor;

    int ahb_item_cnt, apb_item_cnt;
    bit req_ok, rsp_ok;
    int req_fail_cnt, rsp_fail_cnt;
    int match_count, error_count;
    uvm_event ev_item_done;
    int unsigned expected_count, batch_start_count;
    bit expected_count_set;

    function void start_batch();
        batch_start_count= match_count+error_count;
        expected_count_set= 0;
        ev_item_done.reset();
    endfunction

    function void check_done();
        if (expected_count_set &&
            match_count+error_count == expected_count)
            ev_item_done.trigger();
    endfunction

    function void set_expected_count(int unsigned count);
        expected_count = batch_start_count+count;
        expected_count_set= 1;
        check_done();
    endfunction

    function new(string name= "bridge_comparator", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        ev_item_done = uvm_event_pool::get_global("ev_item_done");

        apb_fifo= new("apb_fifo", this);
        ahb_fifo= new("ahb_fifo", this);

        apb_item_cnt=0;
        ahb_item_cnt=0;
        req_fail_cnt=0;
        rsp_fail_cnt=0;
        match_count=0;
        error_count=0;
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        forever begin
            ahb_fifo.get(ahb_item);
            ahb_item_cnt++;
            apb_fifo.get(apb_item);
            apb_item_cnt++;

            apb_expect= predictor.predict_apb_req(ahb_item);
            ahb_expect= predictor.predict_ahb_rsp(apb_item);

            req_ok= _check_apb_req(apb_item, apb_expect);
            rsp_ok= _check_ahb_rsp(ahb_item, ahb_expect);

            if (!req_ok) begin
                req_fail_cnt++;
                `uvm_error("SB_MISMATCH", $sformatf("APB Request Mismatch!\nEXP: %s\nACT: %s", apb_expect.sprint(), apb_item.sprint()))
            end
            if (!rsp_ok) begin
                rsp_fail_cnt++;
                `uvm_error("SB_MISMATCH", $sformatf("AHB Request Mismatch!\nEXP: %s\nACT: %s", ahb_expect.sprint(), ahb_item.sprint()))
            end 
    
            if (req_ok && rsp_ok) match_count++;
            else error_count++;

            check_done();
        end
    endtask

    function bit _check_apb_req(apb_seq_item item, apb_seq_item exp);
        if (item.PADDR!== exp.PADDR ||
            item.PWRITE!== exp.PWRITE ||
            item.PSTRB!== exp.PSTRB ||
            item.PPROT!== exp.PPROT ||
            (exp.PWRITE===1'b1) && (item.PWDATA!== exp.PWDATA))
            return 0;
        return 1;
    endfunction

    function bit _check_ahb_rsp(ahb_seq_item item, ahb_seq_item exp);
        if (item.HRESP!== exp.HRESP ||
            item.HWRITE===1'b0 && exp.HRESP===1'b0 && item.HRDATA!== exp.HRDATA)
            return 0;
        return 1;
    endfunction

endclass
