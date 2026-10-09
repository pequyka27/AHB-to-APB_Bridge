interface ahb_if #(parameter int ADDRWIDTH = 16) (input HCLK, HRESETn);
  logic                 HSEL;     // Device select
  logic [ADDRWIDTH-1:0] HADDR;    // Address
  logic           [1:0] HTRANS;   // Transfer control
  logic           [2:0] HSIZE;    // Transfer size
  logic           [3:0] HPROT;    // Protection control
  logic                 HWRITE;   // Write control
  logic                 HREADY;   // Transfer phase done
  logic          [31:0] HWDATA;   // Write data

  logic                  HREADYOUT;// Device ready
  logic          [31:0] HRDATA;   // Read data output
  logic                 HRESP;    // Device response

  clocking DRV @(posedge HCLK);
    default input #1step output #1ns;
    
    input HREADYOUT, HRDATA, HRESP;
    output HSEL, HADDR, HTRANS, HSIZE, HPROT, HWRITE, HREADY, HWDATA; 
  endclocking

  clocking MON @(posedge HCLK);
    default input #1step;

    input HREADYOUT, HRDATA, HRESP, HSEL, HADDR, HTRANS, HSIZE, HPROT, HWRITE, HREADY, HWDATA; 
  endclocking

  modport DRIVER (clocking DRV, input HRESETn);
  modport MONITOR (clocking MON, input HRESETn);

endinterface //ahb_if
