module ALU import state_pkg::*; (
    input A_sel ,B_sel ,
    input [31:0] Imm_out ,Data_A , Data_B ,pc ,
    input alu_ctrl_op ALU_ctrl_out ,
    output logic [31:0] ALU_out
);

logic [31:0] ALU_in_A , ALU_in_B;
assign ALU_in_A = (A_sel) ? pc : Data_A ;
assign ALU_in_B = (B_sel) ? Imm_out : Data_B;

always_comb begin 
    
case(ALU_ctrl_out)
 ALU_ADD: ALU_out = ALU_in_A + ALU_in_B ;
  ALU_SUB: ALU_out = ALU_in_A - ALU_in_B ;
  ALU_SLL: ALU_out = ALU_in_A << ALU_in_B[4:0];
  ALU_SLT: ALU_out = ($signed(ALU_in_A )< $signed(ALU_in_B)) ? 32'b1 : 32'b0;
  ALU_SLTU: ALU_out = (ALU_in_A < ALU_in_B) ? 32'b1 : 32'b0;
  ALU_XOR: ALU_out = ALU_in_A ^ ALU_in_B ;
  ALU_SRL: ALU_out = ALU_in_A >> ALU_in_B[4:0];
  ALU_SRA: ALU_out = $signed(ALU_in_A) >>> ALU_in_B[4:0];
  ALU_OR: ALU_out = ALU_in_A | ALU_in_B ;
  ALU_AND: ALU_out = ALU_in_A & ALU_in_B ;
  ALU_PASSB : ALU_out = ALU_in_B ;                                    //for lui
default : ALU_out = ALU_in_A + ALU_in_B ;
endcase

end
endmodule 



