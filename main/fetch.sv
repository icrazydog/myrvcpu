`timescale 1ns / 1ps



module fetch (
    i_bus_if.primary i_bus,
    input logic[63:0] pc,
    output logic[31:0] instruction
);

  assign i_bus.addr = pc;
  assign instruction = i_bus.data;

endmodule