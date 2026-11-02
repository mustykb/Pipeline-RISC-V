module ALU_ctrl import state_pkg::*;(
    input [14:12] Func3 , 
    input [31:25] Func7 ,
    input ALU_sel_states ALU_sel,
    output ALU_ctrl_op ALU_ctrl_out
) 
case(ALU_sel)
Sel_add : ALU_ctrl_out = ALU_ADD ;
Sel_I : begin
     3'b000 : ALU_ctrl_out = ALU_ADD;
    3'b001 : ALU_ctrl_out = ALU_SLL;
    3'b010 : ALU_ctrl_out = ALU_SLT;
    3'b011: ALU_ctrl_out = ALU_SLTU;
    3'b100 : ALU_ctrl_out = ALU_XOR;
    3'b101 : ALU_ctrl_out = (Func7[30] & ALU_SRA) | (~Func7[30] & ALU_SRL);
    3'b110 : ALU_ctrl_out = ALU_OR;
    3'b111 : ALU_ctrl_out = ALU_AND;
end
end 
 Sel_R : begin
    case (Func3)
    3'b000 : ALU_ctrl_out = (Func7[30] & ALU_SUB) | (~Func7[30] & ALU_ADD);
    3'b001 : ALU_ctrl_out = ALU_SLL;
    3'b010 : ALU_ctrl_out = ALU_SLT;
    3'b011: ALU_ctrl_out = ALU_SLTU;
    3'b100 : ALU_ctrl_out = ALU_XOR;
    3'b101 : ALU_ctrl_out = (~Func7[30] & ALU_SRL ) | (Func7[30] & ALU_SRA ); 
    3'b110 : ALU_ctrl_out = ALU_OR;
    3'b111 : ALU_ctrl_out = ALU_AND;
    endcase
 end
 Sel_passb : ALU_ctrl_out = ALU_PASSB; //for lui


endcase


endmodule

