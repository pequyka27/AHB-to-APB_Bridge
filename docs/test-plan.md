# Test plan - AHB/APB Bridge

Planned tests, not passing results. Baseline: 16-bit address, 32-bit data, REGISTER_RDATA=1, REGISTER_WDATA=0, synchronous 1:1 clocking.

| ID | Scenario | Checking |
| --- | --- | --- |
| BR-01 | Single read/write | Request mapping and successful response/data |
| BR-02 | Back-to-back read/write combinations | AHB address/data phase association, no lost or duplicated transaction |
| BR-03 | Byte/halfword/word writes at legal offsets | Word-aligned APB address and correct PSTRB |
| BR-04 | Read sizes and HPROT patterns | Documented read data lanes and PPROT mapping |
| BR-05 | Zero, one, several and random wait cycles | Stable APB request, no premature AHB completion |
| BR-06 | Read/write error, with/without waits | Completed APB error maps to two-cycle AHB ERROR response |
| BR-07 | IDLE/BUSY/unselected AHB cycles | No unintended APB access |
| BR-08 | Reset in idle/setup/access/wait/error | Flush expected transactions; correct recovery |
| BR-09 | Supported 1:1, 1:2, 1:4 synchronous clocks | Correct PCLKEN/phase relationship and transfer behavior |
| BR-10 | REGISTER_RDATA/REGISTER_WDATA combinations | Same functional mapping with configuration-specific latency |
| BR-11 | Reproducible random legal traffic | Scoreboard and SVA, recorded seed and configuration |

## Scoreboard contract

- Capture accepted AHB address/control only when HSEL, active HTRANS and HREADY permit acceptance. Associate write data with the correct data phase.
- PADDR equals the captured HADDR with bits [1:0] cleared, not always the unmodified HADDR. Derive PSTRB from legal HSIZE/offset/HWRITE.
- Check PWRITE/PWDATA and the implemented HPROT-to-PPROT mapping.
- Match PRDATA to HRDATA on successful completed reads. Error responses need separate data-comparison policy.
- AHB stalls include APB setup/access, waits, registration and clock-enable effects. Do not equate HREADYOUT-low cycles with PREADY-low cycles.
- Check error sequence: HRESP=1/HREADYOUT=0 then HRESP=1/HREADYOUT=1, with correct request association and recovery.
- Reset aborts must flush scoreboard queues explicitly.

## APB responder modes

RTL test slave: directed addresses 0x000/004/008/00C produce 0-3 wait states; 0x0F0/0F4/0F8/0FC additionally signal errors. These aliases refer to the same Data0 storage, not independent registers. Connect slave PADDR to bridge PADDR[11:2]. Review its write-side effects even on an error.

Reactive agent: independently choose read data, wait cycles and error response. Use its documented storage policy for read-after-write tests. It replaces, rather than drives alongside, the RTL slave.

## Acceptance

Trace each mandatory requirement to tests/checkers/coverage. Close all reachable planned mandatory bins or document reviewed exclusions. Separate code coverage from functional coverage; no arbitrary percentage proves completeness. Do not demand unreachable FSM states in a fixed parameter configuration.
