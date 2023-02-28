module open_risc_v #(
    parameter DATA_W=32,
    parameter REG_ADDR_W=5,
    parameter REG_D=32
)(
    input   wire    clk,
    input   wire    rst,
    //pc to ROM
    output  wire[DATA_W-1:0]    pc_rom_addr_pc_o,
    //ROM to if_id
    input   wire[DATA_W-1:0]    rom_inst_i,
    //read RAM
    output  wire                mem_rd_ren_o,
    output  wire[DATA_W-1:0]    mem_rd_addr_o,
    input   wire[DATA_W-1:0]    mem_rd_data_i,
    //write RAM
    output  wire[3:0]           mem_wr_sel_o,
    output  wire[DATA_W-1:0]    mem_wr_addr_o,   
    output  wire[DATA_W-1:0]    mem_wr_data_o
);

//from if_id to id
wire[DATA_W-1:0]        if_id_inst_addr_o;
wire[DATA_W-1:0]        if_id_inst_o;
//id to regs
wire[REG_ADDR_W-1:0]    id_rs1_addr_o;
wire[REG_ADDR_W-1:0]    id_rs2_addr_o;
//regs to id
wire[DATA_W-1:0]        regs_reg1_rdata_o;
wire[DATA_W-1:0]        regs_reg2_rdata_o;
//id to id_ex   
wire[DATA_W-1:0]        id_inst_addr_o;
wire[DATA_W-1:0]        id_inst_o;
wire[DATA_W-1:0]        id_op1_o; 
wire[DATA_W-1:0]        id_op2_o;
wire[REG_ADDR_W-1:0]    id_rd_addr_o; 
wire                    id_reg_wen;
//id_ex to ex   
wire[DATA_W-1:0]        id_ex_inst_addr_o;
wire[DATA_W-1:0]        id_ex_inst_o;
wire[DATA_W-1:0]        id_ex_op1_o; 
wire[DATA_W-1:0]        id_ex_op2_o;
wire[REG_ADDR_W-1:0]    id_ex_rd_addr_o; 
wire                    id_ex_reg_wen;
wire[DATA_W-1:0]        mem_rd_addr_id_ex_o;
//ex to regs    
wire[REG_ADDR_W-1:0]    ex_rd_addr_o;
wire[DATA_W-1:0]        ex_rd_data_o;
wire                    ex_rd_wen_;
//ex to ctrl
wire[DATA_W-1:0]        ex_jump_addr_o;
wire                    ex_jump_en_o;
wire                    ex_hold_flag_o;
//ctrl to pc_rom
wire[DATA_W-1:0]        ctrl_jump_addr_o;
wire                    ctrl_jump_en_o;
//ctrl to id_ex/if_id (because comb logic, change quick) for NOP
wire                    ctrl_hold_flag_o;

pc_rom #(
    .DATA_W         (   DATA_W          )
)pc_rom0(
    .clk            (   clk             ),
    .rst            (   rst             ),
    //pc to rom/if_id
    .pc_o           (   pc_rom_addr_pc_o),
    //from ctrl
    .jump_addr_i    (   ctrl_jump_addr_o),
    .jump_en_i      (   ctrl_jump_en_o  )
);

if_id #(  
    .DATA_W         (   DATA_W          )
)if_id0(
    .clk            (   clk             ),
    .rst            (   rst             ),
    //from pc
    .inst_addr_i    (   pc_rom_addr_pc_o),
    //from rom
    .inst_i         (   rom_inst_i      ),
    //to id
    .inst_addr_o    (   if_id_inst_addr_o),
    .inst_o         (   if_id_inst_o    ),
    //from ctrl
    .hold_flag_i    (   ctrl_hold_flag_o)
);

id #(
    .DATA_W         (   DATA_W          ),
    .REG_ADDR_W     (   REG_ADDR_W      )
)id0(
    //from if_id
    .inst_addr_i    (   if_id_inst_addr_o),
    .inst_i         (   if_id_inst_o    ),
    //to reg
    .rs1_addr_o     (   id_rs1_addr_o   ),
    .rs2_addr_o     (   id_rs2_addr_o   ),
    //from reg
    .rs1_data_i     (   regs_reg1_rdata_o),
    .rs2_data_i     (   regs_reg2_rdata_o),
    //to id_ex
    .inst_addr_o    (   id_inst_addr_o  ),
    .inst_o         (   id_inst_o       ),
    .op1_o          (   id_op1_o        ),  
    .op2_o          (   id_op2_o        ),
    .rd_addr_o      (   id_rd_addr_o    ), 
    .reg_wen        (   id_reg_wen      ),
    //to RAM(mem) and id_ex
    .mem_rd_ren_o   (   mem_rd_ren_o    ),
    .mem_rd_addr_o  (   mem_rd_addr_o   )
);

