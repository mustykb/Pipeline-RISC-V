module imm_gen import state_pkg::*;
(
    input logic [31:7] instruction,
    input state_pkg::Imm_sel_states Imm_sel,
    output logic [31:0] Imm_out
);

always_comb begin
case (Imm_sel) 
R_type : Imm_out = 32'b0 ;
I_type : Imm_out ={{20{instruction[31]}}  , instruction[31:20]} ;
S_type : Imm_out = {{20{instruction[31]}} , instruction[31:25], instruction[11:7]} ;
 B_type : Imm_out = { {19{instruction[31]}},instruction[31], instruction[7], instruction[30:25] ,instruction[11:8],1'b0};
U_type : Imm_out = {{12{instruction[31]}},instruction[31:12]};
J_type :  Imm_out = { {11{instruction[31]}} ,instruction[31], instruction[19:12], instruction[20] , instruction[30:21], 1'b0};
default: Imm_out = 32'b0;
endcase
end
endmodule

