interface apb_interface;
  input  wire                 PCLKEN;   // APB clock enable signal
                                        // APB Output
  output wire [ADDRWIDTH-1:0] PADDR;    // APB Address
  output wire                 PENABLE;  // APB Enable
  output wire                 PWRITE;   // APB Write
  output wire           [3:0] PSTRB;    // APB Byte Strobe
  output wire           [2:0] PPROT;    // APB Prot
  output wire          [31:0] PWDATA;   // APB write data
  output wire                 PSEL;     // APB Select

  output wire                 APBACTIVE;// APB bus is active;for clock gating
                                        // of APB bus

                                        // APB Input
  input  wire          [31:0] PRDATA;   // Read data for each APB slave
  input  wire                 PREADY;   // Ready for each APB slave
  input  wire                 PSLVERR;  // Error state for each APB slave
endinterface //apb_interface
