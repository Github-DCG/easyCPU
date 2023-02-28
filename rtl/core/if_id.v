/*******************************************
if to id:
if:Instruction Fetch
id:Instruction Decoder
function: Give a slap by D flip-flop
********************************************/
`include "defines.v"

module if_id #(  
    parameter DATA_W=32
)(
    input   wire    clk,
    input   wire    rst,
    //from pc
    input   wire[DATA_W-1:0]    inst_addr_i,
    //from rom
    input   wire[DATA_W-1:0]    inst_i,
    //to id
    output  wire[DATA_W-1:0]    inst_addr_o,
    output  wire[DATA_W-1:0]    inst_o,
    //from ctrl
    input   wire                hold_flag_i   
);

// dff_set #(
//     .DATA_W(DATA_W)
// )dff_inst(
//     .clk        (   clk             ),
//     .rst        (   rst             ),
//     .set_data   (   `INST_NOP       ),
//     .data_i     (   inst_i          ),
//     .data_o     (   inst_o          ),
//     .hold_flag_i(   hold_flag_i     )
// );

reg rom_flag;

always @(posedge clk) begin
    if(!rst|| hold_flag_i)
        rom_flag<=1'b0;
    else
        rom_flag<=1'b1;
end

assign inst_o=rom_flag?inst_i:`INST_NOP;



dff_set #(
    .DATA_W(DATA_W)
)dff_inst_addr(
    .clk        (   clk             ),
    .rst        (   rst             ),
    .set_data   (   32'b0           ),
    .data_i     (   inst_addr_i     ),
    .data_o     (   inst_addr_o     ),
    .hold_flag_i(   hold_flag_i     )
);

endmodule