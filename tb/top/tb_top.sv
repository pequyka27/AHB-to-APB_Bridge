`timescale 1ns/100ps

import uvm_pkg::*;
`include "uvm_macros.svh"

import bridge_test_pkg::*;
import bridge_env_pkg::*;

module tb_top ();
    parameter     ADDRWIDTH = 16;
    parameter     REGISTER_RDATA = 1;
    parameter     REGISTER_WDATA = 0;

    logic HCLK, HRESETn;


apb_if #(ADDRWIDTH) pif  (
    .HCLK(HCLK),
    .HRESETn(HRESETn)
);
ahb_if #(ADDRWIDTH) hif  (
    .HCLK(HCLK),
    .HRESETn(HRESETn)
);

bridge_env_config cfg;


cmsdk_ahb_to_apb #(
    .ADDRWIDTH(ADDRWIDTH),
    .REGISTER_RDATA(REGISTER_RDATA),
    .REGISTER_WDATA(REGISTER_WDATA)
) dut (
    .HCLK(HCLK),
    .HRESETn(HRESETn),
    .PCLKEN(pif.PCLKEN),
    .HSEL(hif.HSEL),
    .HADDR(hif.HADDR),
    .HTRANS(hif.HTRANS),
    .HSIZE(hif.HSIZE),
    .HPROT(hif.HPROT),
    .HWRITE(hif.HWRITE),
    .HREADY(hif.HREADY),
    .HWDATA(hif.HWDATA),
    .HREADYOUT(hif.HREADYOUT),
    .HRDATA(hif.HRDATA),
    .HRESP(hif.HRESP),
    .PADDR(pif.PADDR),
    .PENABLE(pif.PENABLE),
    .PPROT(pif.PPROT),
    .PWRITE(pif.PWRITE),
    .PSTRB(pif.PSTRB),
    .PWDATA(pif.PWDATA),
    .PSEL(pif.PSEL),
    .APBACTIVE(pif.APBACTIVE),
    .PRDATA(pif.PRDATA),
    .PREADY(pif.PREADY),
    .PSLVERR(pif.PSLVERR)
);

initial begin
    forever begin
        #5 HCLK=~HCLK;
    end
end

initial begin
    
end

initial begin
    HCLK=0;
    HRESETn=0;
    pif.PCLKEN=0;

    hif.HSEL=0;
    hif.HREADY=0;
    pif.PREADY=0;

    repeat(2) @(negedge HCLK);
    HRESETn=1;
end

initial begin
    cfg= bridge_env_config::type_id::create("cfg");
    cfg.ADDRWIDTH = ADDRWIDTH;
    cfg.REGISTER_RDATA = REGISTER_RDATA;
    cfg.REGISTER_WDATA = REGISTER_WDATA;

    uvm_config_db #(virtual ahb_if #(ADDRWIDTH))::set(null, "*", "ahb_if", hif);
    uvm_config_db #(virtual apb_if #(ADDRWIDTH))::set(null, "*", "apb_if", pif);
    uvm_config_db #(bridge_env_config)::set(null, "*", "cfg", cfg);

    run_test("dummy_test");
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
end
    
endmodule
