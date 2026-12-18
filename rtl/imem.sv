module imem (
/* verilator lint_off UNUSEDSIGNAL */
input logic [31:0] pc ,    // first 2 bits of pc are 00 because of the nature of inst jumping,1024 bits need 10 indexing bits , which are taken from pc as [11:2]
/* verilator lint_on UNUSEDSIGNAL */
output logic [31:0] instruction
);
logic [31:0] i_mem [1023:0];
  initial $readmemh("a file to be named.hex", i_mem);
  assign instruction = i_mem[pc[11:2]];
endmodule


