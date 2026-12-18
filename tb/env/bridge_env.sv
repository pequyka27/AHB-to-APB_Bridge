`ifndef BRIDGE_ENV_SV
`define BRIDGE_ENV_SV

class bridge_env extends uvm_env;
    `uvm_component_utils(bridge_env);

    env_config cfg;

    ahb_agent ahb;
    apb_agent apb;

    ahb_cov hcov;
    apb_cov pcov;
    bridge_scoreboard sb;

    function new (string name= "bridge_env", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db #(env_config)::get(this, "", "cfg", cfg))
            `uvm_fatal("CONFIG", "Environment config not found");

        if (cfg==null)  
            `uvm_fatal("CONFIG", "Environment config is null");

        if (cfg.apb_agent_config==null || cfg.ahb_agent_config==null)  
            `uvm_fatal("CONFIG", "Agent config is null");
            
        uvm_config_db #(agent_config)::set(this, "apb", "cfg", cfg.apb_agent_config);
        uvm_config_db #(agent_config)::set(this, "ahb", "cfg", cfg.ahb_agent_config);

        ahb= ahb_agent::type_id::create("ahb",this);
        apb= apb_agent::type_id::create("apb",this);     

        hcov = ahb_cov::type_id::create("hcov", this);
        pcov = apb_cov::type_id::create("pcov", this);
        sb= bridge_scoreboard::type_id::create("sb", this);  
    endfunction

    virtual function void connect_phase (uvm_phase phase);
        super.connect_phase (phase);

        ahb.port.connect(hcov.analysis_export);
        apb.port.connect(pcov.analysis_export);
        ahb.port.connect(sb.ahb_in);
        apb.port.connect(sb.apb_in);
    endfunction

endclass

`endif
