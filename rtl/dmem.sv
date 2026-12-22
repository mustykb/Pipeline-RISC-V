module dmem(
input logic dmem_we ,
input logic [31:0] data_b ,
/* verilator lint_off UNUSEDSIGNAL */
input logic [31:0]address , // memory is 4kb only , which is 10 bits [11:2] , [1:0] are 0s 
/* verilator lint_on UNUSEDSIGNAL */
input logic clk,
input logic [2:0] func3,
output logic [31:0] dmem_out
);
logic [31:0] d_mem [1023:0];
logic [31:0] word;
logic [1:0] offset;
assign word   = d_mem[address[11:2]];
assign offset = address[1:0];
always_comb begin 
    case(func3)
        3'b000 : dmem_out = {{24{word[8*offset +7]}}, word[8*offset +: 8]} ; //lb (load byte)
        3'b001 : dmem_out = {{16{word[16*offset[1] +15]}},word[16*offset[1] +: 16]};//lh (load half) 
        3'b010 : dmem_out = word;   //lw 
        3'b100 : dmem_out =  {24'b0, word[8*offset +: 8]}; //lb unsigned
        3'b101 : dmem_out ={16'b0 ,word[16*offset[1] +: 16]};  //lh unsigned
        default : dmem_out = word;
    endcase
end
    always_ff @( posedge clk ) begin 
        if(dmem_we) begin
     case(func3)
      3'b0   : d_mem [address[11:2]][8*offset +: 8]  <= data_b[7:0] ;  //storebyte
      3'b1   : d_mem [address[11:2]] [16*offset[1] +: 16]<= data_b[15:0];//storehalf
      3'b010 : d_mem [address[11:2]] <= data_b;
     default : d_mem [address[11:2]] <= data_b;
    endcase
 end
    
end
endmodule
