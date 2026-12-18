module branch_comp (
    input logic [31:0] Data_A , Data_B ,
    input logic branch_unsigned,
    output  logic branch_eq ,branch_lt);
 
assign branch_eq = (Data_A == Data_B);
assign branch_lt = (branch_unsigned) ? (Data_A < Data_B) : ($signed(Data_A) < $signed(Data_B));
                     
endmodule
