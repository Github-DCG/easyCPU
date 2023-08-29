 /*                                                                      
 Copyright 2019 Blue Liang, liangkangnan@163.com
                                                                         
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

// 除法模块
// 试商法实现32位整数除法
// 每次除法运算至少需要33个时钟周期才能完成   33个clk太长了？？？？一般1-2个
module divider(

    input wire clk,
    input wire rst_n,
    //input
    input wire[31:0] dividend_i,        // dividend被除数
    input wire[31:0] divisor_i,         // divisor除数
    input wire start_i,                 // 开始信号，运算期间这个信号需要一直保持有效  ??????
    input wire[3:0] op_i,               // 具体是哪一条指令
    //output
    output reg[31:0] result_o,          // 除法结果
    output reg ready_o                  // 运算结束信号

    );

    //一段式状态机写法
    // 状态定义
    localparam STATE_IDLE  = 4'b0001;
    localparam STATE_START = 4'b0010;
    localparam STATE_CALC  = 4'b0100;
    localparam STATE_END   = 4'b1000;

    reg[31:0] dividend_r;
    reg[31:0] divisor_r;
    reg[3:0] op_r;
    reg[3:0] state;
    reg[31:0] count;
    reg[31:0] div_result;
    reg[31:0] div_remain;  //remain余数
    reg[31:0] minuend;    //minuend被减数
    reg invert_result;

    wire op_div = op_r[3];   //翻译出是哪一条指令
    wire op_divu = op_r[2];
    wire op_rem = op_r[1];
    wire op_remu = op_r[0];

    wire[31:0] dividend_invert = (-dividend_r);   //invert相反数
    wire[31:0] divisor_invert = (-divisor_r);

    wire minuend_ge_divisor = minuend >= divisor_r;   //如果移位后的被除数>除数，则需要做减法，这是需要做减法的信号
    wire[31:0] minuend_sub_res = minuend - divisor_r; //移位后的被除数-除数
    wire[31:0] div_result_tmp = minuend_ge_divisor? ({div_result[30:0], 1'b1}): ({div_result[30:0], 1'b0});   //如果移位后的被除数>除数，则本次循环商为1（且做减法），若不满足，则本次循环的商仍为0
    wire[31:0] minuend_tmp = minuend_ge_divisor? minuend_sub_res[30:0]: minuend[30:0];   //新的需要移位的被除数，高位默认补0了吗？？？

    // 状态机实现
    always @ (posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= STATE_IDLE;   //起始IDLE状态
            ready_o <= 1'b0;
            result_o <= 32'h0;
            div_result <= 32'h0;
            div_remain <= 32'h0;
            op_r <= 3'h0;
            dividend_r <= 32'h0;
            divisor_r <= 32'h0;
            minuend <= 32'h0;
            invert_result <= 1'b0;
            count <= 32'h0;
        end else begin
            case (state)
                STATE_IDLE: begin
                    if (start_i) begin   //start_i拉高则进入dic计算
                        op_r <= op_i;
                        dividend_r <= dividend_i;
                        divisor_r <= divisor_i;
                        state <= STATE_START;
                    end else begin
                        op_r <= 3'h0;
                        dividend_r <= 32'h0;   //被除数和除数等参与计算和中间计算的都要寄存
                        divisor_r <= 32'h0;
                        ready_o <= 1'b0;    //ready_o为0表示模块空闲（上次计算早已结束）
                        result_o <= 32'h0;
                    end
                end

                STATE_START: begin
                    if (start_i) begin
                        // 除数为0
                        if (divisor_r == 32'h0) begin
                            if (op_div | op_divu) begin
                                result_o <= 32'hffffffff;    //为啥是全f？？？？
                            end else begin
                                result_o <= dividend_r;    //余数则是被除数本身
                            end
                            ready_o <= 1'b1;
                            state <= STATE_IDLE;
                        // 除数不为0
                        end else begin
                            count <= 32'h40000000;  //32‘b0100_0000_0000_0000......应该是会对这个count进行移位的，从而完成位宽个循环
                            state <= STATE_CALC;
                            div_result <= 32'h0;
                            div_remain <= 32'h0;

                            // DIV和REM这两条指令是有符号数运算指令
                            if (op_div | op_rem) begin
                                // 被除数求补码    是求补码吗？？？不应该是本来数据就是补码，这是求补码的相反数？？？
                                if (dividend_r[31] == 1'b1) begin
                                    dividend_r <= dividend_invert;
                                    minuend <= dividend_invert[31];     //为什么要把最高位赋（应该是0吧？？）给移位后的被除数
                                end else begin
                                    minuend <= dividend_r[31];
                                end
                                // 除数求补码
                                if (divisor_r[31] == 1'b1) begin
                                    divisor_r <= divisor_invert;
                                end
                            end else begin
                                minuend <= dividend_r[31];   //无符号运算则除数和被除数不做处理
                            end

                            // 运算结束后是否要对结果取补码
                            if ((op_div && (dividend_r[31] ^ divisor_r[31] == 1'b1))  //商正负看被除数和除数
                                || (op_rem && (dividend_r[31] == 1'b1))) begin    //余数正负只看被除数
                                invert_result <= 1'b1;    //结果应该是负的
                            end else begin
                                invert_result <= 1'b0;   //结果应该是正的
                            end
                        end
                    end else begin     //什么情况下start_i会变低？？？？？？？？相当于计算过程中强行终止了？？？？强制退出计算
                        state <= STATE_IDLE;
                        result_o <= 32'h0;
                        ready_o <= 1'b0;
                    end
                end

                STATE_CALC: begin
                    if (start_i) begin
                        dividend_r <= {dividend_r[30:0], 1'b0};   //<<1：被除数左移一位，低位补0  为什么被除数本身也要移位啊？？？？
                        div_result <= div_result_tmp;     //商
                        count <= {1'b0, count[31:1]};  //count从32'b0100...开始，每次>>1:右移1位，移动够32次会变为0
                        if (|count) begin
                            minuend <= {minuend_tmp[30:0], dividend_r[30]};   //<<1左移一位，低位补dividend_r[30]??????????不应该补0吗？？？？
                        end else begin
                            state <= STATE_END;     //计数够32次后结束运算
                            if (minuend_ge_divisor) begin  //根据最后一次的比大小减法/移位结果输出余数
                                div_remain <= minuend_sub_res;
                            end else begin
                                div_remain <= minuend;
                            end
                        end
                    end else begin
                        state <= STATE_IDLE;
                        result_o <= 32'h0;
                        ready_o <= 1'b0;
                    end
                end

                STATE_END: begin
                    if (start_i) begin
                        ready_o <= 1'b1;   //表示这次计算还没完全结束
                        state <= STATE_IDLE;
                        if (op_div | op_divu) begin     //输出商还是余数
                            if (invert_result) begin      //看结果要不要取相反数
                                result_o <= (-div_result);
                            end else begin
                                result_o <= div_result;
                            end
                        end else begin
                            if (invert_result) begin
                                result_o <= (-div_remain);
                            end else begin
                                result_o <= div_remain;
                            end
                        end
                    end else begin
                        state <= STATE_IDLE;
                        result_o <= 32'h0;
                        ready_o <= 1'b0;      
                    end
                end

            endcase
        end
    end

endmodule
