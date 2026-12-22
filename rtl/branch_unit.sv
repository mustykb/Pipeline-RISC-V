module branch_unit (
    input  logic       branch, jump,
    input  logic [2:0] func3,
    input  logic       branch_eq, branch_lt,
    output logic       pc_sel
);

always_comb begin
    pc_sel = 1'b0;
    if (jump)
        pc_sel = 1'b1;              // jal, jalr: always
    else if (branch)
        case (func3)
            3'b000 : pc_sel =  branch_eq;   // beq
            3'b001 : pc_sel = ~branch_eq;   // bne
            3'b100 : pc_sel =  branch_lt;   // blt
            3'b101 : pc_sel = ~branch_lt;   // bge
            3'b110 : pc_sel =  branch_lt;   // bltu
            3'b111 : pc_sel = ~branch_lt;   // bgeu
            default : pc_sel = 1'b0;
        endcase
end

endmodule