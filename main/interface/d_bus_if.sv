`timescale 1ns / 1ps

interface d_bus_if #(parameter ADDR_WIDTH=32, DATA_WIDTH=32) ();
    logic [ADDR_WIDTH-1:0] addr;
    logic write_en;
    wire [DATA_WIDTH-1:0] data;
    modport primary(output addr, output write_en,inout data);
    modport replica(input addr,input write_en,inout data);
endinterface