regs #(
    .DATA_W         (   DATA_W          ),
    .REG_ADDR_W     (   REG_ADDR_W      ),
    .REG_D          (   REG_D           )
)regs0(
    .clk            (   clk             ),
    .rst            (   rst             ),
    //from id
    .reg1_raddr_i   (   id_rs1_addr_o   ),
    .reg2_raddr_i   (   id_rs2_addr_o   ),
    //to id
    .reg1_rdata_o   (   regs_reg1_rdata_o),
    .reg2_rdata_o   (   regs_reg2_rdata_o),
    //from ex
    .reg_waddr_i    (   ex_rd_addr_o    ),
    .reg_wdata_i    (   ex_rd_data_o    ),
    .reg_wen        (   ex_rd_wen_      )
);

id_ex #(
    .DATA_W         (   DATA_W          ),
    .REG_ADDR_W     (   REG_ADDR_W      )
)id_ex0(
    .clk            (   clk             ),
    .rst            (   rst             ),
    //from id
    .inst_addr_i    (   id_inst_addr_o  ),
    .inst_i         (   id_inst_o       ),
    .op1_i          (   id_op1_o        ),  
    .op2_i          (   id_op2_o        ),
    .rd_addr_i      (   id_rd_addr_o    ), 
    .reg_wen_i      (   id_reg_wen      ),
    .mem_rd_addr_i  (   mem_rd_addr_o   ),
    //to ex
    .inst_addr_o    (   id_ex_inst_addr_o),
    .inst_o         (   id_ex_inst_o     ),
    .op1_o          (   id_ex_op1_o      ),  
    .op2_o          (   id_ex_op2_o      ),
    .rd_addr_o      (   id_ex_rd_addr_o  ),
    .reg_wen_o      (   id_ex_reg_wen    ),
    .mem_rd_addr_o  (   mem_rd_addr_id_ex_o),
    //from ctrl
    .hold_flag_i    (   ctrl_hold_flag_o ) 
);

ex #(
    .DATA_W         (   DATA_W          ),
    .REG_ADDR_W     (   REG_ADDR_W      )
)ex0(
    .clk            (   clk             ),
    .rst            (   rst             ),
    //from id_ex
    .inst_addr_i    (   id_ex_inst_addr_o),
    .inst_i         (   id_ex_inst_o     ),
    .op1_i          (   id_ex_op1_o      ),  
    .op2_i          (   id_ex_op2_o      ),
    .rd_addr_i      (   id_ex_rd_addr_o  ), 
    .reg_wen_i      (   id_ex_reg_wen    ),
    //to reg
    .rd_addr_o      (   ex_rd_addr_o    ),
    .rd_data_o      (   ex_rd_data_o    ),
    .rd_wen_o       (   ex_rd_wen_      ),
    //to ctrl
    .jump_addr_o    (   ex_jump_addr_o  ),
    .jump_en_o      (   ex_jump_en_o    ),
    .hold_flag_o    (   ex_hold_flag_o  ),
    //read from RAM(mem)
    .mem_rd_data_i  (   mem_rd_data_i   ),
    //send from id_ex
    .mem_rd_addr_i  (   mem_rd_addr_id_ex_o),
    //write to RAM(mem)
    .mem_wr_sel_o   (   mem_wr_sel_o    ),
    .mem_wr_addr_o  (   mem_wr_addr_o   ),
    .mem_wr_data_o  (   mem_wr_data_o   )
);

ctrl #(
    .DATA_W(DATA_W)
)ctrl0(
    //from ex
    .jump_addr_i    (   ex_jump_addr_o  ),
    .jump_en_i      (   ex_jump_en_o    ),
    .hold_flag_ex_i (   ex_hold_flag_o  ),
    //to 
    .jump_addr_o    (   ctrl_jump_addr_o),
    .jump_en_o      (   ctrl_jump_en_o  ),
    .hold_flag_o    (   ctrl_hold_flag_o)
);


endmodule