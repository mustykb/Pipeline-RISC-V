module sg_top_tb ();
logic clk = 0, reset ;
 initial forever #10 clk = ~clk;

 int checks = 0 ,err = 0 ,pass = 0;
int fd;
sg_top dut_top (clk , reset);

string prog_file; 
string exp_file;
logic [31:0] expected_regs [32];
initial begin

                                      
if (!$value$plusargs("prog=%s", prog_file))                // reads +prog=... from the command line
    $fatal(1, "missing +prog=<file.hex>");           // loads straight into imem's array
 fd = $fopen(prog_file, "r");
if (fd == 0) $fatal(1, "can't open %s", prog_file);
$readmemh(prog_file, dut_top.inst_mem.i_mem);  
$fclose(fd);

if (!$value$plusargs("exp=%s", exp_file))                // reads +prog=... from the command line
    $fatal(1, "missing +exp=<file.hex>");
fd = $fopen(exp_file, "r");
if (fd == 0) $fatal(1, "can't open %s", exp_file);
$readmemh(exp_file, expected_regs);
$fclose(fd);

 reset = 1;
 repeat (2) @(negedge clk);
 reset = 0;
 repeat (1000) @(negedge clk);
for (int i = 0; i < 32; i++) check_reg(i,expected_regs[i] ); // nothing else got written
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
      $display("FAIL x%0d: got %h, expected %h", reg_num, dut_top.reg_file.Register[reg_num], value);
    end
    else pass += 1;
endtask

endmodule

