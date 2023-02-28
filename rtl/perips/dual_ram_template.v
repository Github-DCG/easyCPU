module  dual_ram_template #(
    parameter   DATA_W=32,
    parameter   ADDR_W=12,
    parameter   MEM_NUM=4096
)(
    input   wire                clk,
    input   wire                rst,
    input   wire                wen,
    input   wire[ADDR_W-1:0]    w_addr_i,
    input   wire[DATA_W-1:0]    w_data_i,
    input   wire                ren,
    input   wire[ADDR_W-1:0]    r_addr_i,
    output  reg[DATA_W-1:0]     r_data_o
);

reg[DATA_W-1:0] mem[0:MEM_NUM-1];

always @(posedge clk)begin
    if(rst && ren)
        r_data_o<=mem[r_addr_i];
end

always @(posedge clk)begin
    if(rst && wen)
        mem[w_addr_i]<=w_data_i;
end

endmodule