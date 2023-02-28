module ram #(
    parameter   DATA_W=32,
    parameter   ADDR_W=12,
    parameter   ROM_NUM=4096
)(
    input   wire                clk,
    input   wire                rst,
    //read to id
    input   wire                ren,
    input   wire[DATA_W-1:0]    r_addr_i,
    output  wire[DATA_W-1:0]    r_data_o, 
    //write from ex
    input   wire[3:0]           wen,     //4 bytes
    input   wire[DATA_W-1:0]    w_addr_i,
    input   wire[DATA_W-1:0]    w_data_i
  
);

wire[ADDR_W-1:0]  w_addr=w_addr_i[13:2];    //duiqi--low 2bits:00  means /4
wire[ADDR_W-1:0]  r_addr=r_addr_i[13:2];

//byte 0
dual_ram #(
    .DATA_W     (   8               ),   //1 byte
    .ADDR_W     (   ADDR_W          ),
    .MEM_NUM    (   ROM_NUM         )
)ram_byte0(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .wen        (   wen[0]          ),
    .w_addr_i   (   w_addr          ),  
    .w_data_i   (   w_data_i[7:0]   ),
    .ren        (   ren             ),
    .r_addr_i   (   r_addr          ),  
    .r_data_o   (   r_data_o[7:0]   )
);

//byte 1
dual_ram #(
    .DATA_W     (   8               ),
    .ADDR_W     (   ADDR_W          ),
    .MEM_NUM    (   ROM_NUM         )
)ram_byte1(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .wen        (   wen[1]          ),
    .w_addr_i   (   w_addr          ),
    .w_data_i   (   w_data_i[15:8]  ),
    .ren        (   ren             ),
    .r_addr_i   (   r_addr          ),
    .r_data_o   (   r_data_o[15:8]  )
);

//byte 2
dual_ram #(
    .DATA_W     (   8               ),
    .ADDR_W     (   ADDR_W          ),
    .MEM_NUM    (   ROM_NUM         )
)ram_byte2(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .wen        (   wen[2]          ),
    .w_addr_i   (   w_addr          ),
    .w_data_i   (   w_data_i[23:16] ),
    .ren        (   ren             ),
    .r_addr_i   (   r_addr          ),
    .r_data_o   (   r_data_o[23:16] )
);

//byte 3
dual_ram #(
    .DATA_W     (   8               ),
    .ADDR_W     (   ADDR_W          ),
    .MEM_NUM    (   ROM_NUM         )
)ram_byte3(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .wen        (   wen[3]          ),
    .w_addr_i   (   w_addr          ),
    .w_data_i   (   w_data_i[31:24] ),
    .ren        (   ren             ),
    .r_addr_i   (   r_addr          ),
    .r_data_o   (   r_data_o[31:24] )
);

endmodule