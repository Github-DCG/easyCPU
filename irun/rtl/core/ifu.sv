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

// 取指模块
module ifu #(
    parameter bit          BranchPredictor      = 1'b1  //???
    )(

    input wire                      clk,
    input wire                      rst_n,
    //from ctrl
    input wire                      flush_i,      // 冲刷标志
    input wire[31:0]                flush_addr_i, // 冲刷地址
    input wire[`STALL_WIDTH-1:0]    stall_i,      // 流水线暂停标志

    // to ifu_idu
    input wire                      id_ready_i,   // ID模块可以接收指令
    output wire                     inst_valid_o,  //握手信号
    output wire[31:0]               inst_o,    //指令
    output wire[31:0]               pc_o,      //指令地址

    // ROM指令总线信号
    //to/from ROM through obi bus for pc
    //address channel
    output wire                     instr_req_o,   //ifu is master(req), rom is slave(grant), data is instr 
    input  wire                     instr_gnt_i,
    output wire[31:0]               instr_addr_o,
    //response channel
    input  wire                     instr_rvalid_i,
    input  wire[31:0]               instr_rdata_i,   //instr
    input  wire                     instr_err_i

    );

// // 从(Nor)Flash启动(非易失)
// `ifdef FLASH_BOOT

//     localparam S_RESET    = 3'b001;
//     localparam S_FETCH    = 3'b010;
//     localparam S_VALID    = 3'b100;

//     reg[2:0] state_d, state_q;

//     wire inst_valid;
//     wire[31:0] fetch_addr_n;
//     reg[31:0] fetch_addr_q;

//     wire prdt_taken;
//     wire[31:0] prdt_addr;


//     always @ (*) begin
//         state_d = state_q;

//         case (state_q)
//             // 复位
//             S_RESET: begin
//                 // 复位撤销后转到取指状态
//                 if (rst_n) begin
//                     state_d = S_FETCH;
//                 end
//             end

//             // 取指
//             S_FETCH: begin
//                 // 取指有效
//                 if (instr_gnt_i & (~stall_i[`STALL_IF]) & (~flush_i)) begin
//                     state_d = S_VALID;
//                 end
//             end

//             // 指令有效
//             S_VALID: begin
//                 // 回到取指状态
//                 if (stall_i[`STALL_IF] || instr_rvalid_i || flush_i) begin
//                     state_d = S_FETCH;
//                 end
//             end

//             default: ;
//         endcase
//     end

//     // 指令有效
//     assign inst_valid   = (state_q == S_VALID) & instr_rvalid_i & id_ready_i;
//     assign inst_valid_o = inst_valid;
//     // 指令无效时有nop指令代替
//     assign inst_o       = inst_valid ? instr_rdata_i: `INST_NOP;
//     assign pc_o         = fetch_addr_q;

//     // 更新取指地址
//     assign fetch_addr_n = flush_i            ? flush_addr_i:
//                           prdt_taken         ? prdt_addr:
//                           inst_valid         ? fetch_addr_q + 4'h4:
//                           fetch_addr_q;

//     // 取指请求
//     assign instr_req_o  = (~stall_i[`STALL_IF]) & (state_q == S_FETCH) & (~flush_i);
//     // 取指地址(4字节对齐)
//     assign instr_addr_o = {fetch_addr_q[31:2], 2'b00};

//     always @ (posedge clk or negedge rst_n) begin
//         if (!rst_n) begin
//             state_q <= S_RESET;
//             fetch_addr_q <= `CPU_RESET_ADDR;
//         end else begin
//             state_q <= state_d;
//             fetch_addr_q <= fetch_addr_n;
//         end
//     end

//     // 分支预测
//     if (BranchPredictor) begin: g_branch_predictor
//         bpu u_bpu(
//             .clk(clk),
//             .rst_n(rst_n),
//             .inst_i(instr_rdata_i),
//             .inst_valid_i(inst_valid),
//             .pc_i(fetch_addr_q),
//             .prdt_taken_o(prdt_taken),
//             .prdt_addr_o(prdt_addr)
//         );
//     end else begin: g_no_branch_predictor
//         assign prdt_taken = 1'b0;
//         assign prdt_addr  = 32'h0;
//     end

// 从Rom启动(易失)
// `else
    //用状态机写的
    localparam S_RESET    = 3'b001;
    localparam S_FETCH    = 3'b010;
    localparam S_VALID    = 3'b100;

    reg[2:0] state_d, state_q; //q为当前状态，d为下一状态

    wire inst_valid;
    wire req_valid;
    wire[31:0] fetch_addr_n;
    reg[31:0] fetch_addr_q;

    wire prdt_taken;
    wire[31:0] prdt_addr;

    // 取指请求有效:ifu作为master发出req后收到rom的grant，且流水线没有暂停信号
    assign req_valid = instr_gnt_i & (~stall_i[`STALL_IF]);

    // 状态切换
    // 取指模块需要实现连续不断地取指，因此
    // 在S_FETCH和S_VALID这两个状态都要进行取指操作
    always @ (*) begin
        state_d = state_q;

        case (state_q)
            // 复位
            S_RESET: begin
                // 复位撤销后转到取指状态
                if (rst_n) begin
                    state_d = S_FETCH;
                end
            end
            // 取指
            S_FETCH: begin
                // 等待取指有效：收到grant且流水线不暂停
                if (req_valid) begin
                    state_d = S_VALID;
                end
            end
            // 指令有效
            S_VALID: begin
                // 等待取指无效:grant信号拉低了/流水线暂停
                if (~req_valid) begin
                    state_d = S_FETCH;
                end
            end

            default: ;
        endcase
    end

    // 指令有效：正在取指  不太理解指令有效和无效的判别？？？？？无效就是没有在取值吗？比如halt住的时候？
    assign inst_valid   = (state_q == S_VALID) & instr_rvalid_i & id_ready_i;  //收到的grant还未拉低（下一次数据req和grant）且收到的rom的valid拉高且收到的ifu_idu的ready拉高（这一次数据）
    assign inst_valid_o = inst_valid;  //传递ROM的valid信号给ifu
    // 指令无效时有nop指令代替？？？，传递取到ROM的值
    assign inst_o       = inst_valid ? instr_rdata_i: `INST_NOP;  //指令无效表示不连续取指了/没有grant

    assign pc_o         = fetch_addr_q;   

    // 根据流水线跳转的冲刷更新取指地址
    assign fetch_addr_n = flush_i            ? flush_addr_i:  //如果流水线冲刷，则变为流水线冲刷地址
                          prdt_taken         ? prdt_addr:     //如果分支预测，则变为分支预测地址
                          //stall_i[`STALL_IF] ? fetch_addr_q:
                          inst_valid         ? fetch_addr_q + 4'h4: //如果正在取指，则地址+4
                          fetch_addr_q;                             //否则地址不变

    // 取指请求
    assign instr_req_o  = (~stall_i[`STALL_IF]) & (state_q != S_RESET);    //若流水线不暂停且不在复位状态（所以req信号会一直拉高）
    // 取指地址(4字节对齐)
    assign instr_addr_o = {fetch_addr_n[31:2], 2'b00};  //每次取32bit

    always @ (posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state_q <= S_RESET;     //复位起始状态
            fetch_addr_q <= `CPU_RESET_ADDR;   //复位后从默认地址32'h00000000开始执行
        end else begin
            state_q <= state_d;   //将下一个状态更新给当前状态
            // 取指有效时保存当前取指地址
            if (req_valid | flush_i) begin   //流水线冲刷或者取值请求有效了
                fetch_addr_q <= fetch_addr_n;   //reg类型addr和wire类型addr互相更新（wire根据输入信号和取值状态以及reg更新）
            end
        end
    end

    // 分支预测
    if (BranchPredictor) begin: g_branch_predictor
        bpu u_bpu(
            .clk(clk),
            .rst_n(rst_n),
            //from obi
            .inst_i(instr_rdata_i),
            //wire
            .inst_valid_i(inst_valid),
            .pc_i(fetch_addr_q),
            //output 分支预测信号和地址
            .prdt_taken_o(prdt_taken),
            .prdt_addr_o(prdt_addr)
        );
    end else begin: g_no_branch_predictor
        assign prdt_taken = 1'b0;
        assign prdt_addr  = 32'h0;
    end

// `endif

endmodule
