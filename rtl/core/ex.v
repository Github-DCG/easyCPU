/***********************************************
no mul,div,INST_NOP_OP,INST_FENCE,INST_CSR
***********************************************/

`include "defines.v"

module ex #(
    parameter DATA_W=32,
    parameter REG_ADDR_W=5
)(
    input   wire    clk,
    input   wire    rst,
    //from id_ex
    input   wire[DATA_W-1:0]     inst_addr_i,
    input   wire[DATA_W-1:0]     inst_i,
    input   wire[DATA_W-1:0]     op1_i,  
    input   wire[DATA_W-1:0]     op2_i,
    input   wire[REG_ADDR_W-1:0] rd_addr_i, 
    input   wire                 reg_wen_i, 
    //input  wire[DATA_W-1:0]    base_addr_i,
    //input  wire[DATA_W-1:0]    addr_offset_i,  
    //to reg
    output  reg[REG_ADDR_W-1:0] rd_addr_o,
    output  reg[DATA_W-1:0]     rd_data_o,
    output  reg                 rd_wen_o,
    //to ctrl(jump,clean pipeline)
    output  reg[DATA_W-1:0]     jump_addr_o,
    output  reg                 jump_en_o,
    output  reg                 hold_flag_o,
    //read from RAM(mem)
    input   wire[DATA_W-1:0]    mem_rd_data_i,
    //send from id_ex
    input   wire[DATA_W-1:0]    mem_rd_addr_i,
    //write to RAM(mem)
    output  reg[3:0]            mem_wr_sel_o,   //wen which byte select
    output  reg[DATA_W-1:0]     mem_wr_addr_o,
    output  reg[DATA_W-1:0]     mem_wr_data_o
);

//common
wire[6:0]   opcode;  //6-0
wire[4:0]   rd;      //11-7
wire[2:0]   funct3;   //14-12
wire[4:0]   rs1;     //19-15
//I instrustion
wire[11:0]  imm;     //31-20
//R instruction
wire[4:0]   rs2;     //24-20
wire[11:0]  funct7;   //31-25
//B instruction
wire[31:0]  imm_B;
//L
wire[1:0]   mem_load_index_L;
//S
wire[DATA_W-1:0]  imm_S;
wire[1:0]   mem_store_index_S;



assign opcode   =inst_i[6:0]    ;
assign rd       =inst_i[11:7]   ;
assign funct3   =inst_i[14:12]  ;
assign rs1      =inst_i[19:15]  ;
//I
assign imm      =inst_i[31:20]  ;
//R
assign rs2      =inst_i[24:20]  ;
assign funct7    =inst_i[31:25]  ;    //R and I
//B
//The low part bu 1'b0, the high part bu sign bit, imm is 32 bit because address is 32bit
assign imm_B    ={{19{inst_i[31]}},inst_i[31],inst_i[7],inst_i[30:25],inst_i[11:8],1'b0}; 
//L
assign mem_load_index_L=mem_rd_addr_i[1:0];
//S
assign imm_S    ={{21{inst_i[31]}},inst_i[30:25],inst_i[11:7]};
assign mem_store_index_S=mem_wr_addr_o[1:0];


//BNE, BEQ
wire op1_i_equal_op2_i;
assign op1_i_equal_op2_i=(op1_i==op2_i)?1'b1:1'b0;  //== !=
//less than signed:INST_SLTI(I), INST_SLT(R), INST_BLT,INST_BGE(B)
wire op1_i_less_op2_i_signed;                       //< >=
assign op1_i_less_op2_i_signed=($signed(op1_i)<$signed(op2_i))?1'b1:1'b0;
//less than unsigned:INST_SLTIU(I), INST_SLTU(R), INST_BLTU,INST_BGEU(B)
wire op1_i_less_op2_i_unsigned;                     //< >=
assign op1_i_less_op2_i_unsigned=(op1_i<op2_i)?1'b1:1'b0;

//INST_MUL else
wire[31:0] op1_i_oppo;
wire[31:0] op2_i_oppo;
assign op1_i_oppo = ~op1_i + 1;
assign op2_i_oppo = ~op2_i + 1;

wire[2*DATA_W-1:0] mul_result;    //Xlen*Xlen=2Xlen
wire[2*DATA_W-1:0] mul_result_oppo;
assign mul_result = mul_op1 * mul_op2;
assign mul_result_oppo = ~mul_result + 1;

// /******************ALU*****************/
// wire[DATA_W-1:0]    op1_i_add_op2_i;
// wire[DATA_W-1:0]    op1_i_and_op2_i;
// wire[DATA_W-1:0]    op1_i_xor_op2_i;
// wire[DATA_W-1:0]    op1_i_or_op2_i;
// wire[DATA_W-1:0]    op1_i_shift_left_op2_i;
// wire[DATA_W-1:0]    op1_i_shift_right_op2_i;
// wire[DATA_W-1:0]    base_addr_add_addr_offset;

// // wire[DATA_W-1:0]    base_addr_i;
// // wire[DATA_W-1:0]    addr_offset_i;

// assign  op1_i_add_op2_i             =op1_i + op2_i;
// assign  op1_i_and_op2_i             =op1_i & op2_i;
// assign  op1_i_xor_op2_i             =op1_i ^ op2_i;
// assign  op1_i_or_op2_i              =op1_i | op2_i;
// assign  op1_i_shift_left_op2_i      =op1_i << op2_i[4:0];
// assign  op1_i_shift_right_op2_i     =op1_i >> op2_i[4:0];
// assign  base_addr_add_addr_offset   =base_addr_i + addr_offset_i;


// mult
always @ (*) begin
    if ((opcode == `INST_TYPE_R_M) && (funct7 == 7'b0000001)) begin
        case (funct3)
            `INST_MUL, `INST_MULHU: begin
                mul_op1 = op1_i;
                mul_op2 = op2_i;
            end
            `INST_MULHSU: begin
                mul_op1 = (op1_i[31] == 1'b1)? (op1_i_oppo): op1_i;
                mul_op2 = op2_i;
            end
            `INST_MULH: begin
                mul_op1 = (op1_i[31] == 1'b1)? (op1_i_oppo): op1_i;
                mul_op2 = (op2_i[31] == 1'b1)? (op2_i_oppo): op2_i;
            end
            default: begin
                mul_op1 = op1_i;
                mul_op2 = op2_i;
            end
        endcase
    end else begin
        mul_op1 = op1_i;
        mul_op2 = op2_i;
    end
end



always @(*) begin
    jump_addr_o =32'd0;
    jump_en_o   ='d0;
    hold_flag_o ='d0;

    mem_wr_sel_o =4'b0;
    mem_wr_addr_o=32'b0;
    mem_wr_data_o=32'b0;

    case(opcode)
        `INST_TYPE_I:begin
            case(funct3)
                `INST_ADDI:begin            //ADDI: add reg and imm
                    rd_addr_o=rd_addr_i;
                    rd_data_o=op1_i+op2_i;
                    rd_wen_o=1'd1;
                end
                `INST_SLTI:begin
                    rd_addr_o=rd_addr_i;
                    rd_data_o={31'd0,op1_i_less_op2_i_signed};
                    rd_wen_o=1'd1;
                end
                `INST_SLTIU:begin
                    rd_addr_o=rd_addr_i;
                    rd_data_o={31'd0,op1_i_less_op2_i_unsigned};
                    rd_wen_o=1'd1;
                end
                `INST_XORI:begin
                    rd_addr_o=rd_addr_i;
                    rd_data_o=op1_i^op2_i;
                    rd_wen_o=1'd1;
                end
                `INST_ORI:begin
                    rd_addr_o=rd_addr_i;
                    rd_data_o=op1_i|op2_i;
                    rd_wen_o=1'd1;
                end
                `INST_ANDI:begin
                    rd_addr_o=rd_addr_i;
                    rd_data_o=op1_i&op2_i;
                    rd_wen_o=1'd1;
                end
                `INST_SLLI:begin
                    rd_addr_o=rd_addr_i;
                    rd_data_o=op1_i<<op2_i[4:0];  //5bit11111-32
                    rd_wen_o=1'd1;
                end
                `INST_SRI:begin
                    if(funct7[5]==1'b1) begin     //SRAI
                        rd_addr_o=rd_addr_i;
                        //rd_data_o=((32'hffff_ffff>>op2_i[4:0])&(op1_i>>op2_i[4:0]))|((~(32'hffff_ffff>>op2_i[4:0]))&{32{op1_i[31]}});
                        rd_data_o=$signed(op1_i)>>>op2_i[4:0]; 
                        rd_wen_o=1'd1;
                    end else begin               //SRLI
                        rd_addr_o=rd_addr_i;
                        rd_data_o=op1_i>>op2_i[4:0];
                        rd_wen_o=1'd1;
                    end
                end
                default:begin
                    rd_addr_o=5'd0;
                    rd_data_o=32'd0;
                    rd_wen_o=1'd0;
                end
            endcase
        end
        `INST_TYPE_R_M:begin
            if(funct7==7'b0000000 || funct7==7'b0100000)begin
                case(funct3)
                    `INST_ADD_SUB:begin             //R-ADD/SUB: operate reg and reg
                        if(funct7[5]==1'b0)begin //add
                            rd_addr_o=rd_addr_i;
                            rd_data_o=op1_i+op2_i;
                            rd_wen_o=1'd1;
                        end else begin              //sub
                            rd_addr_o=rd_addr_i;
                            rd_data_o=op1_i-op2_i;  //rs1-rs2(R)!
                            rd_wen_o=1'd1;
                        end
                    end
                    `INST_SLL:begin             
                        rd_addr_o=rd_addr_i;
                        rd_data_o=op1_i<<op2_i[4:0];  //5bit11111-32
                        rd_wen_o=1'd1;
                    end
                    `INST_SLT:begin            
                        rd_addr_o=rd_addr_i;
                        rd_data_o={31'd0,op1_i_less_op2_i_signed};
                        rd_wen_o=1'd1;
                    end
                    `INST_SLTU:begin             
                        rd_addr_o=rd_addr_i;
                        rd_data_o={31'd0,op1_i_less_op2_i_unsigned};
                        rd_wen_o=1'd1;
                    end
                    `INST_XOR:begin           
                        rd_addr_o=rd_addr_i;
                        rd_data_o=op1_i^op2_i;
                        rd_wen_o=1'd1;
                    end
                    `INST_SR:begin        
                        if(funct7[5]==1'b1) begin     //SRA
                            rd_addr_o=rd_addr_i;
                            //rd_data_o=((32'hffff_ffff>>op2_i[4:0])&(op1_i>>op2_i[4:0]))|((~(32'hffff_ffff>>op2_i[4:0]))&{32{op1_i[31]}});
                            rd_data_o=$signed(op1_i)>>>op2_i[4:0]; 
                            rd_wen_o=1'd1;
                        end else begin               //SRL
                            rd_addr_o=rd_addr_i;
                            rd_data_o=op1_i>>op2_i[4:0];
                            rd_wen_o=1'd1;
                        end
                    end
                    `INST_OR:begin           
                        rd_addr_o=rd_addr_i;
                        rd_data_o=op1_i|op2_i;
                        rd_wen_o=1'd1;
                    end        
                    `INST_AND:begin           
                        rd_addr_o=rd_addr_i;
                        rd_data_o=op1_i&op2_i;
                        rd_wen_o=1'd1;
                    end        
                    default:begin
                        rd_addr_o=5'd0;
                        rd_data_o=32'd0;
                        rd_wen_o=1'd0;
                    end
                endcase
            end else if(funct7==7'b0000001) begin
                case(funct3)
                    `INST_MUL: begin
                        rd_addr_o=rd_addr_i;
                        rd_data_o=mul_result[31:0];     //low 32bits
                        rd_wen_o=1'd1;
                    end
                    `INST_MULHU: begin
                        rd_addr_o=rd_addr_i;
                        rd_data_o=mul_result[63:32];   //high 32bits
                        rd_wen_o=1'd1;
                    end
                    `INST_MULH: begin
                        rd_addr_o=rd_addr_i;
                        case ({op1_i[31], op2_i[31]})
                            2'b00: begin
                                rd_data_o = mul_result[63:32];
                            end
                            2'b11: begin
                                rd_data_o = mul_result[63:32];
                            end
                            2'b10: begin
                                rd_data_o = mul_result_oppo[63:32];
                            end
                            default: begin
                                rd_data_o = mul_result_oppo[63:32];
                            end
                        endcase
                        rd_wen_o=1'd1;
                    end
                    `INST_MULHSU: begin
                        rd_addr_o=rd_addr_i;
                        if (op1_i[31] == 1'b1) begin
                            rd_data_o = mul_result_oppo[63:32];
                        end else begin
                            rd_data_o = mul_result[63:32];
                        end
                        rd_data_o=op1_i^op2_i;
                        rd_wen_o=1'd1;
                    end
                    default: begin
                        rd_addr_o=5'd0;
                        rd_data_o=32'd0;
                        rd_wen_o=1'd0;
                    end
                endcase                
            end
        end
        `INST_TYPE_B:begin
            rd_addr_o=5'd0;
            rd_data_o=32'd0;
            rd_wen_o=1'd0;
            case(funct3)
                `INST_BEQ:begin   //==
                    jump_addr_o =inst_addr_i+imm_B;
                    jump_en_o   =op1_i_equal_op2_i;   //1 valid
                    hold_flag_o =1'b0;      //wait for ctrl change value
                end
                `INST_BNE:begin   //!=
                    jump_addr_o =inst_addr_i+imm_B;
                    jump_en_o   =!op1_i_equal_op2_i;   //0 valid
                    hold_flag_o =1'b0;      //wait for ctrl change value
                end
                `INST_BLT:begin   //<
                    jump_addr_o =inst_addr_i+imm_B;
                    jump_en_o   =op1_i_less_op2_i_signed;   //1 valid
                    hold_flag_o =1'b0;      
                end
                `INST_BGE:begin   //>=
                    jump_addr_o =inst_addr_i+imm_B;
                    jump_en_o   =!op1_i_less_op2_i_signed;   //0 valid
                    hold_flag_o =1'b0;      
                end
                `INST_BLTU:begin   //<
                    jump_addr_o =inst_addr_i+imm_B;
                    jump_en_o   =op1_i_less_op2_i_unsigned;   //1 valid
                    hold_flag_o =1'b0;      
                end
                `INST_BGEU:begin   //>=
                    jump_addr_o =inst_addr_i+imm_B;
                    jump_en_o   =!op1_i_less_op2_i_unsigned;   //0 valid
                    hold_flag_o =1'b0;      
                end
                default:begin
                end
            endcase
        end
        `INST_JAL:begin
            //rd=PC+4, PC is inst_addr
            rd_addr_o=rd_addr_i;
            rd_data_o=inst_addr_i+32'd4;    
            rd_wen_o=1'd1;
            //PC=PC+imm
            jump_addr_o =inst_addr_i+op1_i;            
            jump_en_o   ='d1;
            hold_flag_o ='d0;
        end
        `INST_JALR:begin
            //rd=PC+4, PC is inst_addr
            rd_addr_o=rd_addr_i;
            rd_data_o=inst_addr_i+32'd4;    
            rd_wen_o=1'd1;
            //PC=rs1+imm
            jump_addr_o =op1_i+op2_i;            
            jump_en_o   ='d1;
            hold_flag_o ='d0;
        end        
        `INST_LUI:begin
            rd_addr_o=rd_addr_i;
            //rd=imm<<12
            rd_data_o=op1_i;    
            rd_wen_o=1'd1;
        end
        `INST_AUIPC:begin
            rd_addr_o=rd_addr_i;
            //rd=PC+imm<<12
            rd_data_o=inst_addr_i+op1_i;    
            rd_wen_o=1'd1;
        end
        `INST_TYPE_L:begin
            case(funct3)
                `INST_LB:begin            
                    rd_addr_o=rd_addr_i;
                    //rd_data_o={{24{mem_rd_data_i[7]}},mem_rd_data_i[7:0]};
                    rd_wen_o=1'd1;
                    case(mem_load_index_L)
                        2'b00:begin
                            rd_data_o = {{24{mem_rd_data_i[7]}},mem_rd_data_i[7:0]};	
                        end
                        2'b01:begin
                            rd_data_o = {{24{mem_rd_data_i[15]}},mem_rd_data_i[15:8]};
                        end
                        2'b10:begin
                            rd_data_o = {{24{mem_rd_data_i[23]}},mem_rd_data_i[23:16]};
                        end
                        2'b11:begin
                            rd_data_o = {{24{mem_rd_data_i[31]}},mem_rd_data_i[31:24]};
                        end
                        default:begin
                            rd_data_o = 32'b0;
                        end
					endcase
                end
                `INST_LH:begin
                    rd_addr_o=rd_addr_i;
                    //rd_data_o={{16{mem_rd_data_i[15]}},mem_rd_data_i[15:0]};
                    rd_wen_o=1'd1;
                    case(mem_load_index_L[1])
                        1'b0:begin
                            rd_data_o = {{16{mem_rd_data_i[15]}},mem_rd_data_i[15:0]};	
                        end
                        1'b1:begin
                            rd_data_o = {{16{mem_rd_data_i[31]}},mem_rd_data_i[31:16]};
                        end
                        default:begin
                            rd_data_o = 32'b0;
                        end
                    endcase
                end
                `INST_LW:begin
                    rd_addr_o=rd_addr_i;
                    rd_data_o=mem_rd_data_i;
                    rd_wen_o=1'd1;
                end
                `INST_LBU:begin
                    rd_addr_o=rd_addr_i;
                    //rd_data_o={24'b0,mem_rd_data_i[7:0]};
                    rd_wen_o=1'd1;
                    case(mem_load_index_L)
                        2'b00:begin
                            rd_data_o = {24'b0,mem_rd_data_i[7:0]};	
                        end
                        2'b01:begin
                            rd_data_o = {24'b0,mem_rd_data_i[15:8]};
                        end
                        2'b10:begin
                            rd_data_o = {24'b0,mem_rd_data_i[23:16]};
                        end
                        2'b11:begin
                            rd_data_o = {24'b0,mem_rd_data_i[31:24]};
                        end
                        default:begin
                            rd_data_o = 32'b0;
                        end
                    endcase
                end
                `INST_LHU:begin
                    rd_addr_o=rd_addr_i;
                    //rd_data_o={16'b0,mem_rd_data_i[15:0]};
                    rd_wen_o=1'd1;
                    case(mem_load_index_L[1]) //二字节对齐 所以是第 1 位,第零位默认为0的，其实这里要做处理，
                        1'b0:begin		//如果发现最低为不为零要进行硬件报异常(说明你程序员的代码没有二字节对齐，16位对齐)
                            rd_data_o = {16'b0,mem_rd_data_i[15:0]};	
                        end
                        1'b1:begin
                            rd_data_o = {16'b0,mem_rd_data_i[31:16]};
                        end
                        default:begin
                            rd_data_o = 32'b0;
                        end
                    endcase
                end
                default:begin
                    rd_addr_o=5'd0;
                    rd_data_o=32'd0;
                    rd_wen_o=1'd0;
                end
            endcase
        end
        `INST_TYPE_S:begin
            case(funct3)
                `INST_SB:begin           
                    rd_addr_o=5'b0;
                    rd_data_o=32'd0;
                    rd_wen_o=1'd0;
                    //save mem
                    //mem_wr_sel_o =4'b0001;
                    mem_wr_addr_o=op1_i+imm_S;
                    //mem_wr_data_o=op2_i;
                    case(mem_store_index_S)
                        2'b00:begin
                            mem_wr_data_o = {24'b0,op2_i[7:0]};
                            mem_wr_sel_o  = 4'b0001;	
                        end
                        2'b01:begin
                            mem_wr_data_o = {16'b0,op2_i[7:0],8'b0};
                            mem_wr_sel_o  = 4'b0010;	
                        end
                        2'b10:begin
                            mem_wr_data_o = {8'b0,op2_i[7:0],16'b0};
                            mem_wr_sel_o  = 4'b0100;	
                        end
                        2'b11:begin
                            mem_wr_data_o = {op2_i[7:0],24'b0};
                            mem_wr_sel_o  = 4'b1000;	
                        end
                        default:begin
                            mem_wr_data_o = 32'b0;
                            mem_wr_sel_o  = 4'b0000;	
                        end
                    endcase
                end
                `INST_SH:begin
                    rd_addr_o=5'b0;
                    rd_data_o=32'd0;
                    rd_wen_o=1'd0;

                    //mem_wr_sel_o =4'b0011;
                    mem_wr_addr_o=op1_i+imm_S;
                    //mem_wr_data_o=op2_i;
                    case(mem_store_index_S[1])
                        1'b0:begin
                            mem_wr_data_o = {16'b0,op2_i[15:0]};
                            mem_wr_sel_o  = 4'b0011;	
                        end
                        1'b1:begin
                            mem_wr_data_o = {op2_i[15:0],16'b0};
                            mem_wr_sel_o  = 4'b1100;	
                        end
                        default:begin
                            mem_wr_data_o = 32'b0;
                            mem_wr_sel_o  = 4'b0000;	
                        end
                    endcase
                end
                `INST_SW:begin
                    rd_addr_o=5'b0;
                    rd_data_o=32'd0;
                    rd_wen_o=1'd0;

                    mem_wr_sel_o =4'b1111;
                    mem_wr_addr_o=op1_i+imm_S;
                    mem_wr_data_o=op2_i;
                end
                default:begin
                    rd_addr_o=5'd0;
                    rd_data_o=32'd0;
                    rd_wen_o=1'd0;
                end
            endcase
        end

        default:begin
            rd_addr_o=5'd0;
            rd_data_o=32'd0;
            rd_wen_o=1'd0;
        end
    endcase
end

endmodule