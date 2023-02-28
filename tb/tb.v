//use modelsim, run 150ns
//use modelsim, run 1ms
module tb;

reg clk;
reg rst;

/**********rst*********/
initial begin
    clk<='d1;
    rst<='d0;

    #30
    rst<='d1;
end
/*********clk*********/
always #10 clk=~clk;
/*********initial ROM**********/
initial begin
    // $readmemb("inst_data_ADD.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-addi.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-srai.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-slti.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-sltiu.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-ori.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-xori.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-srli.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-andi.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-sub.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-sll.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-slt.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-sltu.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-xor.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-sra.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-srl.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-or.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-and.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-beq.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-bne.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-blt.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-bge.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-bltu.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-jal.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-jalr.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-lui.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-auipc.txt",tb.open_risc_v_soc0.rom0.rom_mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-lb.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-lh.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-lw.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-lb.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-lbu.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-lhu.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-sb.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-sh.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    //$readmemh("E:/11111/zixue/easyCPU/code/tb/inst_txt/rv32ui-p-sw.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
    
    $readmemh("./generated/inst_data.txt",tb.open_risc_v_soc0.rom0.rom_mem.dual_ram_template0.mem);
end
/*********check result*********/
wire[31:0] x3=tb.open_risc_v_soc0.open_risc_v0.regs0.regs[3];
wire[31:0] x26=tb.open_risc_v_soc0.open_risc_v0.regs0.regs[26];
wire[31:0] x27=tb.open_risc_v_soc0.open_risc_v0.regs0.regs[27];

integer i;

initial begin
    // while(1) begin
    //     @(posedge clk);
    //     $display("*************************************************************************");
    //     $display("x27 register value is %d",tb.open_risc_v_soc0.open_risc_v0.regs0.regs[27]);
    //     $display("x28 register value is %d",tb.open_risc_v_soc0.open_risc_v0.regs0.regs[28]);
    //     $display("x29 register value is %d",tb.open_risc_v_soc0.open_risc_v0.regs0.regs[29]);
    // end
    
    wait(x26==32'd1);

    #200
    if(x27==32'd1)begin
        $display("############## PASS !!!!############");
    end else begin
        $display("############## FAIL !!!!############");
        $display("############ TESTnum %2d#############",x3);
        for(i=0;i<31;i=i+1) begin
            $display("x%2d register value is %d",i,tb.open_risc_v_soc0.open_risc_v0.regs0.regs[i]);
        end
    end

    $finish();

end


open_risc_v_soc #(
    .DATA_W         (   32      ),
    .REG_ADDR_W     (   5       ),
    .REG_D          (   32      ),
    .ROM_ADDR_W     (   12      ),
    .ROM_NUM        (   4096    ),
    .RAM_ADDR_W     (   12      ),
    .RAM_NUM        (   4096    )
)open_risc_v_soc0(
    .clk            (   clk     ),
    .rst            (   rst     )
);

endmodule