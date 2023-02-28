module regs #(
    parameter DATA_W=32,
    parameter REG_ADDR_W=5,
    parameter REG_D=32
)(
    input   wire    clk,
    input   wire    rst,
    //from id
    input   wire[REG_ADDR_W-1:0]    reg1_raddr_i,
    input   wire[REG_ADDR_W-1:0]    reg2_raddr_i,
    //to id
    output  reg[DATA_W-1:0]         reg1_rdata_o,
    output  reg[DATA_W-1:0]         reg2_rdata_o,
    //from ex
    input   wire[REG_ADDR_W-1:0]    reg_waddr_i,
    input   wire[DATA_W-1:0]        reg_wdata_i,
    input                           reg_wen    

);

reg[DATA_W-1:0] regs[0:REG_D-1];
/**************read**********************/
always @(*) begin
    if(!rst)
        reg1_rdata_o=32'b0;
    else if(reg1_raddr_i==5'd0)
        reg1_rdata_o=32'd0;
    else if(reg_wen && reg1_raddr_i==reg_waddr_i) //prevent read and write collision
        reg1_rdata_o=reg_wdata_i;
    else
        reg1_rdata_o=regs[reg1_raddr_i];
end

always @(*) begin
    if(!rst)
        reg2_rdata_o=32'b0;
    else if(reg2_raddr_i==5'b0)
        reg2_rdata_o=32'd0;
    else if(reg_wen && reg2_raddr_i==reg_waddr_i) //prevent read and write collision
        reg2_rdata_o=reg_wdata_i;
    else
        reg2_rdata_o=regs[reg2_raddr_i];
end

/***************write********************/
integer i;

always @(posedge clk) begin
    if(!rst) begin
        for(i=0;i<31;i=i+1) begin
            regs[i]<=32'd0;
        end
    end else if(reg_wen && reg_waddr_i!=5'd0) begin    //avoid writing reg-x0(5'd0) !
        regs[reg_waddr_i]<=reg_wdata_i;
    end else begin
        for(i=0;i<31;i=i+1) begin
            regs[i]<=regs[i];
        end
    end
end



endmodule