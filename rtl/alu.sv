module alu import state_pkg::*; (
    input logic [31:0] a , b ,
    input alu_ctrl_op alu_ctrl_out ,
    output logic [31:0] alu_out
);

always_comb begin 
    
case(alu_ctrl_out)
 alu_ADD: alu_out = a + b ;
  alu_SUB: alu_out = a - b ;
  alu_SLL: alu_out = a << b[4:0];
  alu_SLT: alu_out = ($signed(a )< $signed(b)) ? 32'b1 : 32'b0;
  alu_SLTU: alu_out = (a < b) ? 32'b1 : 32'b0;
  alu_XOR: alu_out = a ^ b ;
  alu_SRL: alu_out = a >> b[4:0];
  alu_SRA: alu_out = $signed(a) >>> b[4:0];
  alu_OR: alu_out = a | b ;
  alu_AND: alu_out = a & b ;
  alu_PASSB : alu_out = b ;                                    //for lui
default : alu_out = a + b ;
endcase

end
endmodule 




