`ifndef APB_COV_SV
`define APB_COV_SV

class apb_cov extends uvm_subscriber #(apb_seq_item);
    `uvm_component_utils(apb_cov)

    apb_seq_item item;

    function new (string name = "apb_cov", uvm_component parent = null);
        super.new(name, parent);

        apb_cg = new();
    endfunction

    virtual function void report_phase (uvm_phase phase);
        super.report_phase(phase);

        `uvm_info("COV", $sformatf("APB FUNCTIONAL COVERAGE : %0.2f%%", apb_cg.get_inst_coverage()), UVM_NONE)
    endfunction

    virtual function void write (apb_seq_item t);
        item =  t;
        apb_cg.sample();
    endfunction

    covergroup apb_cg;
        option.per_instance = 1;

        cp_pwrite:   coverpoint item.PWRITE { bins b_write_rd = {1'b0};
                                              bins b_write_wr = {1'b1};
                                              }
        cp_pstrb_wr: coverpoint item.PSTRB iff (item.PWRITE == 1'b1) { bins b_byte[] = {4'b0001, 4'b0010, 4'b0100, 4'b1000};
                                                                       bins b_half[] = {4'b0011, 4'b1100};
                                                                       bins b_word   = {4'b1111};
                                                                       }
        cp_pstrb_rd: coverpoint item.PSTRB iff (item.PWRITE == 1'b0) { bins zero = {4'b0000};
                                                                       illegal_bins nonzero = {[4'b0001:4'b1111]};
                                                                       }
        cp_pprot:    coverpoint item.PPROT[2:0] { bins b_valid[]        = {3'b000, 3'b001, 3'b100, 3'b101};
                                                  illegal_bins illb_sec = {3'b010, 3'b011, 3'b110, 3'b111};}
        cp_pslverr:  coverpoint item.PSLVERR { bins b_slverr_ok  = {1'b0};
                                               bins b_slverr_err = {1'b1};
                                               }
        cp_wait:     coverpoint item.DELAY { bins b_delay_0    = {0};
                                             bins b_delay_1    = {1};
                                             bins b_delay_2    = {2};
                                             bins b_delay_long = {[3:$]};
                                             }
        cx_err_dir_wait: cross cp_pslverr, cp_pwrite, cp_wait;

    endgroup

endclass

`endif
