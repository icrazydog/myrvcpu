`timescale 1ns / 1ps

interface clk_bus_if();
    logic clk;
    logic n_reset;
    modport primary(input clk,input n_reset);
endinterface