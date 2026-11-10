# AHB-to-APB Bridge UVM Verification

Phase 3 main project, followed by AXI CDMA in Phase 4.

**Status:** RTL, filelist and verification plan available. UVM implementation and functional regression are pending. Elaboration results do not establish functional correctness.

## DUT and baseline

- cmsdk_ahb_to_apb.v, copied from the local Arm CMSDK package.
- ADDRWIDTH=16, REGISTER_RDATA=1, REGISTER_WDATA=0 initially.
- Start with PCLK=HCLK and PCLKEN=1. Later use supported synchronous divided clocks with matching PCLKEN.
- This is AHB-Lite; the bridge has no HBURST port and no multi-master arbitration.
- Optional cmsdk_apb_test_slave.v supports directed wait/error sanity checks.

## Planned environment

```text
AHB active master -> Bridge -> APB reactive slave
       monitor -------+------- monitor
                      |
            transaction scoreboard + protocol SVA
```

Use exactly one APB response driver: either the RTL test slave or the reactive agent. In RTL-slave mode the APB agent is passive. Never drive PRDATA/PREADY/PSLVERR from both.

Scoreboard matches accepted requests to APB transactions and AHB responses, allowing reset-aborted traffic. Request fields follow the selected bridge's mapping; timing checks account for registration and clock enable.

## Scope and RAL

Verify reads/writes, sizes/strobes, protection mapping, back-to-back traffic, waits, errors, reset and supported clock-enable/configuration combinations. No peripheral functional models or CPU are required.

This bridge has no register bank. Basic RAL belongs in the separate APB GPIO exercise. A register-backed testbench responder is optional and must be identified as testbench infrastructure.

## Documents and check

- [Test plan](docs/test-plan.md)
- [Assertions](docs/assertion-plan.md)
- [Coverage](docs/coverage-plan.md)
- [RTL setup/results](docs/rtl-setup.md)

From this directory:

```powershell
.\sim\check_elaboration.ps1 -Verilator 'C:\msys64\ucrt64\bin\verilator_bin.exe'
```

This checks all four registration settings and the optional test slave independently. It does not simulate clock ratios, connect a testbench or run UVM.

## How to run
cd sim

xvlog -sv -L uvm -f filelist.f
xelab tb_top -debug typical -s top_sim -L uvm

xsim top_sim -runall
xsim top_sim -runall -testplusarg """UVM_TESTNAME=<test_name>"""  