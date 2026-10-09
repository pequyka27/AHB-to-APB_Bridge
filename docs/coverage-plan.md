# Coverage plan

Sample observed accepted/completed transactions; tests are not implemented yet.

| Area | Bins / focused crosses |
| --- | --- |
| Transfers | Read/write and back-to-back combinations |
| Size/offset | Byte offsets 0-3; halfword 0/2; word 0 |
| Protection | Implemented HPROT/PPROT mapping |
| Waits | 0, 1, 2, 3+, bounded random |
| Response | Success/error x read/write x wait class |
| Clock/config | Supported ratios x REGISTER_RDATA/REGISTER_WDATA |
| Reset | Idle, setup, access, wait, error |
| Inactive traffic | IDLE, BUSY, HSEL low |

Avoid unsupported alignment/size bins in legal regressions. Code/FSM coverage is reported separately, with parameter-dependent reachability exclusions. Observe HRESP and reset corner cases; do not close coverage by merely generating an input sequence.

RAL coverage belongs to the separate APB GPIO exercise. The bridge has no CSRs.
