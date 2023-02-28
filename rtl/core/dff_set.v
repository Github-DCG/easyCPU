/*******************************************
            D flip-flop
********************************************/
module dff_set#(
    parameter DATA_W=32
)(
    input   wire    clk,
    input   wire    rst,
    input   wire[DATA_W-1:0]    set_data,
    input   wire[DATA_W-1:0]    data_i,
    output  reg[DATA_W-1:0]     data_o,
    //from ctrl (NOP)
    input   wire                hold_flag_i
);

always @(posedge clk) begin
    if(!rst|| hold_flag_i)
        data_o<=set_data; //NOP instruction(do nothing): 32'h0000_0013
    else
        data_o<=data_i;
end

endmodule