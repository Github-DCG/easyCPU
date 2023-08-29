module tb_sqrt;

logic clk;
logic rst_n;

logic [31:0] data_i;
logic [31:0] data_o;

initial begin
    rst_n=0;
    #20 rst_n=1;
end

initial begin
    clk=1;
    forever begin
        #5 clk=~clk;
    end
end

initial begin
    data_i[31:16]='d52;
    data_i[15:0]='d0;
end

sqrt #(
    .DATA_WIDTH     (32),
    .INTEGAR        (16)    //>0
    // .DECIMAL        (DATA_WIDTH-INTEGAR)   //<32
)sqrt0(
    .clk            (clk   ),
    .rst_n          (rst_n),
    .data_i         (data_i),
    .data_o         (data_o)
);

endmodule