module sqrt #(
    parameter DATA_WIDTH=32,
    parameter COUNT_WIDTH=$clog2(DATA_WIDTH),
    parameter INTEGAR=16,    //>0
    parameter DECIMAL=DATA_WIDTH-INTEGAR   //<32
)(
    input wire clk,
    input wire rst_n,
    input wire  [DATA_WIDTH-1:0]    data_i,
    output reg  [DATA_WIDTH-1:0]    data_o
);

//find the first 1 in integar
reg [COUNT_WIDTH-1:0] count;
//Store the decimal part
reg [DATA_WIDTH-1:0]   decimal;


always@(*)begin
    if(data_i[31]=='d1)begin
        count='d31-DECIMAL;
        decimal=data_i<<1;
    end else if(data_i[30]=='d1)begin
        count='d30-DECIMAL;
        decimal=data_i<<2;
    end else if(data_i[29]=='d1)begin
        count='d29-DECIMAL;
        decimal=data_i<<3;
    end else if(data_i[28]=='d1) begin
        count='d28-DECIMAL;
        decimal=data_i<<4;
    end else if(data_i[27]=='d1)begin
        count='d27-DECIMAL;
        decimal=data_i<<5;
    end else if(data_i[26]=='d1)begin
        count='d26-DECIMAL;   
        decimal=data_i<<6;
    end else if(data_i[25]=='d1)begin
        count='d25-DECIMAL;
        decimal=data_i<<7;
    end else if(data_i[24]=='d1)begin
        count='d24-DECIMAL;
        decimal=data_i<<8;
    end else if(data_i[23]=='d1) begin
        count='d23-DECIMAL;
        decimal=data_i<<9;
    end else if(data_i[22]=='d1)begin
        count='d22-DECIMAL;
        decimal=data_i<<10;
    end else if(data_i[21]=='d1)begin
        count='d21-DECIMAL;
        decimal=data_i<<11;  
    end else if(data_i[20]=='d1)begin
        count='d20-DECIMAL;
        decimal=data_i<<12;
    end else if(data_i[19]=='d1)begin
        count='d19-DECIMAL;
        decimal=count<<13;
    end else if(data_i[18]=='d1) begin
        count='d18-DECIMAL;
        decimal=data_i<<14;
    end else if(data_i[17]=='d1)begin
        count='d17-DECIMAL;
        decimal=data_i<<15;
    end else if(data_i[16]=='d1)begin
        count='d16-DECIMAL;
        decimal=data_i<<16;  
    // end else if(data_i[15]=='d1)begin
    //     count='d15-DECIMAL;
    //     decimal=data_i<<17;
    // end else if(data_i[14]=='d1)begin
    //     count='d14-DECIMAL;
    //     decimal=data_i<<18;
    // end else if(data_i[13]=='d1) begin
    //     count='d13-DECIMAL;
    //     decimal=data_i<<19;
    // end else if(data_i[12]=='d1)begin
    //     count='d12-DECIMAL;
    //     decimal=data_i<<20;
    // end else if(data_i[11]=='d1)begin
    //     count='d11-DECIMAL; 
    //     decimal=data_i<<21; 
    // end else if(data_i[10]=='d1)begin
    //     count='d10-DECIMAL;
    //     decimal=data_i<<22;
    // end else if(data_i[9]=='d1)begin
    //     count='d9-DECIMAL;
    //     decimal=data_i<<23;
    // end else if(data_i[8]=='d1) begin
    //     count='d8-DECIMAL;
    //     decimal=data_i<<24;
    // end else if(data_i[7]=='d1)begin
    //     count='d7-DECIMAL;
    //     decimal=data_i<<25;
    // end else if(data_i[6]=='d1)begin
    //     count='d6-DECIMAL;  
    //     decimal=data_i<<26;
    // end else if(data_i[5]=='d1)begin
    //     count='d5-DECIMAL;
    //     decimal=data_i<<27;
    // end else if(data_i[4]=='d1)begin
    //     count='d4-DECIMAL;
    //     decimal=data_i<<28;
    // end else if(data_i[3]=='d1) begin
    //     count='d3-DECIMAL;
    //     decimal=data_i<<29;
    // end else if(data_i[2]=='d1)begin
    //     count='d2-DECIMAL;
    //     decimal=data_i<<30;
    // end else if(data_i[1]=='d1)begin
    //     count='d1-DECIMAL;
    //     decimal=data_i<<31;  
    // end else if(data_i[0]=='d1)begin
    //     count='d0-DECIMAL;
    //     decimal=data_i<<32;
    end else begin
        count='d0;
        decimal='d0;
    end
end

//right shift
wire [COUNT_WIDTH-2:0] integ;
assign integ=count[COUNT_WIDTH-1:1];

wire [DATA_WIDTH-1:0] decimal_2;
assign decimal_2={count[0],decimal[DATA_WIDTH-1:1]};

//bit y =1, connect
reg  [DATA_WIDTH-1:0]    data_out;


always @(*)begin
    data_out='d0;
    case(integ)
        'd0:begin
            data_out[DECIMAL]=1'b1;
            data_out[DECIMAL-1:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL+1];
        end
        'd1:begin
            data_out[DECIMAL+1]=1'b1;
            data_out[DECIMAL:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL];  
        end
        'd2:begin
            data_out[DECIMAL+2]=1'b1;
            data_out[DECIMAL+1:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-1];
        end
        'd3:begin
            data_out[DECIMAL+3]=1'b1;
            data_out[DECIMAL+2:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-2];
        end
        'd4:begin
            data_out[DECIMAL+4]=1'b1;
            data_out[DECIMAL+3:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-3];
        end
        'd5:begin
            data_out[DECIMAL+5]=1'b1;
            data_out[DECIMAL+4:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-4];
        end
        'd6:begin
            data_out[DECIMAL+6]=1'b1;
            data_out[DECIMAL+5:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-5];
        end
        'd7:begin
            data_out[DECIMAL+7]=1'b1;
            data_out[DECIMAL+6:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-6];
        end
        'd8:begin
            data_out[DECIMAL+8]=1'b1;
            data_out[DECIMAL+7:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-7];
        end
        'd9:begin
            data_out[DECIMAL+9]=1'b1;
            data_out[DECIMAL+8:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-8];
        end
        'd10:begin
            data_out[DECIMAL+10]=1'b1;
            data_out[DECIMAL+9:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-9];
        end
        'd11:begin
            data_out[DECIMAL+11]=1'b1;
            data_out[DECIMAL+10:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-10];
        end
        'd12:begin
            data_out[DECIMAL+12]=1'b1;
            data_out[DECIMAL+11:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-11];
        end
        'd13:begin
            data_out[DECIMAL+13]=1'b1;
            data_out[DECIMAL+12:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-12];
        end
        'd14:begin
            data_out[DECIMAL+14]=1'b1;
            data_out[DECIMAL+13:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-13];
        end
        'd15:begin
            data_out[DECIMAL+15]=1'b1;
            data_out[DECIMAL+14:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-14];
        end
        default:begin
            data_out='d0;
        end 
    endcase
end



// always @(*)begin
//     data_out='d0;
//     if(integ=='d0)begin
//         data_out[DECIMAL]=1'b1;
//         data_out[DECIMAL-1:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL+1];
//         // data_out={{(INTEGAR-1){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL]};
//     end else if(integ=='d1)begin
//         data_out[DECIMAL+1]=1'b1;
//         data_out[DECIMAL:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL];  
//         // data_out={{(INTEGAR-2){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-1]};     
//     end else if(integ=='d2)begin
//         data_out[DECIMAL+2]=1'b1;
//         data_out[DECIMAL+1:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-1];
//         // data_out={{(INTEGAR-3){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-2]};    
//     end else if(integ=='d3)begin
//         data_out[DECIMAL+3]=1'b1;
//         data_out[DECIMAL+2:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-2];
//         // data_out={{(INTEGAR-4){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-3]};    
//     end else if(integ=='d4)begin
//         data_out[DECIMAL+4]=1'b1;
//         data_out[DECIMAL+3:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-3];
//         // data_out={{(INTEGAR-5){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-4]};    
//     end else if(integ=='d5)begin
//         data_out[DECIMAL+5]=1'b1;
//         data_out[DECIMAL+4:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-4];
//         // data_out={{(INTEGAR-6){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-5]};    
//     end else if(integ=='d6)begin
//         data_out[DECIMAL+6]=1'b1;
//         data_out[DECIMAL+5:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-5];
//         // data_out={{(INTEGAR-7){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-6]};    
//     end else if(integ=='d7)begin
//         data_out[DECIMAL+7]=1'b1;
//         data_out[DECIMAL+6:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-6];
//         // data_out={{(INTEGAR-8){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-7]};    
//     end else if(integ=='d8)begin
//         data_out[DECIMAL+8]=1'b1;
//         data_out[DECIMAL+7:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-7];
//         // data_out={{(INTEGAR-9){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-8]};    
//     end else if(integ=='d9)begin
//         data_out[DECIMAL+9]=1'b1;
//         data_out[DECIMAL+8:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-8];
//         // data_out={{(INTEGAR-10){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-9]};    
//     end else if(integ=='d10)begin
//         data_out[DECIMAL+10]=1'b1;
//         data_out[DECIMAL+9:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-9];
//         // data_out={{(INTEGAR-11){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-10]};    
//     end else if(integ=='d11)begin
//         data_out[DECIMAL+11]=1'b1;
//         data_out[DECIMAL+10:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-10];
//         // data_out={{(INTEGAR-12){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-11]};    
//     end else if(integ=='d12)begin
//         data_out[DECIMAL+12]=1'b1;
//         data_out[DECIMAL+11:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-11];
//         // data_out={{(INTEGAR-13){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-12]};    
//     end else if(integ=='d13)begin
//         data_out[DECIMAL+13]=1'b1;
//         data_out[DECIMAL+12:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-12];
//         // data_out={{(INTEGAR-14){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-13]};    
//     end else if(integ=='d14)begin
//         data_out[DECIMAL+14]=1'b1;
//         data_out[DECIMAL+13:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-13];
//         // data_out={{(INTEGAR-15){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-14]};    
//     end else if(integ=='d15)begin
//         data_out[DECIMAL+15]=1'b1;
//         data_out[DECIMAL+14:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-14];
//     end else begin
//         data_out='d0;
//     end
// end


// always @(*)begin
//     data_out='d0;
//     if(integ=='d0 && INTEGAR>=1)begin
//         data_out[DECIMAL]=1'b1;
//         data_out[DECIMAL-1:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL+1];
//         // data_out={{(INTEGAR-1){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL]};
//     end else if(integ=='d1 && INTEGAR>=2)begin
//         data_out[DECIMAL+1]=1'b1;
//         data_out[DECIMAL:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL];  
//         // data_out={{(INTEGAR-2){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-1]};     
//     end else if(integ=='d2 && INTEGAR>=3)begin
//         data_out[DECIMAL+2]=1'b1;
//         data_out[DECIMAL+1:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-1];
//         // data_out={{(INTEGAR-3){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-2]};    
//     end else if(integ=='d3 && INTEGAR>=4)begin
//         data_out[DECIMAL+3]=1'b1;
//         data_out[DECIMAL+2:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-2];
//         // data_out={{(INTEGAR-4){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-3]};    
//     end else if(integ=='d4 && INTEGAR>=5)begin
//         data_out[DECIMAL+4]=1'b1;
//         data_out[DECIMAL+3:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-3];
//         // data_out={{(INTEGAR-5){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-4]};    
//     end else if(integ=='d5 && INTEGAR>=6)begin
//         data_out[DECIMAL+5]=1'b1;
//         data_out[DECIMAL+4:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-4];
//         // data_out={{(INTEGAR-6){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-5]};    
//     end else if(integ=='d6 && INTEGAR>=7)begin
//         data_out[DECIMAL+6]=1'b1;
//         data_out[DECIMAL+5:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-5];
//         // data_out={{(INTEGAR-7){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-6]};    
//     end else if(integ=='d7 && INTEGAR>=8)begin
//         data_out[DECIMAL+7]=1'b1;
//         data_out[DECIMAL+6:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-6];
//         // data_out={{(INTEGAR-8){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-7]};    
//     end else if(integ=='d8 && INTEGAR>=9)begin
//         data_out[DECIMAL+8]=1'b1;
//         data_out[DECIMAL+7:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-7];
//         // data_out={{(INTEGAR-9){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-8]};    
//     end else if(integ=='d9 && INTEGAR>=10)begin
//         data_out[DECIMAL+9]=1'b1;
//         data_out[DECIMAL+8:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-8];
//         // data_out={{(INTEGAR-10){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-9]};    
//     end else if(integ=='d10 && INTEGAR>=11)begin
//         data_out[DECIMAL+10]=1'b1;
//         data_out[DECIMAL+9:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-9];
//         // data_out={{(INTEGAR-11){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-10]};    
//     end else if(integ=='d11 && INTEGAR>=12)begin
//         data_out[DECIMAL+11]=1'b1;
//         data_out[DECIMAL+10:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-10];
//         // data_out={{(INTEGAR-12){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-11]};    
//     end else if(integ=='d12 && INTEGAR>=13)begin
//         data_out[DECIMAL+12]=1'b1;
//         data_out[DECIMAL+11:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-11];
//         // data_out={{(INTEGAR-13){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-12]};    
//     end else if(integ=='d13 && INTEGAR>=14)begin
//         data_out[DECIMAL+13]=1'b1;
//         data_out[DECIMAL+12:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-12];
//         // data_out={{(INTEGAR-14){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-13]};    
//     end else if(integ=='d14 && INTEGAR>=15)begin
//         data_out[DECIMAL+14]=1'b1;
//         data_out[DECIMAL+13:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-13];
//         // data_out={{(INTEGAR-15){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-14]};    
//     end else if(integ=='d15 && INTEGAR>=16)begin
//         data_out[DECIMAL+15]=1'b1;
//         data_out[DECIMAL+14:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-14];
        // data_out={{(INTEGAR-16){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-15]};    
    // end else if(integ=='d16 && INTEGAR>=17)begin
    //     data_out[DECIMAL+16]=1'b1;
    //     data_out[DECIMAL+15:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-15];
    //     // data_out={{(INTEGAR-17){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-16]};    
    // end else if(integ=='d17 && INTEGAR>=18)begin
    //     data_out[DECIMAL+17]=1'b1;
    //     data_out[DECIMAL+16:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-16];
    //     // data_out={{(INTEGAR-18){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-17]};    
    // end else if(integ=='d18 && INTEGAR>=19)begin
    //     data_out[DECIMAL+18]=1'b1;
    //     data_out[DECIMAL+17:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-17];
    //     // data_out={{(INTEGAR-19){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-18]};    
    // end else if(integ=='d19 && INTEGAR>=20)begin
    //     data_out[DECIMAL+19]=1'b1;
    //     data_out[DECIMAL+18:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-18];
    //     // data_out={{(INTEGAR-20){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-19]};    
    // end else if(integ=='d20 && INTEGAR>=21)begin
    //     data_out[DECIMAL+20]=1'b1;
    //     data_out[DECIMAL+19:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-19];
    //     // data_out={{(INTEGAR-21){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-20]};    
    // end else if(integ=='d21 && INTEGAR>=22)begin
    //     data_out[DECIMAL+21]=1'b1;
    //     data_out[DECIMAL+20:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-20];
    //     // data_out={{(INTEGAR-22){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-21]};    
    // end else if(integ=='d22 && INTEGAR>=23)begin
    //     data_out[DECIMAL+22]=1'b1;
    //     data_out[DECIMAL+21:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-21];
    //     // data_out={{(INTEGAR-23){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-22]};    
    // end else if(integ=='d23 && INTEGAR>=24)begin
    //     data_out[DECIMAL+23]=1'b1;
    //     data_out[DECIMAL+22:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-22];
    //     // data_out={{(INTEGAR-24){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-23]};    
    // end else if(integ=='d24 && INTEGAR>=25)begin
    //     data_out[DECIMAL+24]=1'b1;
    //     data_out[DECIMAL+23:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-23];
    //     // data_out={{(INTEGAR-25){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-24]};    
    // end else if(integ=='d25 && INTEGAR>=26)begin
    //     data_out[DECIMAL+25]=1'b1;
    //     data_out[DECIMAL+24:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-24];
    //     // data_out={{(INTEGAR-26){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-25]};    
    // end else if(integ=='d26 && INTEGAR>=27)begin
    //     data_out[DECIMAL+26]=1'b1;
    //     data_out[DECIMAL+25:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-25];
    //     // data_out={{(INTEGAR-27){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-26]};    
    // end else if(integ=='d27 && INTEGAR>=28)begin
    //     data_out[DECIMAL+27]=1'b1;
    //     data_out[DECIMAL+26:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-26];
    //     // data_out={{(INTEGAR-28){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-27]};    
    // end else if(integ=='d28 && INTEGAR>=29)begin
    //     data_out[DECIMAL+28]=1'b1;
    //     data_out[DECIMAL+27:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-27];
    //     // data_out={{(INTEGAR-29){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-28]};    
    // end else if(integ=='d29 && INTEGAR>=30)begin
    //     data_out[DECIMAL+29]=1'b1;
    //     data_out[DECIMAL+28:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-28];
    //     // data_out={{(INTEGAR-30){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-29]};    
    // end else if(integ=='d30 && INTEGAR>=31)begin
    //     data_out[DECIMAL+30]=1'b1;
    //     data_out[DECIMAL+29:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-29];
    //     // data_out={{(INTEGAR-31){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-30]};    
    // end else if(integ=='d31 && INTEGAR>=32)begin
    //     data_out[DECIMAL+31]=1'b1;
    //     data_out[DECIMAL+30:0]=decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-30];
    //     // data_out={{(INTEGAR-32){1'b0}},1'b1,decimal_2[DATA_WIDTH-1:DATA_WIDTH-1-DECIMAL-31]};    
//     end else begin
//         data_out='d0;
//     end
// end

always @(posedge clk,negedge rst_n)begin
    if(!rst_n)begin
        data_o<='d0;
    end else begin
        data_o<=data_out;
    end
end


endmodule