/*******************************************
Instruction Fetch： not use anymore
********************************************/

module ifetch #(  
    parameter DATA_W=32
)(
    //from PC
    input   wire[DATA_W-1:0]    pc_addr_i,
    //to ROM
    output  wire[DATA_W-1:0]    if2rom_addr_o,
    //from ROM
    input   wire[DATA_W-1:0]    rom_inst_i,
    //to if_id
    output  wire[DATA_W-1:0]    inst_addr_o,
    output  wire[DATA_W-1:0]    inst_o
);

assign if2rom_addr_o=pc_addr_i;   //send instruction addr from PC to ROM (to get instruction data from ROM)
assign inst_addr_o=pc_addr_i;  //send PC'S instruction address to if_id(why???)
assign inst_o=rom_inst_i;     //get instruction from ROM(instruction fetch)



endmodule