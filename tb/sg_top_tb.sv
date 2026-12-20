module sg_top_tb ();
logic clk = 0, reset ;
 initial forever #10 clk = ~clk;

 int checks = 0 ,err = 0 ,pass = 0;

sg_top dut_top (clk , reset);
initial begin

string prog_file;                                       
if (!$value$plusargs("prog=%s", prog_file))                // reads +prog=... from the command line
    $fatal(1, "missing +prog=<file.hex>");
$readmemh(prog_file, dut_top.inst_mem.i_mem);             // loads straight into imem's array
   
 reset = 1;
 repeat (2) @(negedge clk);
 reset = 0;
 repeat (10) @(negedge clk);
check_reg(1,5);
check_reg(2,8);
check_reg(3,13);
check_reg(0, 0);                              // x0 must stay 0
for (int i = 4; i < 32; i++) check_reg(i, 0); // nothing else got written
 $display("checked : %0d" , checks);
 $display("Passed : %0d ", pass);
 $display("errors : %0d " , err);
 $finish;
end

initial begin
 #100000;
    $fatal(1, "TIMEOUT");
end

task automatic check_reg(input int reg_num, input logic [31:0] value);
    checks += 1;
    if(value !== dut_top.reg_file.Register[reg_num]) begin
      err += 1;
    end
    else pass += 1;
endtask

endmodule

