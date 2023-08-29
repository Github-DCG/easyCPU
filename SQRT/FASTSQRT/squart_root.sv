module squart_root #(
    parameter BIT_WIDTH = 8,
    parameter LOG_WIDTH = $log2(BIT_WIDTH)
)(
    input                       clk         ,
    input                       rst_n       ,
    input                       valid_i     ,
    output                      ready_o     ,
    output                      valid_o     ,
    input                       ready_i     ,
    input  [BIT_WIDTH-1 : 0]    data_i      ,
    output [BIT_WIDTH-1 : 0]    data_o
);

logic [LOG_WIDTH + BIT_WIDTH - 2 : 0] log_tmp;
logic [BIT_WIDTH - 1 : 0] data_shift;
enum logic [1:0] {IDLE, GO} state;
logic [LOG_WIDTH-1 :0] count;
assign ready_o = ~state | data_shift[BIT_WIDTH - 1];
assign pipe_stall = (valid_o && ~ready_i);

always_ff @( posedge clk, negedge rst_n) begin
    if(~rst_n)begin
        state <= IDLE;
    end else begin
        if(pipe_stall)begin
            state <= state;
        end else begin
            if(state == GO && data_shift[BIT_WIDTH - 1])begin
                state <= (valid_i)? GO : IDLE;
            end else if(state == IDLE && valid_i)begin
                state <= GO;
            end else begin
                state <= state;
            end
        end
    end
end

always_ff @( posedge clk, negedge rst_n) begin
    if(~rst_n)begin
        count <= 0;
    end else begin
        if(pipe_stall)begin
            count <= count;
        end else begin
            if(state == GO) begin
                count <= count + 1;
            end else begin
                count <= count;
            end
        end
    end
end

always_ff @( posedge clk, negedge rst_n) begin
    if(~rst_n)begin
        data_shift <= 0;
    end else begin
        if(pipe_stall)begin
            data_shift <= data_shift;
        end else begin
            if(count == 0)begin
                data_shift <= data_i << 1;
            end else begin
                if(state == IDLE)begin
                    data_shift <= data_shift;
                end else begin
                    data_shift <= data_shift << 1;
                end
            end
        end
    end
end


always_ff @( posedge clk, negedge rst_n) begin
    if(~rst_n)begin
        data_o <= 0;
    end else begin
        if(pipe_stall)begin
            data_o <= data_o;
        end else begin
            if(data_shift[BIT_WIDTH - 1])begin
                data_o <= {count,data_shift[IT_WIDTH - 2 : 2]}
            end else begin
                data_o <= data_o;
            end
        end
    end
end

endmodule