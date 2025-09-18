`timescale 1ns / 1ps

module soc(
    clk_bus_if.primary clk_bus,
    io_bus_if.primary io_bus,
    output logic tp_led
);
    i_bus_if #(.ADDR_WIDTH(64),.DATA_WIDTH(32)) i_bus();
    d_bus_if #(.ADDR_WIDTH(64),.DATA_WIDTH(64)) d_bus();

    cpu_cd001rv64 cpu_cd001rv64(.clk_bus, .d_bus, .i_bus,.tp_led);
    rom rom(.i_bus);
    io_bridge io_bridge(.clk_bus, .io_bus, .d_bus);
endmodule
