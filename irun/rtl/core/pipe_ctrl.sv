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

// 流水线控制模块
// 发出暂停、冲刷流水线信号
module pipe_ctrl(

    input wire                    clk,
    input wire                    rst_n,

    //input from各个模块
    input wire                    stall_from_id_i,  //idu模块给的流水线暂停信号：因为在di里赋的常数0，所以可以删掉
    input wire                    stall_from_ex_i,  //ex模块给的流水线暂停信号：由读RAM需要打一拍才能拿到数据、mult计算打一拍、div计算打33拍 都需要前面这几个模块暂停来等
    input wire                    stall_from_jtag_i,  //jtag给的halt信号
    input wire                    stall_from_clint_i, //来自中断模块????
    //from exu
    input wire                    jump_assert_i,    //跳转信号
    input wire[31:0]              jump_addr_i,    //跳转地址

    //output 给流水线模块
    output wire[`STALL_WIDTH-1:0] stall_o,              // 暂停标志: 给ifu,ifu_idu,idu_exu

    output wire                   flush_o,              // 跳转/冲刷标志：给ifu,ifu_idu,idu_exu
    //to ifu only！
    output wire[31:0]             flush_addr_o          // 跳转地址

    );

    assign flush_addr_o = jump_addr_i;
    assign flush_o      = jump_assert_i;

    reg[`STALL_WIDTH-1:0] stall;  //4bit信号代表4种暂停，每种暂停对应暂停不同的模块

    always @ (*) begin
        stall[`STALL_EX] = 1'b0;    //不设置的默认是0 第3bit 给的是idu_ex，并没有给ex！
        stall[`STALL_ID] = 1'b0;    //第2bit   对应idu 
        stall[`STALL_IF] = 1'b0;    //第1bit  对应ifu和ifu_idu
        stall[`STALL_PC] = 1'b0;    //第0bit  好像没用到PC，PC和IFU代码重合了

        if (stall_from_clint_i) begin
            stall[`STALL_EX] = 1'b1;
            stall[`STALL_ID] = 1'b1;
            stall[`STALL_IF] = 1'b1;
            stall[`STALL_PC] = 1'b1;
        end

        if (stall_from_ex_i) begin   //ex模块的暂停信号暂停：应该暂停除了自己的全部吧？？？是的，只暂停到idu_ex，没有暂停ex本身
            stall[`STALL_EX] = 1'b1;   //给的是idu_ex，并没有给ex！
            stall[`STALL_ID] = 1'b1;
            stall[`STALL_IF] = 1'b1;
            stall[`STALL_PC] = 1'b1;
        end

        // if (stall_from_id_i) begin    //这段代码可以删了
        //     stall[`STALL_IF] = 1'b1;
        //     stall[`STALL_PC] = 1'b1;
        // end
    end

    assign stall_o = stall;

endmodule
