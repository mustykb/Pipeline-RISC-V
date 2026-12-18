package state_pkg;
    typedef enum logic[2:0]  {R_type ,I_type, S_type, B_type, U_type,J_type } Imm_sel_states;
    typedef enum logic [1:0]  {Sel_add ,Sel_I, Sel_R ,Sel_passb  } alu_sel_states;
    typedef enum logic [3:0] {
  alu_ADD,
  alu_SUB,
  alu_SLL,
  alu_SLT,
  alu_SLTU,
  alu_XOR,
  alu_SRL,
  alu_SRA,
  alu_OR,
  alu_AND,
  alu_PASSB
    } alu_ctrl_op;   // states of the out of alu_ctrl
typedef enum logic [4:0] {
  op_r      = 5'b01100,
  op_i      = 5'b00100,
  op_load   = 5'b00000,
  op_store  = 5'b01000,
  op_branch = 5'b11000,
  op_jal    = 5'b11011,
  op_jalr   = 5'b11001,
  op_lui    = 5'b01101,
  op_auipc  = 5'b00101
} opcode_t;
endpackage

