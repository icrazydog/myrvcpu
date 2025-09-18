`ifndef LIB_CPU_SVH
`define LIB_CPU_SVH

package lib_cpu;

typedef struct packed {
    logic [63:0] x0,x1_ra,x2_sp,x10_a0,x11_a1,x12_a2,pc;
    logic state_zf,state_cf;
} CPU_REGS;

typedef enum logic [6:0] {
    LOAD='b0000011, STORE='b0100011, OP_IMM='b0010011, OP='b0110011,JAL='b1101111,BRANCH='b1100011,NOP_EX='b0
} OPCODE;

typedef enum logic [2:0] {
    NON,ADDI,SUBI_EX,ADD,BEQ,BNE
} SUB_OPCODE;

endpackage
`endif