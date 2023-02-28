module rom #(
    parameter   DATA_W=32,
    parameter   ADDR_W=12,
    parameter   ROM_NUM=4096
)(
    // input   wire[DATA_W-1:0]    inst_addr_i,
    // output  reg[DATA_W-1:0]     inst_o
    input   wire                clk,
    input   wire                rst,
    //write in from UART
    input   wire                wen,
    input   wire[DATA_W-1:0]    w_addr_i,
    input   wire[DATA_W-1:0]    w_data_i,
    //read out to open_risc_v
    input   wire                ren,
    input   wire[DATA_W-1:0]    r_addr_i,
    output  wire[DATA_W-1:0]    r_data_o    
);

// reg[DATA_W-1:0] rom_mem[0:ROM_DEPTH-1]; //4096 depth 32bit width

// always @(*) begin
//     inst_o=rom_mem[inst_addr_i>>2];
// end

wire[ADDR_W-1:0]  w_addr=w_addr_i[13:2];    //duiqi--low 2bits:00  means /4
wire[ADDR_W-1:0]  r_addr=r_addr_i[13:2];

dual_ram #(
    .DATA_W     (   DATA_W      ),
    .ADDR_W     (   ADDR_W      ),
    .MEM_NUM    (   ROM_NUM     )
)rom_mem(
    .clk        (   clk         ),
    .rst        (   rst         ),
    .wen        (   wen         ),
    .w_addr_i   (   w_addr      ), 
    .w_data_i   (   w_data_i    ),
    .ren        (   ren         ),
    .r_addr_i   (   r_addr      ),
    .r_data_o   (   r_data_o    )
);


endmodule