package struc_pkg;
typedef struct packed {
    logic [31:0] imm;
    logic [4:0] rs1_address, rs2_address, rd_address;
    logic [2:0] func3;
    logic [1:0] wb_sel;
    logic func7_5 ,a_sel, b_sel , branch_un, branch, jump ,memread; 
    logic reg_we, dmem_we;
    state_pkg::alu_sel_states alu_sel;
} INST_X;

typedef struct packed {
    logic [4:0]  rd_address;
    logic [2:0] func3;
    logic [1:0] wb_sel;
    logic memread,reg_we, dmem_we; 
} INST_M;

typedef struct packed {
    logic [4:0]  rd_address;
    logic reg_we;
} INST_W;
endpackage
