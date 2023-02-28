module  dual_ram #(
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
    output  wire[DATA_W-1:0]    r_data_o
);

reg                  rd_wr_equal_flag;
wire [DATA_W-1:0]    r_data_wire;
reg  [DATA_W-1:0]    w_data_reg;

always @(posedge clk)begin
    if(rst && wen && ren && r_addr_i==w_addr_i)
        rd_wr_equal_flag<=1'b1;
    else 
        rd_wr_equal_flag<=1'b0;
end

always @(posedge clk)begin
    if(!rst)
        w_data_reg<='b0;
    else
        w_data_reg<=w_data_i;
end

assign r_data_o=rd_wr_equal_flag ? w_data_reg : r_data_wire;


dual_ram_template #(
    .DATA_W     (   DATA_W      ),
    .ADDR_W     (   ADDR_W      ),
    .MEM_NUM    (   MEM_NUM     )
)dual_ram_template0(
    .clk        (   clk         ),
    .rst        (   rst         ),
    .wen        (   wen         ),
    .w_addr_i   (   w_addr_i    ),
    .w_data_i   (   w_data_i    ),
    .ren        (   ren         ),
    .r_addr_i   (   r_addr_i    ),
    .r_data_o   (   r_data_wire )
);

endmodule