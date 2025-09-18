`timescale 1ns / 1ps

//`include "lib_cpu.svh"

module write_regs import lib_cpu::*;(
    clk_bus_if.primary clk_bus,
    output CPU_REGS current,
    input CPU_REGS next,
    output logic tp_led
);
   always_ff @(posedge clk_bus.clk or negedge clk_bus.n_reset) begin
       if(~clk_bus.n_reset) begin
           current <= '0;
           tp_led <= 'b0;
       end else begin
           current <= next;
           tp_led <= ~tp_led;
       end
   end
endmodule