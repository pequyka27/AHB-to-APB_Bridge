interface apb_interface;
  input  wire                 HCLK;    
  input  wire                 HRESETn;  // Reset

  input  wire                 HSEL;     // Device select
  input  wire [ADDRWIDTH-1:0] HADDR;    // Address
  input  wire           [1:0] HTRANS;   // Transfer control
  input  wire           [2:0] HSIZE;    // Transfer size
  input  wire           [3:0] HPROT;    // Protection control
  input  wire                 HWRITE;   // Write control
  input  wire                 HREADY;   // Transfer phase done
  input  wire          [31:0] HWDATA;   // Write data

  output reg                  HREADYOUT;// Device ready
  output wire          [31:0] HRDATA;   // Read data output
  output wire                 HRESP;    // Device response
endinterface //ahb_interface
