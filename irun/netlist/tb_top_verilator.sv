 /*                                                                      
 Copyright 2021 Blue Liang, liangkangnan@163.com
                                                                         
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

// 二选一，都不选时表示测试用户自定义程序
// tests/isa测试
`define TEST_ISA                1
// tests/riscv-compliance测试
//`define TEST_RISCV_COMPLIANCE   1

module tb_top_verilator;
//  #(
//     ) (
//        input wire  clk_i,
//        input wire  rst_ni,
//        output wire dump_wave_en_o
//     );
    reg  clk_i;
    reg  rst_ni;

    always #10 clk_i = ~clk_i;     // 50MHz

    wire halted;

    integer r;

    // ISA、自定义程序测试
    wire[31:0] fail_num   = {u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][31] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][30] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][29] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][28] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][27] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][26] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][25] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][24] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][23] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][22] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][21] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][20] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][19] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][18] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][17] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][16] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][15] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][14] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][13] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][12] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][11] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][10] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][9] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][8] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][7] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][6] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][5] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][4] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][3] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][2] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][1] ,
                            u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[3][0] };
    // wire[31:0] sim_result = u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.sstatus_q;
    wire[31:0] x26 = {u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][31] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][30] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][29] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][28] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][27] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][26] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][25] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][24] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][23] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][22] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][21] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][20] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][19] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][18] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][17] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][16] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][15] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][14] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][13] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][12] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][11] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][10] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][9] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][8] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][7] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][6] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][5] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][4] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][3] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][2] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][1] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[26][0] };

    wire[31:0] x27 = {u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][31] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][30] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][29] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][28] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][27] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][26] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][25] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][24] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][23] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][22] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][21] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][20] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][19] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][18] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][17] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][16] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][15] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][14] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][13] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][12] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][11] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][10] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][9] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][8] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][7] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][6] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][5] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][4] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][3] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][2] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][1] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[27][0] };
    // wire sim_end          = sim_result[0];
    // wire sim_succ         = sim_result[1];
    // riscv compliance测试
    // wire[31:0] end_flag         = u_tinyriscv_soc_top.u_ram.n[0].u_SRAM1KX32_CM8.mem[4];
    // wire[31:0] begin_signature  = u_tinyriscv_soc_top.u_ram.n[0].u_SRAM1KX32_CM8.mem[2];
    // wire[31:0] end_signature    = u_tinyriscv_soc_top.u_ram.n[0].u_SRAM1KX32_CM8.mem[3];
    //*************************for debug*****************************/
        wire[31:0] x10_a0 = {u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][31] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][30] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][29] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][28] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][27] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][26] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][25] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][24] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][23] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][22] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][21] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][20] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][19] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][18] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][17] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][16] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][15] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][14] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][13] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][12] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][11] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][10] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][9] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][8] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][7] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][6] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][5] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][4] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][3] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][2] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][1] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][0] };

        wire[31:0] rom_data_o = {u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][31] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][30] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][29] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][28] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][27] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][26] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][25] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][24] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][23] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][22] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][21] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][20] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][19] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][18] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][17] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][16] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][15] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][14] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][13] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][12] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][11] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][10] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][9] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][8] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][7] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][6] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][5] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][4] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][3] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][2] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][1] ,
                        u_tinyriscv_soc_top.\u_tinyriscv_core/u_gpr_reg .\regs[10][0] };





    reg [31:0] rom_mem [`ROM_DEPTH-1:0];
    initial begin: load_prog
        // automatic logic [1023:0] firmware;
        // if($value$plusargs("firmware=%s", firmware)) begin
        //     $display("[TESTBENCH] %t: loading firmware %0s ...",
        //              $time, firmware);
        //     $readmemh (firmware, u_tinyriscv_soc_top.u_rom.u_gen_ram.ram);
        // end else begin
        //     $display("No firmware specified");
        // end

        //$readmemh ("inst.data", u_tinyriscv_soc_top.u_rom.u_gen_ram.ram);
    /***************************change isa case******************************/
 $readmemh ("./testcase/isa/rv32ui-p-add.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-addi.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-and.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-andi.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-auipc.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-beq.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-bge.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-bgeu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-blt.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-bltu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-bne.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-fence_i.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-jal.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-jalr.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-lb.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-lbu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-lh.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-lhu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-lui.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-lw.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-or.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-ori.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-sb.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-sh.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-simple.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-sll.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-slli.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-slt.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-slti.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-sltiu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-sltu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-sra.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-srai.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-srl.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-srli.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-sub.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-sw.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-xor.data", rom_mem);
// $readmemh ("./testcase/isa/rv32ui-p-xori.data", rom_mem);
// $readmemh ("./testcase/isa/rv32um-p-div.data", rom_mem);
// $readmemh ("./testcase/isa/rv32um-p-divu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32um-p-mul.data", rom_mem);
// $readmemh ("./testcase/isa/rv32um-p-mulh.data", rom_mem);
// $readmemh ("./testcase/isa/rv32um-p-mulhsu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32um-p-mulhu.data", rom_mem);
// $readmemh ("./testcase/isa/rv32um-p-rem.data", rom_mem);
// $readmemh ("./testcase/isa/rv32um-p-remu.data", rom_mem);
    /***************************change example case******************************/
//$readmemh ("./testcase/example/coremark.data", rom_mem);
// $readmemh ("./testcase/example/freertos.data", rom_mem);
// $readmemh ("./testcase/example/gpio.data", rom_mem);
// $readmemh ("./testcase/example/simple.data", rom_mem);
// $readmemh ("./testcase/example/timer_int.data", rom_mem);
// $readmemh ("./testcase/example/uart_rx.data", rom_mem);
// $readmemh ("./testcase/example/uart_tx.data", rom_mem);


    /********************************************************************/
        for (integer i=0;i<`ROM_DEPTH;i=i+1) begin
            if(i/1024==0) begin
                u_tinyriscv_soc_top.\u_rom/n[0].u_SRAM1KX32_CM8 .mem[i%1024] = rom_mem[i];
                $display("ROM addr: %d , ROM.mem : %h vs rom_mem: %h ", i,u_tinyriscv_soc_top.\u_rom/n[0].u_SRAM1KX32_CM8 .mem[i%1024],rom_mem[i]);
            end else if(i/1024==1) begin
                u_tinyriscv_soc_top.\u_rom/n[1].u_SRAM1KX32_CM8 .mem[i%1024] = rom_mem[i];
                $display("ROM addr: %d , ROM.mem : %h vs rom_mem: %h ", i,u_tinyriscv_soc_top.\u_rom/n[1].u_SRAM1KX32_CM8 .mem[i%1024],rom_mem[i]);
            end else if(i/1024==2) begin
                u_tinyriscv_soc_top.\u_rom/n[2].u_SRAM1KX32_CM8 .mem[i%1024] = rom_mem[i];
                $display("ROM addr: %d , ROM.mem : %h vs rom_mem: %h ", i,u_tinyriscv_soc_top.\u_rom/n[2].u_SRAM1KX32_CM8 .mem[i%1024],rom_mem[i]);
            end else if(i/1024==3) begin
                u_tinyriscv_soc_top.\u_rom/n[3].u_SRAM1KX32_CM8 .mem[i%1024] = rom_mem[i];
                $display("ROM addr: %d , ROM.mem : %h vs rom_mem: %h ", i,u_tinyriscv_soc_top.\u_rom/n[3].u_SRAM1KX32_CM8 .mem[i%1024],rom_mem[i]);
            end else if(i/1024==4) begin
                u_tinyriscv_soc_top.\u_rom/n[4].u_SRAM1KX32_CM8 .mem[i%1024] = rom_mem[i];
                $display("ROM addr: %d , ROM.mem : %h vs rom_mem: %h ", i,u_tinyriscv_soc_top.\u_rom/n[4].u_SRAM1KX32_CM8 .mem[i%1024],rom_mem[i]);
            end else if(i/1024==5) begin
                u_tinyriscv_soc_top.\u_rom/n[5].u_SRAM1KX32_CM8 .mem[i%1024] = rom_mem[i];
                $display("ROM addr: %d , ROM.mem : %h vs rom_mem: %h ", i,u_tinyriscv_soc_top.\u_rom/n[5].u_SRAM1KX32_CM8 .mem[i%1024],rom_mem[i]);
            end else if(i/1024==6) begin
                u_tinyriscv_soc_top.\u_rom/n[6].u_SRAM1KX32_CM8 .mem[i%1024] = rom_mem[i];
                $display("ROM addr: %d , ROM.mem : %h vs rom_mem: %h ", i,u_tinyriscv_soc_top.\u_rom/n[6].u_SRAM1KX32_CM8 .mem[i%1024],rom_mem[i]);
            end else if(i/1024==7) begin
                u_tinyriscv_soc_top.\u_rom/n[7].u_SRAM1KX32_CM8 .mem[i%1024] = rom_mem[i];
                $display("ROM addr: %d , ROM.mem : %h vs rom_mem: %h ", i,u_tinyriscv_soc_top.\u_rom/n[7].u_SRAM1KX32_CM8 .mem[i%1024],rom_mem[i]);
            end
        end
    end

    initial begin
        clk_i = 0;
        rst_ni = 1'b0;
        $display("test running...");
        #100
        rst_ni = 1'b0;
        #100
        rst_ni = 1'b1;

        wait(x26 == 32'b1)   // wait sim end, when x26 == 1
        #100
        if (x27 == 32'b1) begin
            $display("~~~~~~~~~~~~~~~~~~~ TEST_PASS ~~~~~~~~~~~~~~~~~~~");
            $display("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
            $display("~~~~~~~~~ #####     ##     ####    #### ~~~~~~~~~");
            $display("~~~~~~~~~ #    #   #  #   #       #     ~~~~~~~~~");
            $display("~~~~~~~~~ #    #  #    #   ####    #### ~~~~~~~~~");
            $display("~~~~~~~~~ #####   ######       #       #~~~~~~~~~");
            $display("~~~~~~~~~ #       #    #  #    #  #    #~~~~~~~~~");
            $display("~~~~~~~~~ #       #    #   ####    #### ~~~~~~~~~");
            $display("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
        end else begin
            $display("~~~~~~~~~~~~~~~~~~~ TEST_FAIL ~~~~~~~~~~~~~~~~~~~~");
            $display("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
            $display("~~~~~~~~~~######    ##       #    #     ~~~~~~~~~~");
            $display("~~~~~~~~~~#        #  #      #    #     ~~~~~~~~~~");
            $display("~~~~~~~~~~#####   #    #     #    #     ~~~~~~~~~~");
            $display("~~~~~~~~~~#       ######     #    #     ~~~~~~~~~~");
            $display("~~~~~~~~~~#       #    #     #    #     ~~~~~~~~~~");
            $display("~~~~~~~~~~#       #    #     #    ######~~~~~~~~~~");
            $display("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
            $display("fail testnum = %2d", fail_num);
            // for (r = 0; r < 32; r = r + 1)
            //     $display("x%2d = 0x%x", r, u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.regs[r]);
        end
        $finish;
    end

    // integer r;
    // reg sim_end_q;
    // reg[31:0] end_flag_q;

    // always @(posedge clk_i or negedge rst_ni) begin
    //     if (!rst_ni) begin
    //         sim_end_q <= 1'b0;
    //         end_flag_q <= 32'h0;
    //     end else begin
    //         sim_end_q <= sim_end;
    //         end_flag_q <= end_flag;
    //         `ifdef TEST_RISCV_COMPLIANCE
    //             if ((!end_flag_q) && (end_flag == 32'h1)) begin
    //                 if (end_flag == 32'h1) begin
    //                     for (r = begin_signature; r < end_signature; r = r + 4) begin
    //                         $display("%x", u_tinyriscv_soc_top.u_rom.u_gen_ram.ram[r[31:2]]);
    //                     end
    //                     $finish;
    //                 end
    //             end
    //         `else
    //             if (sim_end && (!sim_end_q)) begin
    //                 if (sim_end == 1'b1) begin
    //                     if (sim_succ == 1'b1) begin
    //                         $display("~~~~~~~~~~~~~~~~~~~ TEST_PASS ~~~~~~~~~~~~~~~~~~~");
    //                         $display("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
    //                         $display("~~~~~~~~~ #####     ##     ####    #### ~~~~~~~~~");
    //                         $display("~~~~~~~~~ #    #   #  #   #       #     ~~~~~~~~~");
    //                         $display("~~~~~~~~~ #    #  #    #   ####    #### ~~~~~~~~~");
    //                         $display("~~~~~~~~~ #####   ######       #       #~~~~~~~~~");
    //                         $display("~~~~~~~~~ #       #    #  #    #  #    #~~~~~~~~~");
    //                         $display("~~~~~~~~~ #       #    #   ####    #### ~~~~~~~~~");
    //                         $display("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
    //                     end else begin
    //                         $display("~~~~~~~~~~~~~~~~~~~ TEST_FAIL ~~~~~~~~~~~~~~~~~~~~");
    //                         $display("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
    //                         $display("~~~~~~~~~~######    ##       #    #     ~~~~~~~~~~");
    //                         $display("~~~~~~~~~~#        #  #      #    #     ~~~~~~~~~~");
    //                         $display("~~~~~~~~~~#####   #    #     #    #     ~~~~~~~~~~");
    //                         $display("~~~~~~~~~~#       ######     #    #     ~~~~~~~~~~");
    //                         $display("~~~~~~~~~~#       #    #     #    #     ~~~~~~~~~~");
    //                         $display("~~~~~~~~~~#       #    #     #    ######~~~~~~~~~~");
    //                         $display("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~");
    //                         `ifdef TEST_ISA
    //                         $display("fail testnum = %2d", fail_num);
    //                         `endif
    //                     end
    //                 end
    //             end
    //         `endif
    //     end
    // end

    wire           sim_jtag_tck=1'b0;
    wire           sim_jtag_tms=1'b0;
    wire           sim_jtag_tdi=1'b0;
    // wire           sim_jtag_trstn;
    wire           sim_jtag_tdo;
    // wire [31:0]    sim_jtag_exit;

    tinyriscv_soc_top #(
        // .TRACE_ENABLE(1'b1)
    ) u_tinyriscv_soc_top (
        .clk           (clk_i),
        .rst_ext_ni    (rst_ni),
        // .dump_wave_en_o(dump_wave_en_o),
        .halted_ind_pin(halted),
        .jtag_TCK_pin  (sim_jtag_tck),
        .jtag_TMS_pin  (sim_jtag_tms),
        .jtag_TDI_pin  (sim_jtag_tdi),
        .jtag_TDO_pin  (sim_jtag_tdo)
    );

    // sim_jtag #(
    //     .TICK_DELAY(10),
    //     .PORT(9999)
    // ) u_sim_jtag (
    //     .clock                ( clk_i                ),
    //     .reset                ( ~rst_ni              ),
    //     .enable               ( 1'b1                 ),
    //     .init_done            ( rst_ni               ),
    //     .jtag_TCK             ( sim_jtag_tck         ),
    //     .jtag_TMS             ( sim_jtag_tms         ),
    //     .jtag_TDI             ( sim_jtag_tdi         ),
    //     .jtag_TRSTn           ( sim_jtag_trstn       ),
    //     .jtag_TDO_data        ( sim_jtag_tdo         ),
    //     .jtag_TDO_driven      ( 1'b1                 ),
    //     .exit                 ( sim_jtag_exit        )
    // );

    // always @ (*) begin
    //     if (sim_jtag_exit) begin
    //         $display("jtag exit...");
    //         $finish(2);
    //     end
    // end

    // // 默认不显示寄存器值
    // wire display_regs = 1'b0;

    // wire write_gpr_reg = u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.we_i;
    // wire[4:0] write_gpr_addr = u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.waddr_i;

    // wire write_csr_reg = u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.exu_we_i;
    // wire[31:0] write_csr_addr = u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.exu_waddr_i;

    // always @ (posedge clk_i) begin
    //     if (halted && write_gpr_reg && display_regs && (write_gpr_addr == 5'd31)) begin
    //         $display("\n");
    //         $display("ra = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.ra);
    //         $display("sp = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.sp);
    //         $display("gp = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.gp);
    //         $display("tp = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.tp);
    //         $display("t0 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.t0);
    //         $display("t1 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.t1);
    //         $display("t2 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.t2);
    //         $display("s0 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s0);
    //         $display("fp = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.fp);
    //         $display("s1 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s1);
    //         $display("a0 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.a0);
    //         $display("a1 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.a1);
    //         $display("a2 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.a2);
    //         $display("a3 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.a3);
    //         $display("a4 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.a4);
    //         $display("a5 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.a5);
    //         $display("a6 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.a6);
    //         $display("a7 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.a7);
    //         $display("s2 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s2);
    //         $display("s3 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s3);
    //         $display("s4 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s4);
    //         $display("s5 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s5);
    //         $display("s6 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s6);
    //         $display("s7 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s7);
    //         $display("s8 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s8);
    //         $display("s9 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s9);
    //         $display("s10 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s10);
    //         $display("s11 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.s11);
    //         $display("t3 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.t3);
    //         $display("t4 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.t4);
    //         $display("t5 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.t5);
    //         $display("t6 = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_gpr_reg.t6);
    //     end else if (halted && write_csr_reg && display_regs && (write_csr_addr[11:0] == 12'hc00)) begin
    //         $display("\n");
    //         $display("misa = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.misa);
    //         $display("cycle = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.cycle[31:0]);
    //         $display("cycleh = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.cycle[63:32]);
    //         $display("mtvec = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.mtvec);
    //         $display("mstatus = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.mstatus);
    //         $display("mepc = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.mepc);
    //         $display("mie = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.mie);
    //         $display("dpc = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.dpc);
    //         $display("dcsr = 0x%x", u_tinyriscv_soc_top.u_tinyriscv_core.u_csr_reg.dcsr);
    //     end
    // end

endmodule // tb_top_verilator
