`ifndef BRIDGE_ENV_SV
`define BRIDGE_ENV_SV

class bridge_env extends uvm_env;
    `uvm_component_utils(bridge_env);

    env_config cfg;

    ahb_agent ahb;
    apb_agent apb;

    function new (string name= "bridge_env", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db #(env_config)::get(this, "", "cfg", cfg))
            `uvm_fatal("CONFIG", {"Environment config not found at", get_full_name()});

        if (cfg.apb_agent_config!=null) begin
            cfg.apb_agent_config.is_active= cfg.is_active_apb;
            uvm_config_db #(agent_config)::get(this, "apb*", "cfg", cfg.apb_agent_config);
        end 
        if (cfg.ahb_agent_config!=null) begin
            cfg.ahb_agent_config.is_active= cfg.is_active_ahb;
            uvm_config_db #(agent_config)::get(this, "ahb*", "cfg", cfg.ahb_agent_config);
        end

        ahb= ahb_agent::type_id::create("ahb",this);
        apb= apb_agent::type_id::create("apb",this);        
        
    endfunction

    virtual function void connect_phase (uvm_phase phase);
        super.connect_phase (phase);


    endfunction

endclass

`endif