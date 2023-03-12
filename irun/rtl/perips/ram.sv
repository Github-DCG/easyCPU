 /*                                                                      
 Copyright 2020 Blue Liang, liangkangnan@163.com
                                                                         
 Licensed under the Apache License, Version 2.0 (the "License");         
 you may not use this file except in compliance with the License.        
 You may obtain a copy of the License at                                 
                                                                         
     http://www.apache.org/licenses/LICENSE-2.0                          
                                                                         
 Unless required by applicable law or agreed to in writing, software    
 distributed under the License is distributed on an "AS IS" BASIS,       
 WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 See the License for the specific language governing permissions and     
 limitations under the License.                                          
 */

`include "defines.sv"


module ram #(
    parameter DP = 4096
    )(
    input  wire        clk_i,
    input  wire        rst_ni,

    input  wire        req_i,
    input  wire        we_i,
    input  wire [ 3:0] be_i,
    input  wire [31:0] addr_i,
    input  wire [31:0] data_i,
    output wire        gnt_o,
    output wire        rvalid_o,
	output reg [31:0] data_o
    );

    reg rvalid_q;
    // wire[31:0] addr;

    // assign addr = {6'h0, addr_i[27:2]};
    assign gnt_o = req_i;

    always @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            rvalid_q <= 1'b0;
        end else begin
            rvalid_q <= req_i;
        end
    end

    assign rvalid_o = rvalid_q;

    // gen_ram #(
    //     .DP(DP),
    //     .DW(32),
    //     .MW(4),
    //     .AW(32)
    // ) u_gen_ram(
    //     .clk(clk_i),
    //     .addr_i(addr),
    //     .data_i(data_i),
    //     .sel_i(be_i),
    //     .we_i(we_i),
    //     .data_o(data_o)
    // );

reg [3:0]   csn;
reg [3:0]   oeb;
reg [3:0]   we;
reg [9:0]       addr       [3:0];
wire [31:0]     data_out   [3:0];

always @ (*) begin
    if(addr_i[31:12]=='d0)begin
        csn=4'b1110;
        oeb={4{we_i}};
        we={4{we_i}};
    end else if(addr_i[31:12]=='d1)begin
        csn=4'b1101;
        oeb={4{we_i}};
        we={4{we_i}};
    end else if(addr_i[31:12]=='d2)begin
        csn=4'b1011;
        oeb={4{we_i}};
        we={4{we_i}};
    end else if(addr_i[31:12]=='d3)begin
        csn=4'b0111;
        oeb={4{we_i}};
        we={4{we_i}};
    end else begin
        csn=4'b1111;
        oeb={4{we_i}};
        we={4{we_i}};
    end     
end

always @ (*) begin
    if(addr_i[31:12]=='d0)begin
        addr[0]=addr_i[11:2];
    end else if(addr_i[31:12]=='d1)begin
        addr[1]=addr_i[11:2];
    end else if(addr_i[31:12]=='d2)begin
        addr[2]=addr_i[11:2];
    end else if(addr_i[31:12]=='d3)begin
        addr[3]=addr_i[11:2];
    end        
end

wire[31:0] addr_i_r;
gen_en_dff #(32) addr_i_delay_ff(clk_i, rst_n, 1'b1, addr_i, addr_i_r);

always @ (*) begin
    if(addr_i_r[31:12]=='d0)begin
        data_o=data_out[0];
    end else if(addr_i_r[31:12]=='d1)begin
        data_o=data_out[1];
    end else if(addr_i_r[31:12]=='d2)begin
        data_o=data_out[2];
    end else if(addr_i_r[31:12]=='d3)begin
        data_o=data_out[3];
    end else begin
        data_o=`INST_NOP;
    end
end

genvar i;
generate 
    for (i=0; i<4; i=i+1) begin:n
        SRAM1KX32_CM8 u_SRAM1KX32_CM8 (
            .DI     ( data_i            ),
            .CLK    ( clk_i             ),
            .OEB    ( oeb[i]            ),
            .CEB    ( csn[i]            ),
            .WEB    ( {{8{~{we[i]&be_i[3]}}},{8{~{we[i]&be_i[2]}}},{8{~{we[i]&be_i[1]}}},{8{~{we[i]&be_i[0]}}}}       ),
            .DO     ( data_out[i]       ),
            .AD     ( addr[i]           ));
    end
endgenerate


endmodule
