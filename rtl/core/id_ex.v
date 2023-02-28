/*******************************************
id to ex:
id:Instruction Decoder
ex:excution module
function: Give a slap by D flip-flop
********************************************/
`include "defines.v"

module id_ex #(
    parameter DATA_W=32,
    parameter REG_ADDR_W=5
)(
    input   wire    clk,
    input   wire    rst,
    //from id
    input   wire[DATA_W-1:0]     inst_addr_i,
    input   wire[DATA_W-1:0]     inst_i,
    input   wire[DATA_W-1:0]     op1_i,  
    input   wire[DATA_W-1:0]     op2_i,
    input   wire[REG_ADDR_W-1:0] rd_addr_i, 
    input   wire                 reg_wen_i,
    //input  wire[DATA_W-1:0]    base_addr_i,
    //input  wire[DATA_W-1:0]    addr_offset_i,
    input   wire[DATA_W-1:0]    mem_rd_addr_i,

    //to ex
    output  wire[DATA_W-1:0]      inst_addr_o,
    output  wire[DATA_W-1:0]      inst_o,
    output  wire[DATA_W-1:0]      op1_o,  
    output  wire[DATA_W-1:0]      op2_o,
    output  wire[REG_ADDR_W-1:0]  rd_addr_o,
    output  wire                  reg_wen_o,
    //output  reg[DATA_W-1:0]    base_addr_o,
    //output  reg[DATA_W-1:0]    addr_offset_o,
    output  wire[DATA_W-1:0]     mem_rd_addr_o,
    //from ctrl
    input   wire                  hold_flag_i 
);

dff_set #(
    .DATA_W(DATA_W)
)dff_inst_addr(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .set_data   (   32'd0           ),
    .data_i     (   inst_addr_i     ),
    .data_o     (   inst_addr_o     ),
    .hold_flag_i(   hold_flag_i     )
);

dff_set #(
    .DATA_W(DATA_W)
)dff_inst(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .set_data   (   `INST_NOP       ),
    .data_i     (   inst_i          ),
    .data_o     (   inst_o          ),
    .hold_flag_i(   hold_flag_i     )
);

dff_set #(
    .DATA_W(DATA_W)
)dff_op1(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .set_data   (   32'd0           ),
    .data_i     (   op1_i           ),
    .data_o     (   op1_o           ),
    .hold_flag_i(   hold_flag_i     )
);

dff_set #(
    .DATA_W(DATA_W)
)dff_op2(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .set_data   (   32'd0           ),
    .data_i     (   op2_i           ),
    .data_o     (   op2_o           ),
    .hold_flag_i(   hold_flag_i     )
);

dff_set #(
    .DATA_W(REG_ADDR_W)
)dff_rd_addr(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .set_data   (   5'd0            ),
    .data_i     (   rd_addr_i       ),
    .data_o     (   rd_addr_o       ),
    .hold_flag_i(   hold_flag_i     )
);

dff_set #(
    .DATA_W(1)
)dff_reg_wen(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .set_data   (   1'd0            ),
    .data_i     (   reg_wen_i       ),
    .data_o     (   reg_wen_o       ),
    .hold_flag_i(   hold_flag_i     )
);

dff_set #(
    .DATA_W(DATA_W)
)dff_mem_rd_addr(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .set_data   (   32'd0           ),
    .data_i     (   mem_rd_addr_i   ),
    .data_o     (   mem_rd_addr_o   ),
    .hold_flag_i(   hold_flag_i     )
);

endmodule