class bridge_predictor extends uvm_component;
    `uvm_component_utils(bridge_predictor);

    function new(string name= "bridge_predictor", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    function apb_seq_item predict_ahb_rsp(input ahb_seq_item item, output apb_seq_item exp);
        exp= ahb_seq_item::type_id::create("exp");

    endfunction

    function ahb_seq_item predict_apb_req(input apb_seq_item item, output ahb_seq_item exp);
        exp= apb_seq_item::type_id::create("exp");
    endfunction

endclass
