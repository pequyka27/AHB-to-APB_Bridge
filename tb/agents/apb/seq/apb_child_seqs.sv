`ifndef APB_CHILD_SEQS_SV
`define APB_CHILD_SEQS_SV

// 1. Phản hồi bình thường không lỗi, wait ngẫu nhiên 0..3 (dùng cho hầu hết các test)
class apb_no_err_seq extends apb_base_seq;
    `uvm_object_utils(apb_no_err_seq)

    function new(string name = "apb_no_err_seq");
        super.new(name);
    endfunction

    constraint c_no_err {
        error_rate == 0;
        min_wait inside {[0:2]};
        max_wait inside {[0:3]};
    }
endclass

// 2. Phản hồi siêu tốc 0 wait state, không lỗi
class apb_zero_wait_seq extends apb_base_seq;
    `uvm_object_utils(apb_zero_wait_seq)

    function new(string name = "apb_zero_wait_seq");
        super.new(name);
    endfunction

    constraint c_zero_wait {
        error_rate == 0;
        min_wait == 0;
        max_wait == 0;
    }
endclass

// 3. Ngoại vi phản hồi chậm (wait states lớn 5..15 chu kỳ)
class apb_heavy_wait_seq extends apb_base_seq;
    `uvm_object_utils(apb_heavy_wait_seq)

    function new(string name = "apb_heavy_wait_seq");
        super.new(name);
    endfunction

    constraint c_heavy_wait {
        error_rate == 0;
        min_wait inside {[5:8]};
        max_wait inside {[8:15]};
    }
endclass

// 4. Báo lỗi tức thì (Error không có wait)
class apb_err_no_wait_seq extends apb_base_seq;
    `uvm_object_utils(apb_err_no_wait_seq)

    function new(string name = "apb_err_no_wait_seq");
        super.new(name);
    endfunction

    constraint c_err_nowait {
        error_rate == 100;
        min_wait == 0;
        max_wait == 0;
    }
endclass

// 5. Báo lỗi sau khi chèn wait states (Error có wait)
class apb_err_with_wait_seq extends apb_base_seq;
    `uvm_object_utils(apb_err_with_wait_seq)

    function new(string name = "apb_err_with_wait_seq");
        super.new(name);
    endfunction

    constraint c_err_with_wait {
        error_rate == 100;
        min_wait inside {[1:4]};
        max_wait inside {[4:8]};
    }
endclass

`endif
