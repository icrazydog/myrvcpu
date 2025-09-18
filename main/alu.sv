`timescale 1ns / 1ps

//`include "lib_operation.svh"

module alu import lib_operation::*, lib_cpu::*;(
    input OPCODE opcode,
    input SUB_OPCODE sub_opcode,
    input logic [4:0] rs1,rs2,rd,
    input logic[20:0] imm,
    input CPU_REGS current,
    input logic [63:0] dbus_r,
    output logic [63:0] dbus_w,
    output logic  dbus_w_en,
    output logic [63:0] dbus_addr,
    output CPU_REGS next
);

    always_comb begin
        dbus_addr = 'b0;
        dbus_w_en = 'b0;
        case(opcode) 
            NOP_EX:next = nop(current);
            LOAD:next = load(current,imm,rs1,rd,dbus_r,dbus_w_en,dbus_addr);
            STORE:next = store(current,imm,rs2,rs1,dbus_w,dbus_w_en,dbus_addr);
            OP_IMM:next = op_imm(current,sub_opcode,imm,rs1,rd);
            OP:next = op(current,sub_opcode,rs1,rs2,rd);
            JAL:next = jal(current,imm,rd);
            BRANCH:next = branch(current,sub_opcode,imm,rs1,rs2);
        endcase

    end
endmodule