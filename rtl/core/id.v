/***********************************************
no mul,div,INST_NOP_OP,INST_FENCE,INST_CSR
***********************************************/

`include "defines.v"

module id #(
    parameter DATA_W=32,
    parameter REG_ADDR_W=5
)(
    //from if_id
    input   wire[DATA_W-1:0]    inst_addr_i,
    input   wire[DATA_W-1:0]    inst_i,
    //to reg
    output  reg[REG_ADDR_W-1:0] rs1_addr_o,
    output  reg[REG_ADDR_W-1:0] rs2_addr_o,
    //from reg
    input   wire[DATA_W-1:0]    rs1_data_i,
    input   wire[DATA_W-1:0]    rs2_data_i,
    //to id_ex
    output  reg[DATA_W-1:0]     inst_addr_o,
    output  reg[DATA_W-1:0]     inst_o,

    output  reg[DATA_W-1:0]     op1_o,  //rs1,rs2
    output  reg[DATA_W-1:0]     op2_o,

    output  reg[REG_ADDR_W-1:0] rd_addr_o, //rd-aim register addr for write result
    output  reg                 reg_wen,  //reg write enable
    // //ALU
    // output  reg[DATA_W-1:0]    base_addr_o,
    // output  reg[DATA_W-1:0]    addr_offset_o

    //to RAM(mem) and ex
    output  reg                 mem_rd_ren_o,
    output  reg[DATA_W-1:0]     mem_rd_addr_o    
);

wire[6:0]   opcode;  //6-0
wire[4:0]   rd;      //11-7
wire[2:0]   funct3;   //14-12
wire[4:0]   rs1;     //19-15
//I instrustion
wire[DATA_W-1:0]  imm_I;     //31-20
wire[4:0]   shamt;
//R instruction
wire[4:0]   rs2;     //24-20
wire[11:0]  funct7;   //31-25
//J
wire[DATA_W-1:0]  imm_J;     //bu to 32bit
//U
wire[DATA_W-1:0]  imm_U;



assign opcode   =inst_i[6:0]    ;
assign rd       =inst_i[11:7]   ;
assign funct3    =inst_i[14:12]  ;
assign rs1      =inst_i[19:15]  ;
//I
assign imm_I    ={{20{inst_i[31]}},inst_i[31:20]}  ;
assign shamt    =inst_i[24:20]  ;
//R
assign rs2      =inst_i[24:20]  ;
assign funct7    =inst_i[31:25]  ;
//J
//has imm<<12, means low 12bit bu 0 
assign imm_J    ={{11{inst_i[31]}},inst_i[31],inst_i[19:12],inst_i[20],inst_i[30:21],1'b0};  
//U
assign imm_U    ={inst_i[31:12],12'd0};



//however, send the instruction and its addr through like pipeline!
always @(*) begin
    inst_addr_o =inst_addr_i;
    inst_o      =inst_i;
end

always @(*) begin
    mem_rd_ren_o =1'b0;
    mem_rd_addr_o=32'b0;

    case(opcode)
        `INST_TYPE_I:begin
            case(funct3)
                `INST_ADDI,`INST_XORI,`INST_ORI,`INST_ANDI,`INST_SLTI,`INST_SLTIU:begin
                    //reg addr
                    rs1_addr_o = rs1;
                    rs2_addr_o = 5'd0;
                    //reg data and imm data
                    op1_o      = rs1_data_i;
                    op2_o      = imm_I;
                    //aim reg for write result from ex
                    rd_addr_o  = rd;
                    reg_wen    = 1'b1;
                end
                `INST_SLLI,`INST_SRI:begin
                    rs1_addr_o = rs1;
                    rs2_addr_o = 5'd0;
                    op1_o      = rs1_data_i;
                    op2_o      = {27'b0,shamt};
                    rd_addr_o  = rd;
                    reg_wen    = 1'b1;
                end

                default:begin
                    rs1_addr_o = 5'd0;
                    rs2_addr_o = 5'd0;
                    op1_o      = 32'd0;
                    op2_o      = 32'd0;
                    rd_addr_o  = 5'd0;
                    reg_wen    = 1'b0;
                end
            endcase
        end
        `INST_TYPE_R_M:begin
            if(funct7==7'b0000000 || funct7==7'b0100000)begin
                case(funct3)
                    `INST_ADD_SUB,`INST_SLL,`INST_SLT,`INST_SLTU,`INST_XOR,`INST_SR,`INST_OR,`INST_AND:begin
                        //two reg addr
                        rs1_addr_o = rs1;
                        rs2_addr_o = rs2;
                        //two reg data 
                        op1_o      = rs1_data_i;
                        op2_o      = rs2_data_i;
                        //aim reg for write result from ex
                        rd_addr_o  = rd;
                        reg_wen    = 1'b1;
                    end

                    default:begin
                        rs1_addr_o = 5'd0;
                        rs2_addr_o = 5'd0;
                        op1_o      = 32'd0;
                        op2_o      = 32'd0;
                        rd_addr_o  = 5'd0;
                        reg_wen    = 1'b0;
                    end
                endcase
            end else if(funct7==7'b0000001) begin
                case(funct3)
                    `INST_MUL,`INST_MULHU,`INST_MULH,`INST_MULHSU:begin
                        //two reg addr
                        rs1_addr_o = rs1;
                        rs2_addr_o = rs2;
                        //two reg data 
                        op1_o      = rs1_data_i;
                        op2_o      = rs2_data_i;
                        //aim reg for write result from ex
                        rd_addr_o  = rd;
                        reg_wen    = 1'b1;
                    end
                    `INST_DIV,`INST_DIVU,`INST_REM,`INST_REMU:begin
                        //two reg addr
                        rs1_addr_o = rs1;
                        rs2_addr_o = rs2;
                        //two reg data 
                        op1_o      = rs1_data_i;
                        op2_o      = rs2_data_i;
                        //aim reg for write result from ex
                        rd_addr_o  = rd;
                        reg_wen    = 1'b1;   //???


                    end
                    default:begin
                        rs1_addr_o = 5'd0;
                        rs2_addr_o = 5'd0;
                        op1_o      = 32'd0;
                        op2_o      = 32'd0;
                        rd_addr_o  = 5'd0;
                        reg_wen    = 1'b0;
                    end
                endcase                
            end
        end
        `INST_TYPE_B:begin
            case(funct3)
                `INST_BEQ,`INST_BNE,`INST_BLT,`INST_BGE,`INST_BLTU,`INST_BGEU:begin
                    rs1_addr_o = rs1;
                    rs2_addr_o = rs2;
                    op1_o      = rs1_data_i;
                    op2_o      = rs2_data_i;
                    rd_addr_o  = 5'd0;
                    reg_wen    = 1'b0;
                end

                default:begin
                    rs1_addr_o = 5'd0;
                    rs2_addr_o = 5'd0;
                    op1_o      = 32'd0;
                    op2_o      = 32'd0;
                    rd_addr_o  = 5'd0;
                    reg_wen    = 1'b0;
                end
            endcase
        end
        `INST_JAL:begin
            rs1_addr_o = 5'd0;  //no read reg and reg data
            rs2_addr_o = 5'd0;
            op1_o      = imm_J;
            op2_o      = 32'd0;
            rd_addr_o  = rd;
            reg_wen    = 1'b1;
        end
        `INST_JALR:begin
            rs1_addr_o = rs1;  
            rs2_addr_o = 5'd0;
            op1_o      = rs1_data_i;         //imm same to I, diff from JAL
            op2_o      = imm_I;
            rd_addr_o  = rd;
            reg_wen    = 1'b1;
        end
        `INST_LUI:begin
            rs1_addr_o = 5'd0; 
            rs2_addr_o = 5'd0;
            op1_o      = imm_U;
            op2_o      = 32'd0;
            rd_addr_o  = rd;
            reg_wen    = 1'b1;
        end
        `INST_AUIPC:begin
            rs1_addr_o = 5'd0; 
            rs2_addr_o = 5'd0;
            op1_o      = imm_U;
            op2_o      = 32'd0;
            rd_addr_o  = rd;
            reg_wen    = 1'b1;
        end
        `INST_TYPE_L:begin
            case(funct3)
                `INST_LB,`INST_LH,`INST_LW,`INST_LBU,`INST_LHU:begin
                    rs1_addr_o = rs1;
                    rs2_addr_o = 5'b0;
                    op1_o      = rs1_data_i;
                    op2_o      = imm_I;
                    rd_addr_o  = rd;
                    reg_wen    = 1'b0;
                    //load instruction
                    mem_rd_ren_o =1'b1;
                    mem_rd_addr_o=rs1_data_i+imm_I;
                end
                default:begin
                    rs1_addr_o = 5'd0;
                    rs2_addr_o = 5'd0;
                    op1_o      = 32'd0;
                    op2_o      = 32'd0;
                    rd_addr_o  = 5'd0;
                    reg_wen    = 1'b0;
                end
            endcase
        end
        `INST_TYPE_S:begin
            case(funct3)
                `INST_SB,`INST_SH,`INST_SW:begin
                    rs1_addr_o = rs1;
                    rs2_addr_o = rs2;
                    op1_o      = rs1_data_i;
                    op2_o      = rs2_data_i;
                    rd_addr_o  = 5'd0;
                    reg_wen    = 1'b0;
                end
                default:begin
                    rs1_addr_o = 5'd0;
                    rs2_addr_o = 5'd0;
                    op1_o      = 32'd0;
                    op2_o      = 32'd0;
                    rd_addr_o  = 5'd0;
                    reg_wen    = 1'b0;
                end
            endcase
        end

        default:begin
            rs1_addr_o = 5'd0;
            rs2_addr_o = 5'd0;
            op1_o      = 32'd0;
            op2_o      = 32'd0;
            rd_addr_o  = 5'd0;
            reg_wen    = 1'b0;
        end
    endcase
end





endmodule