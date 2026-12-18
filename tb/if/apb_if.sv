`ifndef APB_IF_SV
`define APB_IF_SV

interface apb_if #(parameter int ADDRWIDTH = 16) (input HCLK, HRESETn);
  logic                 PCLKEN;   // APB clock enable signal
                                        // APB Output
  logic [ADDRWIDTH-1:0] PADDR;    // APB Address
  logic                 PENABLE;  // APB Enable
  logic                 PWRITE;   // APB Write
  logic           [3:0] PSTRB;    // APB Byte Strobe
  logic           [2:0] PPROT;    // APB Prot
  logic          [31:0] PWDATA;   // APB write data
  logic                 PSEL;     // APB Select

  logic                 APBACTIVE;// APB bus is active;for clock gating
                                        // of APB bus

                                        // APB Input
  logic          [31:0] PRDATA;   // Read data for each APB slave
  logic                 PREADY;   // Ready for each APB slave
  logic                 PSLVERR;  // Error state for each APB slave

  clocking drv_cb @(posedge HCLK);
    default input #1step output #0ns;

    input PCLKEN, PADDR, PENABLE, PWRITE, PSTRB, PPROT, PWDATA, PSEL, APBACTIVE;
    output PRDATA, PREADY, PSLVERR;
  endclocking

  clocking mon_cb @(posedge HCLK);
    default input #1step;

    input PADDR, PENABLE, PWRITE, PSTRB, PPROT, PWDATA, PSEL, APBACTIVE, PCLKEN, PRDATA, PREADY, PSLVERR;
  endclocking

  modport DRIVER (clocking drv_cb, input HRESETn);
  modport MONITOR (clocking mon_cb, input HRESETn);

endinterface //apb_if

`endif
