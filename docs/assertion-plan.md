# Assertion plan

Planned SVA, not implemented checkers.

- APB setup/access sequencing and stable request fields through waits, sampled on valid APB clock edges.
- Legal PSEL/PENABLE relationship and response sampling at completion.
- AHB request acceptance and address/data association under HREADY.
- AHB two-cycle ERROR response sequence, including recovery after waits.
- No completion before required APB response; reset-aware cancellation.
- No APB transaction for IDLE/BUSY/unselected AHB traffic.

Separate assertions checking stimulus legality from DUT response properties. Do not freeze all AHB signals blindly during ERROR: legal transfer cancellation must be accounted for. Use transaction checks for data/address mapping and assertions for local timing.

PCLK must be synchronous to HCLK with matching PCLKEN. This project does not verify asynchronous CDC. Parameterize timing expectations rather than using one latency for all registration/clock settings.
