`include "defines.v"

module div #(
    parameter DATA_W=32,
    parameter REG_ADDR_W=5
)(
    input wire clk,
    input wire rst,

    // from ex
    input wire[DATA_W-1:0] dividend_i,      // 被除数
    input wire[DATA_W-1:0] divisor_i,       // 除数
    input wire start_i,                  // 开始信号，运算期间这个信号需要一直保持有效 like ready-valid
    input wire[2:0] op_i,                // 具体是哪一条指令
    input wire[REG_ADDR_W-1:0] reg_waddr_i, // 运算结束后需要写的寄存器

    // to ex
    output reg[DATA_W-1:0] result_o,        // 除法结果，高32位是余数，低32位是商
    output reg ready_o,                  // 运算结束信号 like ready-valid
    output reg busy_o,                  // 正在运算信号
    output reg[REG_ADDR_W-1] reg_waddr_o  // 运算结束后需要写的寄存器

);

localparam STATE_IDLE  = 4'b0001;
localparam STATE_START = 4'b0010;
localparam STATE_CALC  = 4'b0100;
localparam STATE_END   = 4'b1000;


reg[3:0] state;
reg[DATA_W-1:0] dividend_r;
reg[DATA_W-1:0] divisor_r;
reg[2:0] op_r;

wire[31:0] dividend_invert = (-dividend_r); //!!!buma 3--->-3
wire[31:0] divisor_invert = (-divisor_r);

reg[`RegBus] minuend;
reg invert_result;


// 状态机实现
always @ (posedge clk) begin
    if (!rst) begin
        state <= STATE_IDLE;

        dividend_r  <=  32'd0;
        divisor_r   <=  32'd0;
        op_r        <=  3'd0;

        reg_waddr_o <=  5'd0;
        busy_o      <=  1'b1;
        ready_o <= 1'd0;
        result_o <= 32'd0;

    end else begin
        case (state)
            STATE_IDLE: begin
                if (start_i) begin
                    state       <= STATE_START;

                    dividend_r  <=  dividend_i;
                    divisor_r   <=  divisor_i;
                    op_r        <=  op_i;

                    reg_waddr_o <=  reg_waddr_i;
                    busy_o      <=  1'b1;
                end else begin
                    dividend_r  <=  32'd0;
                    divisor_r   <=  32'd0;
                    op_r        <=  3'd0;

                    reg_waddr_o <=  5'd0;
                    busy_o      <=  1'b1;
                    ready_o <= 1'd0;
                    result_o <= 32'd0;
                end
            end

            STATE_START: begin
                if (start_i) begin
                    // 除数为0,output all 1
                    if (divisor_r == 32'd0) begin
                        if (op_r == `INST_DIV || op_r == `INST_DIVU) begin
                            result_o <= 32'hffffffff;
                        end else begin
                            result_o <= dividend_r;
                        end

                        state <= STATE_IDLE;

                        ready_o <= 1'b1;
                        busy_o <= 1'b0;
                    end
                    // 除数不为0
                    else begin
                        state <= STATE_CALC;
                        busy_o <= `True;
                        
                        //如果是有符号数运算指令
                        if (op_r == `INST_DIV || op_r == `INST_REM) begin
                            // 被除数求补码
                            if (dividend_r[31] == 1'b1) begin
                                dividend_r <= dividend_invert;
                                minuend <= dividend_invert[31];
                            end else begin
                                minuend <= dividend_r[31];
                            end
                            // 除数求补码
                            if (divisor_r[31] == 1'b1) begin
                                divisor_r <= divisor_invert;
                            end
                        end else begin
                            minuend <= dividend_r[31];
                        end

                        // 运算结束后是否要对结果取补码?
                        if ((op_r == `INST_DIV && (dividend_r[31] ^ divisor_r[31] == 1'b1)) || (op_r == `INST_REM && (dividend_r[31] == 1'b1))) begin
                            invert_result <= 1'b1;
                        end else begin
                            invert_result <= 1'b0;
                        end
                    end else begin
                        state <= STATE_IDLE;

                        result_o <= `ZeroWord;
                        ready_o <= `DivResultNotReady;
                        busy_o <= `False;
                    end
                end
            end

            STATE_CALC: begin
                if (start_i) begin
            end

            STATE_END: begin
               
            end
        endcase
    end
end


endmodule