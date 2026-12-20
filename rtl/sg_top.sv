module sg_top import state_pkg::*; (
input logic clk ,
input logic reset
);
logic [31:0] pc, pc_downed ,alu_out ,pc_4 , data_a, data_b, aluin_up, aluin_d, imm, dmem_out, wb;
/* verilator lint_off UNUSEDSIGNAL */
logic [31:0] instruction;   // we decided to drop the [1:0] bits of opcode since they are always equal to 11 and that give us an unused bits warning 
/* verilator lint_on UNUSEDSIGNAL */
logic pc_sel, reg_wEn, branch_un, branch_eq, branch_lt , a_sel, b_sel, dmem_we;
Imm_sel_states imm_sel;
alu_sel_states alu_sel;
alu_ctrl_op alu_ctrl_out;
logic [1:0] wb_sel;
logic [2:0] func3;
always_ff @( posedge clk ) begin 
 if(reset) begin
   pc <= 32'b0; 
   end
 else begin
    pc <= (pc_sel) ? pc_downed : pc_4 ;
 
   end
 end


always_comb begin 
    func3 = instruction [14:12];
    pc_4 = pc + 32'd4 ;
    pc_downed = {alu_out[31:1] , 1'b0}; // we use this because if jalr , when pc = reg + imm the register might contain and odd number but address are even , so we round the lsb down to 0 .
    aluin_up = (a_sel) ? pc : data_a;
    aluin_d = (b_sel) ? imm : data_b;
    wb = (wb_sel == 2'b00) ? dmem_out : (wb_sel == 2'b01) ? alu_out : pc_4;
end

imem inst_mem (pc ,instruction);
register_file reg_file (wb ,instruction[19:15], instruction[24:20], instruction[11:7], reg_wEn, clk, data_a, data_b );
branch_comp brnch_comp(data_a, data_b, branch_un, branch_eq ,branch_lt );
imm_gen immgen (instruction[31:7] ,imm_sel ,imm);
alu_ctrl aluctrl (func3, instruction[30], alu_sel, alu_ctrl_out );
alu alu_mod ( aluin_up,aluin_d, alu_ctrl_out, alu_out);
dmem dmem_mod (dmem_we, data_b,alu_out, clk, func3,dmem_out );
sg_ctrl control (instruction[6:2], func3, branch_eq, branch_lt, pc_sel, reg_wEn, branch_un, a_sel, b_sel, dmem_we, wb_sel, imm_sel, alu_sel);
endmodule 
