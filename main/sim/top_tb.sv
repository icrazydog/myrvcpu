`timescale 1ns / 1ps

module top_tb(
    output logic[6:0] pin_seg_led[2],
    output logic pin_seg_led_sel[2],
    output logic tp_led
);

    logic pin_clk;
    logic pin_n_reset;
    logic[7:0] pin_sw;

    
initial begin
    pin_n_reset = 0;
    pin_clk = 0;
    pin_sw = 'b00001000;
    #10
    pin_n_reset = 1;
    
    #1505 
    $finish();
end

always #5 pin_clk = ~pin_clk;

    
    logic clk;
    prescaler #(.RATIO(2)) prescaler(
        .src(pin_clk),
        .pin_n_reset,
        .out(clk)
    );
    

    clk_bus_if clk_bus();
    assign clk_bus.clk = clk;
    assign clk_bus.n_reset = pin_n_reset;
    
    io_bus_if io_bus();
    assign io_bus.switch = pin_sw;
    assign pin_seg_led = io_bus.seg_led;
    assign pin_seg_led_sel = io_bus.seg_led_sel;
    
    soc soc(.clk_bus, .io_bus,.tp_led);
endmodule

