`timescale 1ns/100ps

import uvm_pkg::*;
`include "uvm_macros.svh"

import bridge_config_pkg::*;
import bridge_test_pkg::*;
import bridge_env_pkg::*;

module tb_top ();
    localparam  ADDRWIDTH = bridge_config_pkg::ADDRWIDTH;
    localparam  REGISTER_RDATA = bridge_config_pkg::REGISTER_RDATA;
    localparam  REGISTER_WDATA = bridge_config_pkg::REGISTER_WDATA;

    logic HCLK, HRESETn;


apb_if #(ADDRWIDTH) pif  (
    .HCLK(HCLK),
    .HRESETn(HRESETn)
);
ahb_if #(ADDRWIDTH) hif  (
    .HCLK(HCLK),
    .HRESETn(HRESETn)
);

env_config cfg;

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

assign hif.HREADY= hif.HREADYOUT;
initial begin
    HCLK=0;
    HRESETn=0;
    
    pif.PCLKEN=1;

    repeat(2) @(negedge HCLK);
    HRESETn=1;
end

initial begin
    cfg= env_config::type_id::create("cfg");
    cfg.is_active_apb= ACTIVE;
    cfg.is_active_ahb= ACTIVE;
    

    uvm_config_db #(apb_agent_pkg::apb_vif_t)::set(null, "*", "apb_if", pif);
    uvm_config_db #(ahb_agent_pkg::ahb_vif_t)::set(null, "*", "ahb_if", hif);
    uvm_config_db #(env_config)::set(null, "*", "cfg", cfg);

    run_test("rand_test");
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
end
    
endmodule
