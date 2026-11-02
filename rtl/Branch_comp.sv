module Branch_comp (
    input [31:0] Data_A , Data_B ,
    input Branch_unsigned,
    output Branch_eq ,Branch_lt);
 
assign Branch_eq = (Data_A == Data_B);
assign Branch_lt = (Branch_unsigned) ? (Data_A < Data_B) : ($signed(Data_A) < $signed(Data_B));
                     
endmodule
