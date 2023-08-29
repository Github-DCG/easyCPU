 /*                                                                      
 Copyright 2020 Blue Liang, liangkangnan@163.com
                                                                         
 Licensed under the Apache License, Version 2.0 (the "License");         
 you may not use this file except in compliance with the License.        
 You may obtain a copy of the License at                                 
                                                                         
     http://www.apache.org/licenses/LICENSE-2.0                          
                                                                         
 Unless required by applicable law or agreed to in writing, software    
 distributed under the License is distributed on an "AS IS" BASIS,       
 WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 See the License for the specific language governing permissions and     
 limitations under the License.                                          
 */

`include "defines.sv"


module exu_mem(

    input wire clk,
    input wire rst_n,

    //from exu_alu_datapath
    input req_mem_i,
    input wire[31:0] mem_addr_i,
    //from exu_dispatch
    input wire[31:0] mem_rs2_data_i,
    input wire[31:0] mem_rdata_i,
    //l
    input wire mem_op_lb_i,
    input wire mem_op_lh_i,
    input wire mem_op_lw_i,
    input wire mem_op_lbu_i,
    input wire mem_op_lhu_i,
    //s
    input wire mem_op_sb_i,
    input wire mem_op_sh_i,
    input wire mem_op_sw_i,

    //from RAM
    input wire mem_gnt_i,       
    input wire mem_rvalid_i,

    //output to RAM and 中间变量
    output wire[3:0] mem_be_o,
    output wire mem_req_o,
    output wire[31:0] mem_addr_o,
    output wire mem_mem_we_o,

    output wire[31:0] mem_wdata_o,  //这个数据同时代表meme的写数据andreg的写数据

    output wire mem_access_misaligned_o,

    //output to 寄存器reg
    output wire mem_reg_we_o,

    //暂停流水线信号
    output wire mem_stall_o

    );


    wire[1:0] mem_addr_index = mem_addr_i[1:0];  ///因为系统地址是4对齐的，所以地址末尾数的0-3代表了取的是32bit的哪8位，这里是要区别的，对应load指令的不同功能
    wire mem_addr_index00 = (mem_addr_index == 2'b00);
    wire mem_addr_index01 = (mem_addr_index == 2'b01);
    wire mem_addr_index10 = (mem_addr_index == 2'b10);
    wire mem_addr_index11 = (mem_addr_index == 2'b11);

    assign mem_be_o[0] = mem_addr_index00 | mem_op_sw_i;
    assign mem_be_o[1] = mem_addr_index01 | (mem_op_sh_i & mem_addr_index00) | mem_op_sw_i;
    assign mem_be_o[2] = mem_addr_index10 | mem_op_sw_i;
    assign mem_be_o[3] = mem_addr_index11 | (mem_op_sh_i & mem_addr_index10) | mem_op_sw_i;

    //sb:  M[rs1+imm][0:7]=rs2[0:7]
    reg[31:0] sb_res;
    always @ (*) begin
        sb_res = 32'h0;
        case (1'b1)     //因为存RAM只能一下存32bit，地址最低位0-3指明了存到32bit的哪8位，其它位置补0
            mem_addr_index00: sb_res = {24'h0, mem_rs2_data_i[7:0]};     //res的意思是result 
            mem_addr_index01: sb_res = {16'h0, mem_rs2_data_i[7:0], 8'h0};
            mem_addr_index10: sb_res = {8'h0, mem_rs2_data_i[7:0], 16'h0};
            mem_addr_index11: sb_res = {mem_rs2_data_i[7:0], 24'h0};
        endcase
    end

    //sh:  M[rs1+imm][0:15]=rs2[0:15]
    reg[31:0] sh_res;
    always @ (*) begin
        sh_res = 32'h0;
        case (1'b1)
            mem_addr_index00: sh_res = {16'h0, mem_rs2_data_i[15:0]};
            mem_addr_index10: sh_res = {mem_rs2_data_i[15:0], 16'h0};
        endcase
    end

    //sw:  M[rs1+imm][0:31]=rs2[0:31]
    wire[31:0] sw_res = mem_rs2_data_i;

    //lb:  rd=M[rs1+imm][0:7]
    reg[31:0] lb_res;
    always @ (*) begin
        lb_res = 32'h0;
        case (1'b1)   
            mem_addr_index00: lb_res = {{24{mem_op_lb_i & mem_rdata_i[7]}}, mem_rdata_i[7:0]};    //高位补符号位
            mem_addr_index01: lb_res = {{24{mem_op_lb_i & mem_rdata_i[15]}}, mem_rdata_i[15:8]};
            mem_addr_index10: lb_res = {{24{mem_op_lb_i & mem_rdata_i[23]}}, mem_rdata_i[23:16]};
            mem_addr_index11: lb_res = {{24{mem_op_lb_i & mem_rdata_i[31]}}, mem_rdata_i[31:24]};
        endcase
    end

    //lh:  rd=M[rs1+imm][0:15]
    reg[31:0] lh_res;
    always @ (*) begin
        lh_res = 32'h0;
        case (1'b1)
            mem_addr_index00: lh_res = {{24{mem_op_lh_i & mem_rdata_i[15]}}, mem_rdata_i[15:0]};   //高位补符号位
            mem_addr_index10: lh_res = {{24{mem_op_lh_i & mem_rdata_i[31]}}, mem_rdata_i[31:16]};
        endcase
    end

    //lw:  rd=M[rs1+imm][0:31]
    wire[31:0] lw_res = mem_rdata_i;

    reg[31:0] mem_wdata;
    always @ (*) begin
        mem_wdata = 32'h0;
        case (1'b1)
            mem_op_sb_i:  mem_wdata = sb_res;
            mem_op_sh_i:  mem_wdata = sh_res;
            mem_op_sw_i:  mem_wdata = sw_res;
            mem_op_lb_i:  mem_wdata = lb_res;
            mem_op_lbu_i: mem_wdata = lb_res;    //????????
            mem_op_lh_i:  mem_wdata = lh_res;
            mem_op_lhu_i: mem_wdata = lh_res;    //????????
            mem_op_lw_i:  mem_wdata = lw_res;
        endcase
    end

    assign mem_wdata_o = mem_wdata;     //因为每次只会有一个操作，要么s要么l，所以这个数据同时代表meme的写数据andreg的写数据，而写数据有没有效是由mem的和reg的we决定的

    wire op_load = mem_op_lb_i | mem_op_lh_i | mem_op_lw_i | mem_op_lbu_i | mem_op_lhu_i;
    wire op_store = mem_op_sb_i | mem_op_sh_i | mem_op_sw_i;

    localparam S_IDLE       = 3'b001;
    localparam S_WAIT_READ  = 3'b010;
    localparam S_WAIT_WRITE = 3'b100;

    reg[2:0] state_d, state_q;     //q表示当前状态，d表示下一状态
    reg mem_stall_d;
    reg mem_reg_we_d;
    reg mem_mem_we_d;

    always @ (*) begin
        state_d = state_q;

        mem_stall_d = 1'b0;
        mem_reg_we_d = 1'b0;
        mem_mem_we_d = 1'b0;

        case (state_q)
            S_IDLE: begin
                if (mem_req_o) begin   //如果在发出req信号
                    mem_stall_d = 1'b1;   //暂停流水线（中间变量）
                    if (mem_gnt_i) begin  //如果收到了RAM返回的grant
                        if (op_load) begin     //如果是要读的l指令
                            state_d = S_WAIT_READ;
                        end else if (op_store) begin   //如果是要写的s指令
                            state_d = S_WAIT_WRITE;
                            mem_mem_we_d = 1'b1;     //RAM写使能拉高
                        end
                    end
                end
            end

            S_WAIT_READ: begin
                if (mem_rvalid_i) begin    //如果收到RAM发来的读到的数据和valid
                    mem_stall_d = 1'b0;    //取消流水线暂停
                    state_d = S_IDLE;
                    mem_reg_we_d = 1'b1;   //拉高写寄存器使能
                end else begin
                    mem_stall_d = 1'b1;    //否则继续暂停流水线
                end
            end

            S_WAIT_WRITE: begin
                if (mem_rvalid_i) begin   //???????表示已经写了，这是mem给的response信号
                    mem_stall_d = 1'b0;     //取消暂停流水线
                    state_d = S_IDLE;
                end else begin
                    mem_stall_d = 1'b1;   ////否则继续暂停流水线
                end
            end

            default:;
        endcase
    end

    //输出给RAM的请求信号和同时的地址信号
    assign mem_req_o = req_mem_i && (state_q == S_IDLE);
    assign mem_addr_o = mem_addr_i;
    // 写内存使能（和上面两个信号是同时发的）因为写不用打拍
    assign mem_mem_we_o = mem_mem_we_d;

    // 暂停流水线！！！！！
    assign mem_stall_o = mem_stall_d;

    // 写寄存器使能（l指令）
    assign mem_reg_we_o = mem_reg_we_d;


    assign mem_access_misaligned_o = (mem_op_sw_i | mem_op_lw_i)? (mem_addr_i[0] | mem_addr_i[1]):  //这个信号好像没啥用，可以删了？？？？？
                                     (mem_op_sh_i | mem_op_lh_i | mem_op_lhu_i)? mem_addr_i[0]:
                                     0;

    //理解状态机的写法！！！！！！！信号分析和新状态在组合逻辑里，状态更新到当前状态在时序逻辑里
    always @ (posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state_q <= S_IDLE;    //初始状态IDLE等待req信号发出
        end else begin
            state_q <= state_d;   //将新状态更新给当前状态
        end
    end

endmodule
