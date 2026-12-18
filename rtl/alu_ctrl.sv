module alu_ctrl import state_pkg::*;(
    input logic [2:0] Func3 ,  // bits 12 to 14 
    input logic Func7_bit5 ,
    input alu_sel_states alu_sel,
    output alu_ctrl_op alu_ctrl_out
) ;

always_comb begin 
     alu_ctrl_out = alu_ADD;
case(alu_sel)
Sel_add : alu_ctrl_out = alu_ADD ;
Sel_I : begin
    case (Func3)
    3'b000 : alu_ctrl_out = alu_ADD;
    3'b001 : alu_ctrl_out = alu_SLL;
    3'b010 : alu_ctrl_out = alu_SLT;
    3'b011 : alu_ctrl_out = alu_SLTU;
    3'b100 : alu_ctrl_out = alu_XOR;
    3'b101 : alu_ctrl_out = (Func7_bit5) ? alu_SRA : alu_SRL; 
    3'b110 : alu_ctrl_out = alu_OR;
    3'b111 : alu_ctrl_out = alu_AND;
    endcase
end
 Sel_R : begin
    case (Func3)
    3'b000 : alu_ctrl_out = (Func7_bit5 )? alu_SUB :  alu_ADD;
    3'b001 : alu_ctrl_out = alu_SLL;
    3'b010 : alu_ctrl_out = alu_SLT;
    3'b011: alu_ctrl_out = alu_SLTU;
    3'b100 : alu_ctrl_out = alu_XOR;
    3'b101 : alu_ctrl_out = (Func7_bit5) ? alu_SRA : alu_SRL ;
    3'b110 : alu_ctrl_out = alu_OR;
    3'b111 : alu_ctrl_out = alu_AND;
    endcase
 end
 Sel_passb : alu_ctrl_out = alu_PASSB; //for lui


endcase
end

endmodule

