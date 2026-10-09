# RTL setup

Original source: Projects/third_party/Arm-cmsdk-m0/AT510-MN-80001-r2p0-00rel0/logical.
The two vendor files are retained unchanged with original notices. No optional ARM_AHB_ASSERT_ON macro is enabled: that legacy assertion path requires OVL not assembled here.

sim/rtl.f is relative to sim/. check_elaboration.ps1 checks four bridge registration configurations and the optional test slave independently. This is syntax/hierarchy checking, not functional simulation, timing validation or an integrated testbench.

Testbench architecture is still planned. Keep exactly one APB response driver. Use PCLK=HCLK/PCLKEN=1 first; later provide synchronous divided PCLK with correct enable phase.

## Setup check - 2026-10-05

Verilator 5.046 passed dependency elaboration for all four REGISTER_RDATA/REGISTER_WDATA combinations and for cmsdk_apb_test_slave independently. Warnings were not suppressed or made nonfatal by this script. Both local RTL files match their source-package SHA-256 hashes.

This does not test bus transactions, integrated wiring, clock ratios, SVA, UVM or functional coverage; those remain planned work.
