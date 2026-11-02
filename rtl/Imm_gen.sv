module Imm_gen import state_pkg::*;
(
    input [31:7] Instruction,
    input Imm_sel_states Imm_sel,
    output [31:0] Imm_out
);

always_comb begin
case (Imm_sel) 
R_type : Imm_out = 32'b0 ;
I_type : Imm_out ={{20{Instruction[31]}}  , Instruction[31:20]} ;
S_type : Imm_out = {{20{Instruction[31]}} , Instruction[31:25], Instruction[11:7]} ;
 B_type : Imm_out = { {19{Instruction[31]}},Instruction[31], Instruction[7], Instruction[30:25] ,Instruction[11:8],1'b0};
U_type : Imm_out = {{12{Instruction[31]}},Instruction[31:12]};
J_type :  Imm_out = { {11{Instruction[31]}} ,Instruction[31], Instruction[19:12], Instruction[20] , Instruction[30:21], 1'b0};
default: Imm_out = 32'b0;
endcase
end
endmodule
