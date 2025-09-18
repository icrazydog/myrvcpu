`timescale 1ns / 1ps

//`include "lib_cpu.svh"

module decoder import lib_cpu::*;(
    input logic[31:0] instruction,
    output OPCODE opcode,
    output SUB_OPCODE sub_opcode,
    output logic [4:0] rs1,rs2,rd,
    output logic[20:0] imm
);

    always_comb begin
        sub_opcode = NON;
        imm = 'b0;
        rs1 = 'b0;
        rs2 = 'b0;
        rd = 'b0;
        
        case(instruction[6:0])
            //I-type
            LOAD:   begin
                opcode = LOAD;
                imm[11:0] = instruction[31:20];
                rs1 = instruction[19:15];
                rd = instruction[11:7];
                //width = instruction[14:12]; bytes = 2^width
            end
            //S-type
            STORE:   begin
                opcode = STORE;
                imm[11:5] = {instruction[31:25],instruction[11:7]};
                rs2 = instruction[24:20];
                rs1 = instruction[19:15];
                //width = instruction[14:12]; bytes = 2^width
            end
            //I-type
            OP_IMM:   begin
                opcode = OP_IMM;
                imm[11:0] = instruction[31:20];
                rs1 = instruction[19:15];
                rd = instruction[11:7];
                
                case(instruction[14:12])
                    'b000:sub_opcode = ADDI;
                    'b001:sub_opcode = imm[11] == 1 ? SUBI_EX : NON;
                endcase
            end
            //R-type
            OP:   begin
                opcode = OP;
                rs2 = instruction[24:20];
                rs1 = instruction[19:15];
                rd = instruction[11:7];
                
                case(instruction[14:12])
                    'b000:sub_opcode = ADD;
                endcase
                //funct7 = instruction[31:25]; funct7==0
            end
            //J-type
            JAL:   begin
                opcode = JAL;
                rd = instruction[11:7];
                imm[20:0] = {instruction[31],instruction[19:12],instruction[20],instruction[30:21],1'b0};                
            end
            //B-type
            BRANCH:   begin
                opcode = BRANCH;
                rs2 = instruction[24:20];
                rs1 = instruction[19:15];
                imm[12:0] = {instruction[31],instruction[7],instruction[30:25],instruction[11:8],1'b0};
                
                case(instruction[14:12])
                    'b000:sub_opcode = BEQ;
                    'b001:sub_opcode = BNE;
                endcase
            end
            //my extend instruction
            NOP_EX:   begin
                //real nop:ADDI x0,x0,0
                opcode = NOP_EX;
            end         
            
        endcase
    end

endmodule