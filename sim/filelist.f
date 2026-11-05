-i ../tb/config
-i ../tb/agents/ahb
-i ../tb/agents/apb
-i ../tb/env
-i ../tb/vseq
-i ../tb/tests

../rtl/cmsdk_ahb_to_apb.v
../tb/config/bridge_config_pkg.sv
../tb/if/ahb_if.sv
../tb/if/apb_if.sv
../tb/agents/ahb/ahb_agent_pkg.sv
../tb/agents/apb/apb_agent_pkg.sv
../tb/env/bridge_env_pkg.sv
../tb/vseq/bridge_seq_pkg.sv
../tb/tests/bridge_test_pkg.sv
../tb/top/tb_top.sv
