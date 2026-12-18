`ifndef AHB_IF_SV
`define AHB_IF_SV

interface ahb_if #(parameter int ADDRWIDTH = 16) (input HCLK, HRESETn);
  logic                 HSEL;     // Device select
  logic [ADDRWIDTH-1:0] HADDR;    // Address
  logic           [1:0] HTRANS;   // Transfer control
  logic           [2:0] HSIZE;    // Transfer size
  logic           [3:0] HPROT;    // Protection control
  logic                 HWRITE;   // Write control
  logic                 HREADY;   // Transfer phase done
  logic          [31:0] HWDATA;   // Write data

  logic                 HREADYOUT;// Device ready
  logic          [31:0] HRDATA;   // Read data output
  logic                 HRESP;    // Device response

  clocking drv_cb @(posedge HCLK);
    default input #1step output #0ns;
    
    input HREADYOUT, HRDATA, HRESP, HREADY;
    output HSEL, HADDR, HTRANS, HSIZE, HPROT, HWRITE, HWDATA; 
  endclocking

  clocking mon_cb @(posedge HCLK);
    default input #1step;

    input HREADYOUT, HRDATA, HRESP, HSEL, HADDR, HTRANS, HSIZE, HPROT, HWRITE, HREADY, HWDATA; 
  endclocking

  modport DRIVER (clocking drv_cb, input HRESETn);
  modport MONITOR (clocking mon_cb, input HRESETn);

endinterface //ahb_if

`endif
