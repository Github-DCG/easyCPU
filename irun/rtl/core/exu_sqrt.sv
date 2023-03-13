`include "defines.sv"
//FSQRT
module exu_sqrt(

    input wire[31:0] sqrt_op_i,

    // input wire int_stall_i,

    //17+15
    output wire[31:0] sqrt_wdata_o
    // output wire sqrt_we_o,
    // output wire sqrt_stall_o

    );

    logic [3:0] counter;

    always_comb begin
        if(sqrt_op_i[31]=='d1)begin
            counter='d31;
        end else if(sqrt_op_i[30]=='d1)begin
            counter='d30;
        end else if(sqrt_op_i[29]=='d1)begin
            counter='d29;
        end else if(sqrt_op_i[28]=='d1) begin
            counter='d28;
        end else if(sqrt_op_i[27]=='d1)begin
            counter='d27;
        end else if(sqrt_op_i[26]=='d1)begin
            counter='d26;   
        end else if(sqrt_op_i[25]=='d1)begin
            counter='d25;
        end else if(sqrt_op_i[24]=='d1)begin
            counter='d24;
        end else if(sqrt_op_i[23]=='d1) begin
            counter='d23;
        end else if(sqrt_op_i[22]=='d1)begin
            counter='d22;
        end else if(sqrt_op_i[21]=='d1)begin
            counter='d21;  
        end else if(sqrt_op_i[20]=='d1)begin
            counter='d20;
        end else if(sqrt_op_i[19]=='d1)begin
            counter='d19;
        end else if(sqrt_op_i[18]=='d1) begin
            counter='d18;
        end else if(sqrt_op_i[17]=='d1)begin
            counter='d17;
        end else if(sqrt_op_i[16]=='d1)begin
            counter='d16;  
        end else if(sqrt_op_i[15]=='d1)begin
            counter='d15;
        end else if(sqrt_op_i[14]=='d1)begin
            counter='d14;
        end else if(sqrt_op_i[13]=='d1) begin
            counter='d13;
        end else if(sqrt_op_i[12]=='d1)begin
            counter='d12;
        end else if(sqrt_op_i[11]=='d1)begin
            counter='d11;  
        end else if(sqrt_op_i[10]=='d1)begin
            counter='d10;
        end else if(sqrt_op_i[9]=='d1)begin
            counter='d9;
        end else if(sqrt_op_i[8]=='d1) begin
            counter='d8;
        end else if(sqrt_op_i[7]=='d1)begin
            counter='d7;
        end else if(sqrt_op_i[6]=='d1)begin
            counter='d6;  
        end else if(sqrt_op_i[5]=='d1)begin
            counter='d5;
        end else if(sqrt_op_i[4]=='d1)begin
            counter='d4;
        end else if(sqrt_op_i[3]=='d1) begin
            counter='d3;
        end else if(sqrt_op_i[2]=='d1)begin
            counter='d2;
        end else if(sqrt_op_i[1]=='d1)begin
            counter='d1;  
        end else if(sqrt_op_i[0]=='d1)begin
            counter='d0;
        end
    end

    logic [31:0] mant;
    logic [3:0] intp_log;

    always_comb begin
        if(counter=='d0) begin
            mant='d0;
        end else if (counter=='d1) begin
            mant={sqrt_op_i[0],31'd0};
        end else if (counter=='d2) begin
            mant={sqrt_op_i[1:0],30'd0};
        end else if (counter=='d3) begin
            mant={sqrt_op_i[2:0],29'd0};
        end else if (counter=='d4) begin
            mant={sqrt_op_i[3:0],28'd0};
        end else if (counter=='d5) begin
            mant={sqrt_op_i[4:0],27'd0};
        end else if (counter=='d6) begin
            mant={sqrt_op_i[5:0],26'd0};
        end else if (counter=='d7) begin
            mant={sqrt_op_i[6:0],25'd0};
        end else if (counter=='d8) begin
            mant={sqrt_op_i[7:0],24'd0};
        end else if (counter=='d9) begin
            mant={sqrt_op_i[8:0],23'd0};
        end else if (counter=='d10) begin
            mant={sqrt_op_i[9:0],22'd0};
        end else if (counter=='d11) begin
            mant={sqrt_op_i[10:0],21'd0};
        end else if (counter=='d12) begin
            mant={sqrt_op_i[11:0],20'd0};
        end else if (counter=='d13) begin
            mant={sqrt_op_i[12:0],19'd0};
        end else if (counter=='d14) begin
            mant={sqrt_op_i[13:0],18'd0};
        end else if (counter=='d15) begin
            mant={sqrt_op_i[14:0],17'd0};
        end else if (counter=='d16) begin
            mant={sqrt_op_i[15:0],16'd0};
        end else if (counter=='d17) begin
            mant={sqrt_op_i[16:0],15'd0};
        end else if (counter=='d18) begin
            mant={sqrt_op_i[17:0],14'd0};
        end else if (counter=='d19) begin
            mant={sqrt_op_i[18:0],13'd0};
        end else if (counter=='d20) begin
            mant={sqrt_op_i[19:0],12'd0};
        end else if (counter=='d21) begin
            mant={sqrt_op_i[20:0],11'd0};
        end else if (counter=='d22) begin
            mant={sqrt_op_i[21:0],10'd0};
        end else if (counter=='d23) begin
            mant={sqrt_op_i[22:0],9'd0};
        end else if (counter=='d24) begin
            mant={sqrt_op_i[23:0],8'd0};
        end else if (counter=='d25) begin
            mant={sqrt_op_i[24:0],7'd0};
        end else if (counter=='d26) begin
            mant={sqrt_op_i[25:0],6'd0};
        end else if (counter=='d27) begin
            mant={sqrt_op_i[26:0],5'd0};
        end else if (counter=='d28) begin
            mant={sqrt_op_i[27:0],4'd0};
        end else if (counter=='d29) begin
            mant={sqrt_op_i[28:0],3'd0};
        end else if (counter=='d30) begin
            mant={sqrt_op_i[29:0],3'd0};
        end else if (counter=='d31) begin
            mant={sqrt_op_i[30:0],1'd0};
        end

    end

    logic [31:0] intp_index;
    always_comb begin
        intp_log=counter>>1;
        intp_index=1<<intp_log;
    end

    assign sqrt_wdata_o={intp_index[16:0],mant[31:17]};


endmodule
