`timescale 1ns / 1ps

interface io_bus_if();
    logic[7:0] switch;
    logic[6:0] seg_led[2];
    logic seg_led_sel[2];
    modport primary(input switch, output seg_led, output seg_led_sel);
endinterface