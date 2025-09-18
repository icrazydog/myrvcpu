`timescale 1ns / 1ps

interface i_bus_if #(parameter ADDR_WIDTH=32, DATA_WIDTH=32) ();
    logic [ADDR_WIDTH-1:0] addr;
    logic [DATA_WIDTH-1:0] data;
    modport primary(output addr,input data);
    modport replica(input addr,output data);
endinterface
