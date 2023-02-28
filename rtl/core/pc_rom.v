module pc_rom #(
    parameter DATA_W=32
)(
    input   wire                clk,
    input   wire                rst,
    //pc to rom/if_id
    output  reg[DATA_W-1:0]     pc_o,
    //from ctrl
    input   wire[DATA_W-1:0]    jump_addr_i,
    input   wire                jump_en_i
);

always @(posedge clk) begin
    if(!rst)
        pc_o<=32'd0;
    //jump
    else if(jump_en_i== `JumpEnable)
        pc_o<=jump_addr_i;
    //addr+4
    else
        pc_o<=pc_o+3'd4;   //ROM:1instrut=4addr=32bit,1addr=8bit(1byte)
end

endmodule