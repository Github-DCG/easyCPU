module open_risc_v_soc #(
    parameter DATA_W=32,
    parameter REG_ADDR_W=5,
    parameter REG_D=32,
    parameter ROM_ADDR_W=12,
    parameter ROM_NUM=4096,
    parameter RAM_ADDR_W=12,
    parameter RAM_NUM=4096
)(
    input   wire    clk,
    input   wire    rst
);

//open_risc_v_soc to rom
wire[DATA_W-1:0]    open_risc_v_inst_addr_o;
//rom to open_risc_v
wire[DATA_W-1:0]    rom_inst_o;

//open_risc_v_soc to ram
wire                open_risc_v_mem_rd_ren_o;
wire[DATA_W-1:0]    open_risc_v_mem_rd_addr_o;
wire[3:0]           open_risc_v_mem_wr_sel_o;
wire[DATA_W-1:0]    open_risc_v_mem_wr_addr_o;
wire[DATA_W-1:0]    open_risc_v_mem_wr_data_o;
//ram to open_risc_v_soc
wire[DATA_W-1:0]    ram_r_data_o;



open_risc_v #(
    .DATA_W             (   DATA_W                      ),
    .REG_ADDR_W         (   REG_ADDR_W                  ),
    .REG_D              (   REG_D                       )
)open_risc_v0(  
    .clk                (   clk                         ),
    .rst                (   rst                         ),
    //pc to ROM
    .pc_rom_addr_pc_o   (   open_risc_v_inst_addr_o     ),
    //ROM to if_id
    .rom_inst_i         (   rom_inst_o                  ),
    //read RAM
    .mem_rd_ren_o       (   open_risc_v_mem_rd_ren_o    ),
    .mem_rd_addr_o      (   open_risc_v_mem_rd_addr_o   ),
    .mem_rd_data_i      (   ram_r_data_o                ),
    //write RAM 
    .mem_wr_sel_o       (   open_risc_v_mem_wr_sel_o    ),
    .mem_wr_addr_o      (   open_risc_v_mem_wr_addr_o   ),   
    .mem_wr_data_o      (   open_risc_v_mem_wr_data_o   )
);

rom #(
    .DATA_W         (   DATA_W                  ),
    .ADDR_W         (   ROM_ADDR_W              ),
    .ROM_NUM        (   ROM_NUM                 )    
)rom0(
    .clk            (   clk                     ),
    .rst            (   rst                     ),
    //write in from UART
    .wen            (   1'b0                    ),
    .w_addr_i       (   32'd0                   ),
    .w_data_i       (   32'b0                   ),
    //read out to open_risc_v
    .ren            (   1'b1                    ),
    .r_addr_i       (   open_risc_v_inst_addr_o ),
    .r_data_o       (   rom_inst_o              )    
);

ram #(
    .DATA_W         (   DATA_W                  ),
    .ADDR_W         (   RAM_ADDR_W              ),
    .ROM_NUM        (   RAM_NUM                 )
)ram0(
    .clk            (   clk                     ),
    .rst            (   rst                     ),
    //read to id
    .ren            (   open_risc_v_mem_rd_ren_o),
    .r_addr_i       (   open_risc_v_mem_rd_addr_o),
    .r_data_o       (   ram_r_data_o            ),   
    //write from ex
    .wen            (   open_risc_v_mem_wr_sel_o),     
    .w_addr_i       (   open_risc_v_mem_wr_addr_o),
    .w_data_i       (   open_risc_v_mem_wr_data_o)
 
);



endmodule