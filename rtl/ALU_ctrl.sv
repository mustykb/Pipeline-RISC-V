module ALU_ctrl import state_pkg::*;(
    input logic [2:0] Func3 ,  // bits 12 to 14 
    input logic Func7_bit5 ,
    input alu_sel_states alu_sel,
    output alu_ctrl_op ALU_ctrl_out
) ;

always_comb begin 
     ALU_ctrl_out = ALU_ADD;
case(alu_sel)
Sel_add : ALU_ctrl_out = ALU_ADD ;
Sel_I : begin
    case (Func3)
    3'b000 : ALU_ctrl_out = ALU_ADD;
    3'b001 : ALU_ctrl_out = ALU_SLL;
    3'b010 : ALU_ctrl_out = ALU_SLT;
    3'b011 : ALU_ctrl_out = ALU_SLTU;
    3'b100 : ALU_ctrl_out = ALU_XOR;
    3'b101 : ALU_ctrl_out = (Func7_bit5) ? ALU_SRA : ALU_SRL; 
    3'b110 : ALU_ctrl_out = ALU_OR;
    3'b111 : ALU_ctrl_out = ALU_AND;
    endcase
end
 Sel_R : begin
    case (Func3)
    3'b000 : ALU_ctrl_out = (Func7_bit5 )? ALU_SUB :  ALU_ADD;
    3'b001 : ALU_ctrl_out = ALU_SLL;
    3'b010 : ALU_ctrl_out = ALU_SLT;
    3'b011: ALU_ctrl_out = ALU_SLTU;
    3'b100 : ALU_ctrl_out = ALU_XOR;
    3'b101 : ALU_ctrl_out = (Func7_bit5) ? ALU_SRA : ALU_SRL ;
    3'b110 : ALU_ctrl_out = ALU_OR;
    3'b111 : ALU_ctrl_out = ALU_AND;
    endcase
 end
 Sel_passb : ALU_ctrl_out = ALU_PASSB; //for lui


endcase
end

endmodule

