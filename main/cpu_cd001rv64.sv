`timescale 1ns / 1ps

//`include "lib_cpu.svh"

module cpu_cd001rv64 import lib_cpu::*;(
    clk_bus_if.primary clk_bus,
    d_bus_if.primary d_bus,
    i_bus_if.primary i_bus,
    output logic tp_led
);

    CPU_REGS current;
    CPU_REGS next;
    logic[31:0] instruction;
    OPCODE opcode;
    SUB_OPCODE sub_opcode;
    logic [4:0] rs1,rs2,rd;
    logic[20:0] imm;
    logic [63:0] dbus_addr;
    logic [63:0] dbus_r;
    logic [63:0] dbus_w;
    logic  dbus_w_en;

    assign d_bus.addr = dbus_addr;
    assign d_bus.write_en = dbus_w_en;
    assign d_bus.data = d_bus.write_en == 'b1 ? dbus_w : 'bz;
    assign dbus_r = d_bus.data;
    
    fetch fetch(.i_bus,.pc(current.pc),.instruction);
    decoder decoder(.instruction,.opcode,.sub_opcode,.rs1,.rs2,.rd,.imm);
    alu alu(.opcode,.sub_opcode,.rs1,.rs2,.rd,.imm,.current, .dbus_r, .dbus_w,.dbus_w_en,.dbus_addr,.next);
    write_regs write_regs(.clk_bus,.current,.next,.tp_led);

endmodule