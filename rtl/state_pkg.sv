package state_pkg;
    typedef enum logic[2:0]  {R_type ,I_type, S_type, B_type, U_type,J_type } Imm_sel_states;
    typedef enum logic [1:0]  {Sel_add ,Sel_I, Sel_R ,Sel_passb  } ALU_sel_states;
    typedef enum logic [3:0] {
  ALU_ADD,
  ALU_SUB,
  ALU_SLL,
  ALU_SLT,
  ALU_SLTU,
  ALU_XOR,
  ALU_SRL,
  ALU_SRA,
  ALU_OR,
  ALU_AND,
  ALU_PASSB
    } alu_ctrl_op;   // states of the out of ALU_ctrl
endpackage
