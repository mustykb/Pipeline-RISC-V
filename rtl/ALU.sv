module ALU import state_pkg::*; (
    input logic [31:0] a , b ,
    input alu_ctrl_op ALU_ctrl_out ,
    output logic [31:0] ALU_out
);

always_comb begin 
    
case(ALU_ctrl_out)
 ALU_ADD: ALU_out = a + b ;
  ALU_SUB: ALU_out = a - b ;
  ALU_SLL: ALU_out = a << b[4:0];
  ALU_SLT: ALU_out = ($signed(a )< $signed(b)) ? 32'b1 : 32'b0;
  ALU_SLTU: ALU_out = (a < b) ? 32'b1 : 32'b0;
  ALU_XOR: ALU_out = a ^ b ;
  ALU_SRL: ALU_out = a >> b[4:0];
  ALU_SRA: ALU_out = $signed(a) >>> b[4:0];
  ALU_OR: ALU_out = a | b ;
  ALU_AND: ALU_out = a & b ;
  ALU_PASSB : ALU_out = b ;                                    //for lui
default : ALU_out = a + b ;
endcase

end
endmodule 




