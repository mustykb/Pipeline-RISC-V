module sg_ctrl import state_pkg::*; (
input state_pkg :: opcode_t by_opcode,
input logic [2:0] func3,
input  logic branch_eq ,branch_lt ,
output logic pc_sel ,reg_wEn, branch_un, a_sel, b_sel, dmem_we,
output logic [1:0] wb_sel ,
output state_pkg :: Imm_sel_states Imm_sel ,
output state_pkg :: alu_sel_states alu_sel
);
   
  
always_comb begin 
    //pc_sel  & branch_un
     pc_sel = 1'b0;
    branch_un = 1'b0;    
    Imm_sel = R_type; 
    reg_wEn = 1'b0;
    a_sel = 1'b0;
    b_sel = 1'b1;
    alu_sel = Sel_add;
    dmem_we = 1'b0;
    wb_sel = 2'd0;
case(by_opcode)

op_jal : begin
pc_sel = 1'b1;  // jal
Imm_sel = J_type; 
reg_wEn = 1'b1;
a_sel = 1'b1;
b_sel = 1'b1;
alu_sel = Sel_add;
wb_sel = 2'd2;
end

op_jalr  : begin
     pc_sel = 1'b1; // jalr
     Imm_sel = I_type; 
     reg_wEn = 1'b1;
     a_sel = 1'b0;
     b_sel = 1'b1;
     alu_sel = Sel_add;
     wb_sel = 2'd2;
end 

op_branch : begin   //branch
a_sel = 1'b1;
b_sel = 1'b1;
Imm_sel = B_type;
     case(func3)
  3'b000 : pc_sel = (branch_eq) ? 1'b1 : 1'b0; //beq
  3'b001 : pc_sel = (~branch_eq) ? 1'b1 : 1'b0; //bne
  3'b100 : pc_sel = (branch_lt) ? 1'b1 : 1'b0; //blt
  3'b101 : pc_sel = ( ~branch_lt) ? 1'b1 : 1'b0; //bge
  3'b110 :begin
     pc_sel = (branch_lt) ? 1'b1 : 1'b0; //bltu
     branch_un = 1'b1;
     end 
  3'b111 :begin
    pc_sel = ( ~branch_lt) ? 1'b1 : 1'b0; //bgeu
    branch_un = 1'b1;
    end 
  default : ;
    
  endcase
end

 op_r : begin
    Imm_sel = R_type; 
     reg_wEn = 1'b1;
     a_sel = 1'b0;
     b_sel = 1'b0;
     alu_sel = Sel_R;
     wb_sel = 2'd1;
 end

op_i  : begin
    Imm_sel = I_type;
     reg_wEn = 1'b1;
     a_sel = 1'b0;
     b_sel = 1'b1;
     alu_sel = Sel_I;
     wb_sel = 2'd1;
end

  op_load :begin
    Imm_sel = I_type;  
     reg_wEn = 1'b1;
      a_sel = 1'b0;
     b_sel = 1'b1;
     alu_sel = Sel_add;
     wb_sel = 2'd0;
  end

  op_store : begin
    Imm_sel = S_type;
     a_sel = 1'b0;
     b_sel = 1'b1; 
     alu_sel = Sel_add;
     dmem_we = 1'b1;
  end
  
  op_lui : begin
    Imm_sel = U_type; 
     reg_wEn = 1'b1;
      a_sel = 1'b0; // dont care 
     b_sel = 1'b1;
     alu_sel = Sel_passb;
     wb_sel = 2'd1;
  end

op_auipc : begin
    Imm_sel = U_type; 
     reg_wEn = 1'b1;
      a_sel = 1'b1;
     b_sel = 1'b1;
     alu_sel = Sel_add;
     wb_sel = 2'd1;
end

default : begin
    pc_sel = 1'b0;
    branch_un = 1'b0;    
    Imm_sel = R_type; 
    reg_wEn = 1'b0;
    a_sel = 1'b0;
    b_sel = 1'b1;
    alu_sel = Sel_add;
    dmem_we = 1'b0;
    wb_sel = 2'd0;
end


endcase
end



endmodule

