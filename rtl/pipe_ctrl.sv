module pipe_ctrl import state_pkg::*; (
input state_pkg :: opcode_t by_opcode,
input logic [2:0] func3,
output logic reg_wEn, branch_un, a_sel, b_sel, dmem_we,branch, jump ,memread ,
output logic [1:0] wb_sel ,
output state_pkg :: Imm_sel_states Imm_sel ,
output state_pkg :: alu_sel_states alu_sel
);
   
  
always_comb begin 
    branch  = 1'b0;
    jump    = 1'b0;
    memread = 1'b0;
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

Imm_sel = J_type; 
reg_wEn = 1'b1;
a_sel = 1'b1;
b_sel = 1'b1;
alu_sel = Sel_add;
wb_sel = 2'd2;
jump = 1'b1;
end

op_jalr  : begin

     Imm_sel = I_type; 
     reg_wEn = 1'b1;
     a_sel = 1'b0;
     b_sel = 1'b1;
     alu_sel = Sel_add;
     wb_sel = 2'd2;
     jump = 1'b1;
end 

op_branch : begin
    branch = 1'b1;
    a_sel  = 1'b1;
    b_sel = 1'b1;
    Imm_sel = B_type;
    case (func3)
        3'b110, 3'b111 : branch_un = 1'b1;  // bltu, bgeu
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
     memread = 1'b1;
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
    
    branch_un = 1'b0;    
    Imm_sel = R_type; 
    reg_wEn = 1'b0;
    a_sel = 1'b0;
    b_sel = 1'b1;
    alu_sel = Sel_add;
    dmem_we = 1'b0;
    wb_sel = 2'd0;
    branch = 1'b0;
    jump = 1'b0;
    memread =1'b0;
end


endcase
end



endmodule

