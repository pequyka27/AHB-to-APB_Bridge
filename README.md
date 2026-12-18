# AHB-to-APB Bridge UVM Verification

UVM 1.2 verification environment for the Arm CMSDK `cmsdk_ahb_to_apb` AHB-Lite to APB bridge (`ADDRWIDTH=16`, `REGISTER_RDATA=1`, `REGISTER_WDATA=0`).

## Architecture

```text
  AHB Active Master ---> [ cmsdk_ahb_to_apb ] ---> APB Reactive Slave
         |                                                 |
    AHB Monitor                                       APB Monitor
         |                                                 |
         +------> Predictor / Comparator Scoreboard <------+
         |                                                 |
      ahb_cov                                           apb_cov
```

## Regression Results (`regression_test`, Vivado `xsim`, seed `1`)

| Metric | Result |
| :--- | :--- |
| Completed / Matched Transactions | **3,829 / 3,829** (`0` failures) |
| AHB Functional Coverage (`ahb_cov`) | **100.00%** |
| APB Functional Coverage (`apb_cov`) | **100.00%** |
| Bug Injection (`xvlog -d BUG_INJ_*`) | **8 / 8 faults caught** (`SB_MISMATCH`) |
| UVM Warnings / Errors / Fatals | **0 / 0 / 0** |

## Testcases

| Test Name | Description |
| :--- | :--- |
| `base_test` | Basic single read/write sanity check |
| `rd_wt_test` | Back-to-back read/write and read-after-write sequences |
| `size_lane_test` | Byte, halfword, and word transfers across legal `HADDR[1:0]` offsets (`PSTRB`) |
| `data_pattern_test` | Alternating, walking-1/0, and corner data patterns |
| `prot_test` | `HPROT[3:0]` to `PPROT[2:0]` protection attribute mapping |
| `zero_wait_test` | Zero-wait-state APB responses (`PREADY = 1`) |
| `heavy_wait_test` | Multi-cycle and randomized APB wait states |
| `error_test` | APB `PSLVERR` -> AHB `HRESP` error propagation (with and without wait states) |
| `invalid_trans_test` | `IDLE`, `BUSY`, and unselected (`HSEL = 0`) AHB cycles |
| `rand_test` | Constrained-random legal traffic |
| `regression_test` | Full regression running all 10 scenarios sequentially |

## Quick Run

Run a test from `sim/`:

```bat
cd sim
run.bat regression_test 1
```

Or run manually with Vivado Simulator:

```bat
cd sim
xvlog -sv -L uvm -f filelist.f
xelab tb_top -debug typical -s top_sim -L uvm
xsim top_sim -testplusarg UVM_TESTNAME=regression_test -sv_seed 1 -runall
```

Static lint check (`slang`):

```powershell
slang -f .vscode/slang.f tb/top/tb_top.sv
```

## Bug Injection (`8 / 8` Caught)

Enable any fault-injection macro in `tb/top/tb_top.sv` via `xvlog -d <MACRO>`:
`BUG_INJ_PWDATA_FLIP`, `BUG_INJ_HRDATA_FLIP`, `BUG_INJ_PADDR_OFFSET`, `BUG_INJ_PSTRB_MASK`, `BUG_INJ_PPROT_SWAP`, `BUG_INJ_PWRITE_INV`, `BUG_INJ_HRESP_MASK`, `BUG_INJ_HRDATA_X`.

```bat
cd sim
xvlog -sv -L uvm -d BUG_INJ_HRESP_MASK -f filelist.f
xelab tb_top -debug typical -s top_sim -L uvm
xsim top_sim -testplusarg "UVM_TESTNAME=error_test" -sv_seed 1 -runall
```
