`timescale 1ns / 1ps

module top(
    input logic pin_clk,
    input logic pin_n_reset,
    input logic[7:0] pin_sw,
    output logic[6:0] pin_seg_led[2],
    output logic pin_seg_led_sel[2],
    output logic tp_led
    
);
    logic clk;
    //second must <= 1s
    parameter period = 0.25;
    parameter ratio = int'(100_000_000 * period);
    
    prescaler #(.RATIO(ratio)) prescaler(
        .src(pin_clk),
        .pin_n_reset(~pin_n_reset),
        .out(clk)
    );
    

    clk_bus_if clk_bus();
    assign clk_bus.clk = clk;
    assign clk_bus.n_reset = ~pin_n_reset;
    
    io_bus_if io_bus();
    assign io_bus.switch = pin_sw;
    assign pin_seg_led = io_bus.seg_led;
    assign pin_seg_led_sel = io_bus.seg_led_sel;
    
    soc soc(.clk_bus, .io_bus,.tp_led);
endmodule

