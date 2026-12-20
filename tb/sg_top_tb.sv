module sg_top_tb ();
logic clk = 0, reset ;
 initial forever #10 clk = ~clk;

 int checks = 0 ,err = 0 ,pass = 0;
 
sg_top dut_top (clk , reset);

initial begin
 reset = 1;
 repeat (2) @(negedge clk);
 reset = 0;
 repeat (10) @(negedge clk);
 if(dut_top.reg_file.Register[3] !== 32'd12 ) begin
    err += 1;
   $fatal(1, "FAIL: x3=%0d expected 12", dut_top.reg_file.Register[3]);
 end
 else pass +=1;
 checks +=1;
 $display("checked : %0d" , checks);
 $display("Passed : %0d ", pass);
 $display("errors : %0d " , err);
 $finish;
end

initial begin
 #100000;
    $fatal(1, "TIMEOUT");
end
endmodule

