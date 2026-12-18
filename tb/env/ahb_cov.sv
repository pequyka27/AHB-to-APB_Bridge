`ifndef AHB_COV_SV
`define AHB_COV_SV

class ahb_cov extends uvm_subscriber #(ahb_seq_item);
    `uvm_component_utils(ahb_cov)

    ahb_seq_item item;

    function new (string name = "ahb_cov", uvm_component parent = null);
        super.new(name, parent);

        ahb_cg = new();
    endfunction

    virtual function void write (ahb_seq_item t);
        item =  t;
        ahb_cg.sample();
    endfunction

    virtual function void report_phase (uvm_phase phase);
        super.report_phase(phase);

        `uvm_info("COV", $sformatf("AHB FUNCTIONAL COVERAGE : %0.2f%%", ahb_cg.get_inst_coverage()), UVM_NONE)
    endfunction

    covergroup ahb_cg;
        option.per_instance = 1;

        cp_hwrite: coverpoint item.HWRITE { bins b_write_rd = {1'b0};
                                            bins b_write_wr = {1'b1};
                                            }
        cp_hsize:  coverpoint item.HSIZE { bins b_size_byte       = {3'b000};
                                           bins b_size_half       = {3'b001};
                                           bins b_size_word       = {3'b010};
                                           illegal_bins illb_size = {[3'b011:3'b111]};
                                           }
        cp_offset: coverpoint item.HADDR[1:0] { bins b_offset_0 = {2'd0};
                                                bins b_offset_1 = {2'd1};
                                                bins b_offset_2 = {2'd2};
                                                bins b_offset_3 = {2'd3};
                                                }
        cp_hprot:  coverpoint item.HPROT[3:0];
        cp_htrans: coverpoint item.HTRANS { bins b_trans_nonseq   = {2'b10};
                                            ignore_bins igb_trans = {2'b00,2'b01,2'b11};
                                            }
        cp_hresp:  coverpoint item.HRESP { bins b_resp_ok  = {1'b0};
                                           bins b_resp_err = {1'b1};
                                           }
        cx_size_offset: cross cp_hsize, cp_offset { ignore_bins igb_half = binsof(cp_hsize.b_size_half) && (binsof(cp_offset) intersect {1,3});
                                                    ignore_bins igb_word = binsof(cp_hsize.b_size_word) && (binsof(cp_offset) intersect {1,2,3});
                                                    }
        cx_resp_dir:    cross cp_hresp, cp_hwrite;
    endgroup

endclass

`endif
