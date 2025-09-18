`ifndef LIB_OPERATION_SVH
`define LIB_OPERATION_SVH

`include "lib_cpu.svh"

package lib_operation;
    import lib_cpu::*;
    
    function automatic CPU_REGS nop(CPU_REGS current);
        nop = current;
        nop.state_zf = 1'b0;
        nop.state_cf = 1'b0;
        nop.pc = current.pc + 64'd4;
    endfunction
            
  function automatic logic [63:0] rs2reg(input CPU_REGS cpu_reg,input logic [4:0] rs);
    case(rs)
        0:rs2reg = cpu_reg.x0;
        1:rs2reg = cpu_reg.x1_ra;
        2:rs2reg = cpu_reg.x2_sp;
        10:rs2reg = cpu_reg.x10_a0;
        11:rs2reg = cpu_reg.x11_a1;
        12:rs2reg = cpu_reg.x12_a2;
    endcase
 endfunction
 
  function automatic void set_reg_by_rs(ref CPU_REGS cpu_reg,input logic [4:0] rs,input logic [63:0] val);
    case(rs)
        0:cpu_reg.x0 = val;
        1:cpu_reg.x1_ra = val;
        2:cpu_reg.x2_sp = val;
        10:cpu_reg.x10_a0 = val;
        11:cpu_reg.x11_a1 = val;
        12:cpu_reg.x12_a2 = val;
    endcase
 endfunction

            
    function automatic CPU_REGS load(input CPU_REGS current,input logic[11:0] offset,input logic[4:0] src,input logic[4:0] dest,input logic [63:0] dbus_data,output logic dbus_w_en,
            output logic [63:0] dbus_addr);
        load = nop(current);
        if(dest != 0) begin
            logic [63:0] regsrc = rs2reg(current, src);
            dbus_addr = regsrc + offset;
            set_reg_by_rs(load, dest, dbus_data);
            dbus_w_en = 1'b0;
        end
    endfunction
    
    function automatic CPU_REGS store(input CPU_REGS current,input logic[11:0] offset,input logic[4:0] src,input logic[4:0] dest,output logic [63:0] dbus_data,output logic  dbus_w_en,
            output logic [63:0] dbus_addr);
        logic [63:0] regdest;

        store = nop(current);
        regdest = rs2reg(current, dest);
        dbus_addr = regdest + offset;
        dbus_data = rs2reg(current, src);
        dbus_w_en = 1'b1;
        
    endfunction
    
    function automatic CPU_REGS op_imm(input CPU_REGS current,input SUB_OPCODE sub_opcode,input logic[11:0] imm,input logic[4:0] src,input logic[4:0] dest);
        logic[64:0] result;
        logic [63:0] regsrc;
        
        op_imm = nop(current);
        case(sub_opcode)
            ADDI: begin
                 regsrc = rs2reg(current, src);
                 result = regsrc + imm;
            end
            SUBI_EX: begin
                 regsrc = rs2reg(current, src);
                 result = regsrc - imm[10:0];
            end
        endcase
        if(result[64])
            op_imm.state_cf = 'b1;
        if(result[63:0] == 'b0)
            op_imm.state_zf = 'b1;
        if(dest != 0) 
            set_reg_by_rs(op_imm, dest, result[63:0]);
    endfunction
    
    function automatic CPU_REGS op(input CPU_REGS current,input SUB_OPCODE sub_opcode,input logic[4:0] rs1, input logic[4:0] rs2, input logic[4:0] dest);
        op = nop(current);
        case(sub_opcode)
            ADD: begin
                 logic [63:0] reg1 = rs2reg(current, rs1);
                 logic [63:0] reg2 = rs2reg(current, rs1);
                 logic [64:0] result = reg1 + reg2;
                 if(result[64])
                    op.state_cf = 'b1;
                 if(result[63:0] == 'b0)
                    op.state_zf = 'b1;
                 if(dest != 0)
                    set_reg_by_rs(op, dest, result[63:0]);
            end
        endcase
    endfunction
    
    function automatic CPU_REGS jal(input CPU_REGS current, input logic[20:0] imm, input logic[4:0] rs_next_pc);
        logic[63:0] offset;
        logic[63:0] next_pc;
        
        next_pc = current.pc + 'd4;
        jal = nop(current);
        if(rs_next_pc != 0)
            set_reg_by_rs(jal, rs_next_pc, next_pc);
        offset = $signed(imm);
        jal.pc =  current.pc + offset;
    endfunction
    
    function automatic CPU_REGS branch(input CPU_REGS current,input SUB_OPCODE sub_opcode,input logic[12:0] imm,input logic[4:0] rs1,input logic[4:0] rs2);
        logic[63:0] offset;
        offset = $signed(imm);
        branch = nop(current);
         case(sub_opcode)
            BEQ: begin
                if(rs2reg(current, rs1) == rs2reg(current, rs2))
                    branch.pc = current.pc + offset;
            end
            BNE: begin
                if(rs2reg(current, rs1) != rs2reg(current, rs2))
                    branch.pc = current.pc + offset;
            end
         endcase
    endfunction

endpackage
`endif