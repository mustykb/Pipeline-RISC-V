module pipeline_top (
input clk , reset 
);
 import struc_pkg ::*;
 import state_pkg::*;
logic [31:0] pc_f , pc_d, pc_x, pc_m ;
logic [31:0] instruction , inst_d;
logic [31:0] rs1_x, rs2_x ,rs2_m,alu_m, aluin_up, aluin_d, alu_x ,dmem_out, data_wb;
logic [31:0] imm_out;

logic [31:0] data_a , data_b;
logic [1:0] wb_sel;
logic branch_un, branch, jump ,memread, reg_we, dmem_we ,pc_sel, a_sel, b_sel, branch_eq, branch_lt ;
Imm_sel_states imm_sel;
alu_sel_states alu_sel;
alu_ctrl_op alu_ctrl_out;
opcode_t by_opcode;
INST_X inst_x, inst_x_l;
INST_M inst_m, inst_m_l;
INST_W inst_w, inst_w_l;

 always_comb begin 
    aluin_up = (inst_x.a_sel) ? pc_x : rs1_x;
    aluin_d =(inst_x.b_sel) ? inst_x.imm : rs2_x;
    inst_x_l = '{imm : imm_out , rs1_address : inst_d[19:15] ,rs2_address :inst_d[24:20] ,rd_address :inst_d[11:7] ,
                       func3:inst_d[14:12],wb_sel : wb_sel, func7_5 : inst_d[30], a_sel:a_sel, b_sel:b_sel ,branch_un : branch_un, 
                         branch : branch, jump : jump ,memread : memread, reg_we : reg_we, dmem_we:dmem_we  ,alu_sel : alu_sel};


    inst_m_l = '{rd_address : inst_x.rd_address, func3 : inst_x.func3 ,wb_sel : inst_x.wb_sel , memread 
                                                       : inst_x.memread ,reg_we : inst_x.reg_we ,dmem_we:inst_x.dmem_we};
    
    inst_w_l = '{rd_address : inst_m.rd_address , reg_we : inst_m.reg_we};
    by_opcode = opcode_t'(inst_d[6:2]);
 end

 always_ff @( posedge clk  ) begin 
    if(reset) begin
    pc_f <= 32'b0;
    inst_d <= 32'h00000013;
    inst_x <= '0;
    inst_m <= '0;
    inst_w <= '0;
    end
    else begin
        pc_f <= (pc_sel) ? {alu_x[31:1] , 1'b0} : pc_f + 32'd4;
        pc_d <= pc_f ;
        pc_x <= pc_d;
        pc_m <= pc_x;
        inst_d <= instruction;
        inst_x <= inst_x_l;
        inst_m <= inst_m_l;
        inst_w <= inst_w_l;
       rs1_x <= data_a;
       rs2_x <= data_b;
       rs2_m <= rs2_x;
       alu_m <= alu_x;
       data_wb <= (inst_m.wb_sel == 2'b00) ? dmem_out :
                  (inst_m.wb_sel == 2'b01) ? alu_m : (pc_m + 32'd4);
     
    end
 end
 imem inst_mem(pc_f ,instruction );
register_file reg_file (data_wb,inst_d[19:15],inst_d[24:20],inst_w.rd_address , inst_w.reg_we,clk ,data_a, data_b ); 
imm_gen immed_gen (inst_d[31:7], imm_sel, imm_out);
branch_comp br_cmp (rs1_x , rs2_x, inst_x.branch_un, branch_eq, branch_lt);
branch_unit br_unit(inst_x.branch , inst_x.jump, inst_x.func3, branch_eq, branch_lt, pc_sel);
alu_ctrl aluctrl (inst_x.func3, inst_x.func7_5, inst_x.alu_sel, alu_ctrl_out );
alu alu_unit (aluin_up, aluin_d, alu_ctrl_out,alu_x );
dmem dmem_unit (inst_m.dmem_we, rs2_m, alu_m, clk, inst_m.func3, dmem_out );

pipe_ctrl ctrll (by_opcode, inst_d[14:12], reg_we, branch_un, a_sel, b_sel, dmem_we, branch, jump ,memread ,wb_sel, imm_sel, alu_sel);
endmodule