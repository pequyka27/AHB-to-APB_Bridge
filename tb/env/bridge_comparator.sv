class bridge_comparator extends uvm_component;
    `uvm_component_utils(bridge_comparator);

    uvm_tlm_analysis_fifo #(apb_seq_item) apb_fifo;
    uvm_tlm_analysis_fifo #(ahb_seq_item) ahb_fifo;

    ahb_seq_item ahb_item;
    apb_seq_item apb_item;
    bridge_predictor predictor;

    int match_count, error_count;

    function new(string name= "bridge_comparator", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        apb_fifo= new("apb_fifo", this);
        ahb_fifo= new("ahb_fifo", this);

        match_count=0;
        error_count=0;
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        forever begin
            ahb_fifo.get(ahb_item);
            apb_fifo.get(apb_item);

            predictor.predict_ahb_rsp(ahb_item, exp_apb);
            predictor.predict_apb_req(apb_item, exp_ahb);

            _check_ahb_req(ahb_item, exp_ahb);
            _check_apb_rsp(apb_item, exp_apb);
        end
    endtask

    function void _check_ahb_rsp(ahb_seq_item item, ahb_seq_item exp);
        if (item.PRDATA!== exp.PRDATA ||
            item.PADDR!== exp.PADDR ||
            item.PWRITE!== exp.PWRITE ||
            item.PSTRB!== exp.PSTRB ||
            item.PPROT!== exp.PPROT ||
            item.PWDATA!== exp.PWDATA)
            begin
                `uvm_error("SB_MISMATCH", "AHB item mismatched")
                error_count++;
                return;
            end
        match_count++;
    endfunction

    function void _check_apb_req(apb_seq_item item, apb_seq_item exp);
        if (item.HRESP!== exp.HRESP ||
            item.HWDATA!== exp.HRDATA)
            begin
                `uvm_error("SB_MISMATCH", "APB item mismatched")
                error_count++;
                return;
            end
        match_count++;
    endfunction

endclass
