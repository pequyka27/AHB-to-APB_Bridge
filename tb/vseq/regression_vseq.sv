`ifndef REGRESSION_VSEQ_SV
`define REGRESSION_VSEQ_SV

class regression_vseq extends base_vseq;
    `uvm_object_utils(regression_vseq)

    function new (string name = "regression_vseq");
        super.new(name);
    endfunction

    virtual task body();
        ahb_base_seq h_zero_wait, h_heavy_wait, h_err_nowait, h_err_wait, h_rand;

        `uvm_info(get_type_name(), "Running full regression sequence...", UVM_MEDIUM)

        run_pair(ahb_base_seq::type_id::create("h_base"), apb_no_err_seq::type_id::create("p_base"));
        run_pair(ahb_rd_wt_seq::type_id::create("h_rd_wt"), apb_no_err_seq::type_id::create("p_rd_wt"));
        run_pair(ahb_size_lane_seq::type_id::create("h_size_lane"), apb_no_err_seq::type_id::create("p_size_lane"));
        run_pair(ahb_bias_prot_seq::type_id::create("h_prot"), apb_no_err_seq::type_id::create("p_prot"));
        run_pair(ahb_data_pattern_seq::type_id::create("h_data"), apb_no_err_seq::type_id::create("p_data"));
        run_pair(ahb_high_invalid_trans_seq::type_id::create("h_inv"), apb_no_err_seq::type_id::create("p_inv"));

        // 2. Zero-Wait & Heavy-Wait
        h_zero_wait = ahb_base_seq::type_id::create("h_zero_wait");
        if (!h_zero_wait.randomize() with { num_item == 300; })
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        run_pair_pre_rand(h_zero_wait, apb_zero_wait_seq::type_id::create("p_zero_wait"));

        h_heavy_wait = ahb_base_seq::type_id::create("h_heavy_wait");
        if (!h_heavy_wait.randomize() with { num_item == 300; })
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        run_pair_pre_rand(h_heavy_wait, apb_heavy_wait_seq::type_id::create("p_heavy_wait"));

        // 3. Error responses (no-wait and with-wait)
        h_err_nowait = ahb_base_seq::type_id::create("h_err_nowait");
        if (!h_err_nowait.randomize() with { num_item == 300; })
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        run_pair_pre_rand(h_err_nowait, apb_err_no_wait_seq::type_id::create("p_err_nowait"));

        h_err_wait = ahb_base_seq::type_id::create("h_err_wait");
        if (!h_err_wait.randomize() with { num_item == 300; })
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        run_pair_pre_rand(h_err_wait, apb_err_with_wait_seq::type_id::create("p_err_wait"));

        // 4. Constrained-random stress burst
        h_rand = ahb_base_seq::type_id::create("h_rand");
        if (!h_rand.randomize() with { num_item == 2500; })
            `uvm_fatal("RAND", {"Randomization failed in ", get_full_name()});
        run_pair_pre_rand(h_rand, apb_no_err_seq::type_id::create("p_rand"));
    endtask

    task run_pair (ahb_base_seq h, apb_base_seq p);
        if (!h.randomize())
            `uvm_fatal("RAND", {"Randomization failed for ", h.get_name()});
        run_pair_pre_rand(h, p);
    endtask

    task run_pair_pre_rand (ahb_base_seq h, apb_base_seq p);
        if (!p.randomize())
            `uvm_fatal("RAND", {"Randomization failed for ", p.get_name()});

        fork
            begin : responder_scope
                fork
                    p.start(psqr);
                join_none

                h.start(hsqr);

                p.kill();
                disable fork;
            end
        join
    endtask
endclass

`endif
