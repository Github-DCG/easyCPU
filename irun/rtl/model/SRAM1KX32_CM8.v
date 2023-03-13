
//`timescale 1ns/1fs 

`define numAddr 10
`define numOut 32
`define numWeb 32
`define wordDepth 1024


`define mintimestep #0.01

`celldefine
module SRAM1KX32_CM8 (
	DI,
	CLK,
	OEB,
	CEB,
	WEB,
	DO,
	AD
);

   parameter  maskx   = {`numWeb{1'bx}};
   parameter  wordx   = {`numOut{1'bx}};
   parameter  addrx   = {`numAddr{1'bx}};
   parameter  wp_size = 1;

   //
   output [`numOut-1:0] DO;
   input CLK;
   input CEB;
   input [`numWeb-1:0] WEB;
   input [`numAddr-1:0] AD;
   input [`numOut-1:0] DI;
   input OEB;

   //   
   reg [`numOut-1:0]   mem [`wordDepth-1:0];

   reg			        NOT_CEB;

   reg			        NOT_WEB31;
   reg			        NOT_WEB30;
   reg			        NOT_WEB29;
   reg			        NOT_WEB28;
   reg			        NOT_WEB27;
   reg			        NOT_WEB26;
   reg			        NOT_WEB25;
   reg			        NOT_WEB24;
   reg			        NOT_WEB23;
   reg			        NOT_WEB22;
   reg			        NOT_WEB21;
   reg			        NOT_WEB20;
   reg			        NOT_WEB19;
   reg			        NOT_WEB18;
   reg			        NOT_WEB17;
   reg			        NOT_WEB16;
   reg			        NOT_WEB15;
   reg			        NOT_WEB14;
   reg			        NOT_WEB13;
   reg			        NOT_WEB12;
   reg			        NOT_WEB11;
   reg			        NOT_WEB10;
   reg			        NOT_WEB9;
   reg			        NOT_WEB8;
   reg			        NOT_WEB7;
   reg			        NOT_WEB6;
   reg			        NOT_WEB5;
   reg			        NOT_WEB4;
   reg			        NOT_WEB3;
   reg			        NOT_WEB2;
   reg			        NOT_WEB1;
   reg			        NOT_WEB0;
   reg [`numWeb-1:0]    NOT_WEB;

   reg			        NOT_AD9;
   reg			        NOT_AD8;
   reg			        NOT_AD7;
   reg			        NOT_AD6;
   reg			        NOT_AD5;
   reg			        NOT_AD4;
   reg			        NOT_AD3;
   reg			        NOT_AD2;
   reg			        NOT_AD1;
   reg			        NOT_AD0;
   reg [`numAddr-1:0]   NOT_AD;

   reg			        NOT_DI31;
   reg			        NOT_DI30;
   reg			        NOT_DI29;
   reg			        NOT_DI28;
   reg			        NOT_DI27;
   reg			        NOT_DI26;
   reg			        NOT_DI25;
   reg			        NOT_DI24;
   reg			        NOT_DI23;
   reg			        NOT_DI22;
   reg			        NOT_DI21;
   reg			        NOT_DI20;
   reg			        NOT_DI19;
   reg			        NOT_DI18;
   reg			        NOT_DI17;
   reg			        NOT_DI16;
   reg			        NOT_DI15;
   reg			        NOT_DI14;
   reg			        NOT_DI13;
   reg			        NOT_DI12;
   reg			        NOT_DI11;
   reg			        NOT_DI10;
   reg			        NOT_DI9;
   reg			        NOT_DI8;
   reg			        NOT_DI7;
   reg			        NOT_DI6;
   reg			        NOT_DI5;
   reg			        NOT_DI4;
   reg			        NOT_DI3;
   reg			        NOT_DI2;
   reg			        NOT_DI1;
   reg			        NOT_DI0;
   reg [`numOut-1:0]    NOT_DI;

   reg			        NOT_CLK_PER;
   reg			        NOT_CLK_MINH;
   reg			        NOT_CLK_MINL;

   reg			        LAST_NOT_CEB;
   reg [`numWeb-1:0]	LAST_NOT_WEB;
   reg [`numAddr-1:0]	LAST_NOT_AD;
   reg [`numOut-1:0]	LAST_NOT_DI;
   reg			        LAST_NOT_CLK_PER;
   reg			        LAST_NOT_CLK_MINH;
   reg			        LAST_NOT_CLK_MINL;

   //
   wire [`numOut-1:0]   _DO;
   wire			        _OEBi;
   wire [`numAddr-1:0]  _AD;
   wire			        _CLK;
   wire			        _CEB;
   wire			        _OEB;
   wire [`numWeb-1:0]   _WEB;

   wire [`numOut-1:0]   _DI;
   wire                 re_flag;

   wire                 re_data_flag31;
   wire                 re_data_flag30;
   wire                 re_data_flag29;
   wire                 re_data_flag28;
   wire                 re_data_flag27;
   wire                 re_data_flag26;
   wire                 re_data_flag25;
   wire                 re_data_flag24;
   wire                 re_data_flag23;
   wire                 re_data_flag22;
   wire                 re_data_flag21;
   wire                 re_data_flag20;
   wire                 re_data_flag19;
   wire                 re_data_flag18;
   wire                 re_data_flag17;
   wire                 re_data_flag16;
   wire                 re_data_flag15;
   wire                 re_data_flag14;
   wire                 re_data_flag13;
   wire                 re_data_flag12;
   wire                 re_data_flag11;
   wire                 re_data_flag10;
   wire                 re_data_flag9;
   wire                 re_data_flag8;
   wire                 re_data_flag7;
   wire                 re_data_flag6;
   wire                 re_data_flag5;
   wire                 re_data_flag4;
   wire                 re_data_flag3;
   wire                 re_data_flag2;
   wire                 re_data_flag1;
   wire                 re_data_flag0;

   //
   reg			        LATCHED_CEB;
   reg [`numWeb-1:0]    LATCHED_WEB;
   reg [`numAddr-1:0]	LATCHED_AD;
   reg [`numOut-1:0]	LATCHED_DI;

   reg			        CEBi;
   reg [`numWeb-1:0]    WEBi;
   reg [`numAddr-1:0]   ADi;

   reg [`numOut-1:0]	DIi;
   reg [`numOut-1:0]    DOi;
   reg [`numOut-1:0]    LAST_DOi;

   reg			        LAST_CLK;

   reg [`numOut-1:0]    dummy;
   integer mask_section ;
   integer lsb, msb  ;

   //
   task update_notifier_buses;
   begin
      NOT_AD = {
               NOT_AD9,
               NOT_AD8,
               NOT_AD7,
               NOT_AD6,
               NOT_AD5,
               NOT_AD4,
               NOT_AD3,
               NOT_AD2,
               NOT_AD1,
               NOT_AD0};

      NOT_DI = {
               NOT_DI31,
               NOT_DI30,
               NOT_DI29,
               NOT_DI28,
               NOT_DI27,
               NOT_DI26,
               NOT_DI25,
               NOT_DI24,
               NOT_DI23,
               NOT_DI22,
               NOT_DI21,
               NOT_DI20,
               NOT_DI19,
               NOT_DI18,
               NOT_DI17,
               NOT_DI16,
               NOT_DI15,
               NOT_DI14,
               NOT_DI13,
               NOT_DI12,
               NOT_DI11,
               NOT_DI10,
               NOT_DI9,
               NOT_DI8,
               NOT_DI7,
               NOT_DI6,
               NOT_DI5,
               NOT_DI4,
               NOT_DI3,
               NOT_DI2,
               NOT_DI1,
               NOT_DI0};

      NOT_WEB = {
               NOT_WEB31,
               NOT_WEB30,
               NOT_WEB29,
               NOT_WEB28,
               NOT_WEB27,
               NOT_WEB26,
               NOT_WEB25,
               NOT_WEB24,
               NOT_WEB23,
               NOT_WEB22,
               NOT_WEB21,
               NOT_WEB20,
               NOT_WEB19,
               NOT_WEB18,
               NOT_WEB17,
               NOT_WEB16,
               NOT_WEB15,
               NOT_WEB14,
               NOT_WEB13,
               NOT_WEB12,
               NOT_WEB11,
               NOT_WEB10,
               NOT_WEB9,
               NOT_WEB8,
               NOT_WEB7,
               NOT_WEB6,
               NOT_WEB5,
               NOT_WEB4,
               NOT_WEB3,
               NOT_WEB2,
               NOT_WEB1,
               NOT_WEB0};
   end
   endtask

   //
   task update_last_notifiers;
   begin
      LAST_NOT_AD = NOT_AD;
      LAST_NOT_DI = NOT_DI;
      LAST_NOT_WEB = NOT_WEB;
      LAST_NOT_CEB = NOT_CEB;
      LAST_NOT_CLK_PER  = NOT_CLK_PER;
      LAST_NOT_CLK_MINH = NOT_CLK_MINH;
      LAST_NOT_CLK_MINL = NOT_CLK_MINL;
   end
   endtask

   //
   task latch_inputs;
   begin
      LATCHED_AD  = _AD;
      LATCHED_DI  = _DI;
      LATCHED_WEB = _WEB;
      LATCHED_CEB = _CEB;
      LAST_DOi    = DOi;
   end
   endtask

   //
   task update_logic;
   begin
      CEBi = LATCHED_CEB;
      WEBi = LATCHED_WEB;
      ADi  = LATCHED_AD;
      DIi  = LATCHED_DI;
   end
   endtask

   //
   task x_inputs;
      integer n;
   begin
      for (n = 0; n < `numAddr; n = n + 1)
	  begin
	      LATCHED_AD[n] = (NOT_AD[n] !== LAST_NOT_AD[n]) ? 1'bx : LATCHED_AD[n];
	  end

      for (n = 0; n < `numOut; n = n + 1)
	  begin
	      LATCHED_DI[n] = (NOT_DI[n] !== LAST_NOT_DI[n]) ? 1'bx : LATCHED_DI[n];
	  end

      for (n = 0; n < `numWeb; n = n + 1)
	  begin
	      LATCHED_WEB[n] = (NOT_WEB[n] !== LAST_NOT_WEB[n]) ? 1'bx : LATCHED_WEB[n];
      end

      LATCHED_CEB = (NOT_CEB !== LAST_NOT_CEB) ? 1'bx : LATCHED_CEB;
   end
   endtask

   //
   function valid_address;
      input [`numAddr-1:0] a;
   begin
      valid_address = (^(a) !== 1'bx);
   end
   endfunction

   //
   task read_mem;
      input r_wb;
      input xflag;
      integer i ;
   begin
      if (r_wb)
	  begin
	     if (valid_address(ADi))
	     begin
              dummy = mem[ADi] ;
              for (i=lsb; i<=msb; i=i+1) DOi[i] = dummy[i];
	     end
	     else
	     begin
              for (i=lsb; i<=msb; i=i+1) DOi[i] = 1'bx;
	     end
	  end
      else
	  begin
	     if (xflag)
	     begin
              for (i=lsb; i<=msb; i=i+1) DOi[i] = 1'bx;
	     end
	     else
	     begin
              for (i=lsb; i<=msb; i=i+1) DOi[i] = dummy[i];
	     end
	 end
   end
   endtask

   //
   task write_mem;
      input [`numAddr-1:0] a;
      input [`numOut-1:0] d;
      integer i;
   begin
      casez({valid_address(a)})
	     1'b0: 
		 begin
			  x_mem;
           	  for (i=lsb; i<=msb; i=i+1)  dummy[i] = d[i];
		 end
         1'b1 :
		 begin
		      dummy = mem[a];
              for (i=lsb; i<=msb; i=i+1)  dummy[i] = d[i];
              mem[a] = dummy;
         end
      endcase
   end
   endtask

   //
   task write_mem_x;
      input [`numAddr-1:0] a;
      integer i;
   begin
      casez({valid_address(a)})
	     1'b0: 
		 begin
		  	  x_mem;
              for (i=lsb; i<=msb; i=i+1)  dummy[i] = 1'bx;
		 end
         1'b1 :
		 begin
		      dummy = mem[a];
              for (i=lsb; i<=msb; i=i+1)  dummy[i] = 1'bx;
              mem[a] = dummy;
         end
      endcase
   end
   endtask

   //
   task x_mem;
      integer n;
   begin
      for (n=0; n<`wordDepth; n=n+1) mem[n] = wordx;
   end
   endtask

   //
   task mem_cycle;
   begin
      for (mask_section = 0; mask_section < `numWeb; mask_section = mask_section + 1)
      begin
          lsb = (mask_section)*(wp_size) ;
          msb = `numOut <= (lsb+wp_size-1) ? (`numOut-1) : (lsb+wp_size-1) ;
		  
          casez({WEBi[mask_section],CEBi})
	         2'b10: 
			 begin
	             read_mem(1,0);
	         end
	         2'b00: 
			 begin
	             write_mem(ADi,DIi);
	             read_mem(0,0);
	         end
	         2'b?1: ;
	         2'b1x: 
			 begin
	             read_mem(0,1);
	         end
	         2'bx0: begin
	             write_mem_x(ADi);
	             read_mem(0,1);
	         end
	         2'b0x,
	         2'bxx: 
			 begin
	             write_mem_x(ADi);
	             read_mem(0,1);
	         end
          endcase
      end  // end for
   end
   endtask
      
   //
   task process_violations;
   begin
      if ((NOT_CLK_PER  !== LAST_NOT_CLK_PER) ||
	      (NOT_CLK_MINH !== LAST_NOT_CLK_MINH) ||
	      (NOT_CLK_MINL !== LAST_NOT_CLK_MINL))
	  begin
	     if (CEBi !== 1'b1)
         begin
		     x_mem;
		     DOi = wordx ;
	     end
	  end
      else
	  begin
	     update_notifier_buses;
	     x_inputs;
	     update_logic;
	     mem_cycle;
	  end
      update_last_notifiers;
   end
   endtask

   //
   bufif0 (DO[31], _DO[31], _OEBi);
   buf (_DI[31], DI[31]);
   bufif0 (DO[30], _DO[30], _OEBi);
   buf (_DI[30], DI[30]);
   bufif0 (DO[29], _DO[29], _OEBi);
   buf (_DI[29], DI[29]);
   bufif0 (DO[28], _DO[28], _OEBi);
   buf (_DI[28], DI[28]);
   bufif0 (DO[27], _DO[27], _OEBi);
   buf (_DI[27], DI[27]);
   bufif0 (DO[26], _DO[26], _OEBi);
   buf (_DI[26], DI[26]);
   bufif0 (DO[25], _DO[25], _OEBi);
   buf (_DI[25], DI[25]);
   bufif0 (DO[24], _DO[24], _OEBi);
   buf (_DI[24], DI[24]);
   bufif0 (DO[23], _DO[23], _OEBi);
   buf (_DI[23], DI[23]);
   bufif0 (DO[22], _DO[22], _OEBi);
   buf (_DI[22], DI[22]);
   bufif0 (DO[21], _DO[21], _OEBi);
   buf (_DI[21], DI[21]);
   bufif0 (DO[20], _DO[20], _OEBi);
   buf (_DI[20], DI[20]);
   bufif0 (DO[19], _DO[19], _OEBi);
   buf (_DI[19], DI[19]);
   bufif0 (DO[18], _DO[18], _OEBi);
   buf (_DI[18], DI[18]);
   bufif0 (DO[17], _DO[17], _OEBi);
   buf (_DI[17], DI[17]);
   bufif0 (DO[16], _DO[16], _OEBi);
   buf (_DI[16], DI[16]);
   bufif0 (DO[15], _DO[15], _OEBi);
   buf (_DI[15], DI[15]);
   bufif0 (DO[14], _DO[14], _OEBi);
   buf (_DI[14], DI[14]);
   bufif0 (DO[13], _DO[13], _OEBi);
   buf (_DI[13], DI[13]);
   bufif0 (DO[12], _DO[12], _OEBi);
   buf (_DI[12], DI[12]);
   bufif0 (DO[11], _DO[11], _OEBi);
   buf (_DI[11], DI[11]);
   bufif0 (DO[10], _DO[10], _OEBi);
   buf (_DI[10], DI[10]);
   bufif0 (DO[9], _DO[9], _OEBi);
   buf (_DI[9], DI[9]);
   bufif0 (DO[8], _DO[8], _OEBi);
   buf (_DI[8], DI[8]);
   bufif0 (DO[7], _DO[7], _OEBi);
   buf (_DI[7], DI[7]);
   bufif0 (DO[6], _DO[6], _OEBi);
   buf (_DI[6], DI[6]);
   bufif0 (DO[5], _DO[5], _OEBi);
   buf (_DI[5], DI[5]);
   bufif0 (DO[4], _DO[4], _OEBi);
   buf (_DI[4], DI[4]);
   bufif0 (DO[3], _DO[3], _OEBi);
   buf (_DI[3], DI[3]);
   bufif0 (DO[2], _DO[2], _OEBi);
   buf (_DI[2], DI[2]);
   bufif0 (DO[1], _DO[1], _OEBi);
   buf (_DI[1], DI[1]);
   bufif0 (DO[0], _DO[0], _OEBi);
   buf (_DI[0], DI[0]);
   
   buf (_AD[9], AD[9]);
   buf (_AD[8], AD[8]);
   buf (_AD[7], AD[7]);
   buf (_AD[6], AD[6]);
   buf (_AD[5], AD[5]);
   buf (_AD[4], AD[4]);
   buf (_AD[3], AD[3]);
   buf (_AD[2], AD[2]);
   buf (_AD[1], AD[1]);
   buf (_AD[0], AD[0]);

   buf (_CLK, CLK);
   buf (_WEB[31], WEB[31]);
   buf (_WEB[30], WEB[30]);
   buf (_WEB[29], WEB[29]);
   buf (_WEB[28], WEB[28]);
   buf (_WEB[27], WEB[27]);
   buf (_WEB[26], WEB[26]);
   buf (_WEB[25], WEB[25]);
   buf (_WEB[24], WEB[24]);
   buf (_WEB[23], WEB[23]);
   buf (_WEB[22], WEB[22]);
   buf (_WEB[21], WEB[21]);
   buf (_WEB[20], WEB[20]);
   buf (_WEB[19], WEB[19]);
   buf (_WEB[18], WEB[18]);
   buf (_WEB[17], WEB[17]);
   buf (_WEB[16], WEB[16]);
   buf (_WEB[15], WEB[15]);
   buf (_WEB[14], WEB[14]);
   buf (_WEB[13], WEB[13]);
   buf (_WEB[12], WEB[12]);
   buf (_WEB[11], WEB[11]);
   buf (_WEB[10], WEB[10]);
   buf (_WEB[9], WEB[9]);
   buf (_WEB[8], WEB[8]);
   buf (_WEB[7], WEB[7]);
   buf (_WEB[6], WEB[6]);
   buf (_WEB[5], WEB[5]);
   buf (_WEB[4], WEB[4]);
   buf (_WEB[3], WEB[3]);
   buf (_WEB[2], WEB[2]);
   buf (_WEB[1], WEB[1]);
   buf (_WEB[0], WEB[0]);

   buf (_OEB, OEB);
   buf (_CEB, CEB);

   //
   assign _OEBi = _OEB;
   assign _DO = DOi;
   assign re_flag = !(_CEB);
   assign re_data_flag31 = !(_CEB || _WEB[31]);
   assign re_data_flag30 = !(_CEB || _WEB[30]);
   assign re_data_flag29 = !(_CEB || _WEB[29]);
   assign re_data_flag28 = !(_CEB || _WEB[28]);
   assign re_data_flag27 = !(_CEB || _WEB[27]);
   assign re_data_flag26 = !(_CEB || _WEB[26]);
   assign re_data_flag25 = !(_CEB || _WEB[25]);
   assign re_data_flag24 = !(_CEB || _WEB[24]);
   assign re_data_flag23 = !(_CEB || _WEB[23]);
   assign re_data_flag22 = !(_CEB || _WEB[22]);
   assign re_data_flag21 = !(_CEB || _WEB[21]);
   assign re_data_flag20 = !(_CEB || _WEB[20]);
   assign re_data_flag19 = !(_CEB || _WEB[19]);
   assign re_data_flag18 = !(_CEB || _WEB[18]);
   assign re_data_flag17 = !(_CEB || _WEB[17]);
   assign re_data_flag16 = !(_CEB || _WEB[16]);
   assign re_data_flag15 = !(_CEB || _WEB[15]);
   assign re_data_flag14 = !(_CEB || _WEB[14]);
   assign re_data_flag13 = !(_CEB || _WEB[13]);
   assign re_data_flag12 = !(_CEB || _WEB[12]);
   assign re_data_flag11 = !(_CEB || _WEB[11]);
   assign re_data_flag10 = !(_CEB || _WEB[10]);
   assign re_data_flag9 = !(_CEB || _WEB[9]);
   assign re_data_flag8 = !(_CEB || _WEB[8]);
   assign re_data_flag7 = !(_CEB || _WEB[7]);
   assign re_data_flag6 = !(_CEB || _WEB[6]);
   assign re_data_flag5 = !(_CEB || _WEB[5]);
   assign re_data_flag4 = !(_CEB || _WEB[4]);
   assign re_data_flag3 = !(_CEB || _WEB[3]);
   assign re_data_flag2 = !(_CEB || _WEB[2]);
   assign re_data_flag1 = !(_CEB || _WEB[1]);
   assign re_data_flag0 = !(_CEB || _WEB[0]);

   //
   always @(
	    NOT_AD9 or
	    NOT_AD8 or
	    NOT_AD7 or
	    NOT_AD6 or
	    NOT_AD5 or
	    NOT_AD4 or
	    NOT_AD3 or
	    NOT_AD2 or
	    NOT_AD1 or
	    NOT_AD0 or
	    NOT_DI31 or
	    NOT_DI30 or
	    NOT_DI29 or
	    NOT_DI28 or
	    NOT_DI27 or
	    NOT_DI26 or
	    NOT_DI25 or
	    NOT_DI24 or
	    NOT_DI23 or
	    NOT_DI22 or
	    NOT_DI21 or
	    NOT_DI20 or
	    NOT_DI19 or
	    NOT_DI18 or
	    NOT_DI17 or
	    NOT_DI16 or
	    NOT_DI15 or
	    NOT_DI14 or
	    NOT_DI13 or
	    NOT_DI12 or
	    NOT_DI11 or
	    NOT_DI10 or
	    NOT_DI9 or
	    NOT_DI8 or
	    NOT_DI7 or
	    NOT_DI6 or
	    NOT_DI5 or
	    NOT_DI4 or
	    NOT_DI3 or
	    NOT_DI2 or
	    NOT_DI1 or
	    NOT_DI0 or
	    NOT_WEB31 or
	    NOT_WEB30 or
	    NOT_WEB29 or
	    NOT_WEB28 or
	    NOT_WEB27 or
	    NOT_WEB26 or
	    NOT_WEB25 or
	    NOT_WEB24 or
	    NOT_WEB23 or
	    NOT_WEB22 or
	    NOT_WEB21 or
	    NOT_WEB20 or
	    NOT_WEB19 or
	    NOT_WEB18 or
	    NOT_WEB17 or
	    NOT_WEB16 or
	    NOT_WEB15 or
	    NOT_WEB14 or
	    NOT_WEB13 or
	    NOT_WEB12 or
	    NOT_WEB11 or
	    NOT_WEB10 or
	    NOT_WEB9 or
	    NOT_WEB8 or
	    NOT_WEB7 or
	    NOT_WEB6 or
	    NOT_WEB5 or
	    NOT_WEB4 or
	    NOT_WEB3 or
	    NOT_WEB2 or
	    NOT_WEB1 or
	    NOT_WEB0 or
	    NOT_CEB or
	    NOT_CLK_PER or
	    NOT_CLK_MINH or
	    NOT_CLK_MINL
	    )
   begin
        process_violations;
   end

   //
   always @( _CLK )
   begin
      casez({LAST_CLK,_CLK})
	     2'b01: 
		 begin
	         latch_inputs;
	         update_logic;
	         mem_cycle;
	     end

	     2'b10,
	     2'bx?,
	     2'b00,
	     2'b11: ;

	     2'b?x: 
		 begin
	         x_mem;
             read_mem(0,1);
	     end
	  endcase
	  LAST_CLK = _CLK;
   end

   //
`ifndef GFDDF_RTL_SIM
   specify
     specparam DF     = 1.0,
               tACC   = 1.81205*DF,   // access time
               tCYC   = 1.81205*DF,   // cycle time
               tHCK   = 0.218703*DF,   // minimum clock high time.
               tLCK   = 0.285143*DF,   // minimum clock low time.
               tWSr   = 0.375793*DF,   // WEB setup time
               tWSf   = 0.189648*DF,   // WEB setup time
               tWHr   = 0.0887538*DF,   // WEB hold time
               tWHf   = 0.0938358*DF,   // WEB hold time
               tASr   = 0.394894*DF,   // Address setup time
               tASf   = 0.451387*DF,   // Address setup time
               tAHr   = 0.13359*DF,   // Address hold time
               tAHf   = 0.105496*DF,   // Address hold time
               tDSr   = 0.452546*DF,   // DATA setup time
               tDSf   = 0.421431*DF,   // DATA setup time
               tDHr   = 0.1*DF,   // Data hold time
               tDHf   = 0.1*DF,   // Data hold time
               tCSr   = 0.3332*DF,   // CEB setup time
               tCSf   = 0.3848*DF,   // CEB setup time
               tCHr   = 0.1123*DF,   // CEB hold time
               tCHf   = 0.1004*DF,   // CEB hold time
               tHZ    = 0.343943*DF,   // OEB disable to highZ time
               tLZr   = 0.443754*DF,  // OEB enable to data out time
               tLZf   = 0.390009*DF,  // OEB enable to data out time

			   PATHPULSE$CLK$DO = 0,
	           PATHPULSE$OEB$DO = 0;

//--------------- Delay -----------------------------------------//
       (posedge CLK => (DO[31] : 1'bx)) = (tACC,tACC);
       (OEB => DO[31]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[30] : 1'bx)) = (tACC,tACC);
       (OEB => DO[30]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[29] : 1'bx)) = (tACC,tACC);
       (OEB => DO[29]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[28] : 1'bx)) = (tACC,tACC);
       (OEB => DO[28]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[27] : 1'bx)) = (tACC,tACC);
       (OEB => DO[27]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[26] : 1'bx)) = (tACC,tACC);
       (OEB => DO[26]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[25] : 1'bx)) = (tACC,tACC);
       (OEB => DO[25]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[24] : 1'bx)) = (tACC,tACC);
       (OEB => DO[24]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[23] : 1'bx)) = (tACC,tACC);
       (OEB => DO[23]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[22] : 1'bx)) = (tACC,tACC);
       (OEB => DO[22]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[21] : 1'bx)) = (tACC,tACC);
       (OEB => DO[21]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[20] : 1'bx)) = (tACC,tACC);
       (OEB => DO[20]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[19] : 1'bx)) = (tACC,tACC);
       (OEB => DO[19]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[18] : 1'bx)) = (tACC,tACC);
       (OEB => DO[18]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[17] : 1'bx)) = (tACC,tACC);
       (OEB => DO[17]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[16] : 1'bx)) = (tACC,tACC);
       (OEB => DO[16]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[15] : 1'bx)) = (tACC,tACC);
       (OEB => DO[15]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[14] : 1'bx)) = (tACC,tACC);
       (OEB => DO[14]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[13] : 1'bx)) = (tACC,tACC);
       (OEB => DO[13]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[12] : 1'bx)) = (tACC,tACC);
       (OEB => DO[12]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[11] : 1'bx)) = (tACC,tACC);
       (OEB => DO[11]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[10] : 1'bx)) = (tACC,tACC);
       (OEB => DO[10]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[9] : 1'bx)) = (tACC,tACC);
       (OEB => DO[9]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[8] : 1'bx)) = (tACC,tACC);
       (OEB => DO[8]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[7] : 1'bx)) = (tACC,tACC);
       (OEB => DO[7]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[6] : 1'bx)) = (tACC,tACC);
       (OEB => DO[6]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[5] : 1'bx)) = (tACC,tACC);
       (OEB => DO[5]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[4] : 1'bx)) = (tACC,tACC);
       (OEB => DO[4]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[3] : 1'bx)) = (tACC,tACC);
       (OEB => DO[3]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[2] : 1'bx)) = (tACC,tACC);
       (OEB => DO[2]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[1] : 1'bx)) = (tACC,tACC);
       (OEB => DO[1]) = (0,0,tHZ,tLZr,tHZ,tLZf);
       (posedge CLK => (DO[0] : 1'bx)) = (tACC,tACC);
       (OEB => DO[0]) = (0,0,tHZ,tLZr,tHZ,tLZf);

// //--------------- Timing checks ----------------------------------//
//   // ----- Chip enable Checks ------
//         $setup(posedge CEB, posedge CLK, tCSr, NOT_CEB);
//         $setup(negedge CEB, posedge CLK, tCSf, NOT_CEB);
//         $hold(posedge CLK, posedge CEB, tCHr, NOT_CEB);
//         $hold(posedge CLK, negedge CEB, tCHf, NOT_CEB);

//   // ----- Write enable Checks ------
//         $setup(posedge WEB[31], posedge CLK &&& re_flag, tWSr, NOT_WEB31);
//         $setup(negedge WEB[31], posedge CLK &&& re_flag, tWSf, NOT_WEB31);
//         $hold(posedge CLK &&& re_flag, posedge WEB[31], tWHr, NOT_WEB31);
//         $hold(posedge CLK &&& re_flag, negedge WEB[31], tWHf, NOT_WEB31);
//         $setup(posedge WEB[30], posedge CLK &&& re_flag, tWSr, NOT_WEB30);
//         $setup(negedge WEB[30], posedge CLK &&& re_flag, tWSf, NOT_WEB30);
//         $hold(posedge CLK &&& re_flag, posedge WEB[30], tWHr, NOT_WEB30);
//         $hold(posedge CLK &&& re_flag, negedge WEB[30], tWHf, NOT_WEB30);
//         $setup(posedge WEB[29], posedge CLK &&& re_flag, tWSr, NOT_WEB29);
//         $setup(negedge WEB[29], posedge CLK &&& re_flag, tWSf, NOT_WEB29);
//         $hold(posedge CLK &&& re_flag, posedge WEB[29], tWHr, NOT_WEB29);
//         $hold(posedge CLK &&& re_flag, negedge WEB[29], tWHf, NOT_WEB29);
//         $setup(posedge WEB[28], posedge CLK &&& re_flag, tWSr, NOT_WEB28);
//         $setup(negedge WEB[28], posedge CLK &&& re_flag, tWSf, NOT_WEB28);
//         $hold(posedge CLK &&& re_flag, posedge WEB[28], tWHr, NOT_WEB28);
//         $hold(posedge CLK &&& re_flag, negedge WEB[28], tWHf, NOT_WEB28);
//         $setup(posedge WEB[27], posedge CLK &&& re_flag, tWSr, NOT_WEB27);
//         $setup(negedge WEB[27], posedge CLK &&& re_flag, tWSf, NOT_WEB27);
//         $hold(posedge CLK &&& re_flag, posedge WEB[27], tWHr, NOT_WEB27);
//         $hold(posedge CLK &&& re_flag, negedge WEB[27], tWHf, NOT_WEB27);
//         $setup(posedge WEB[26], posedge CLK &&& re_flag, tWSr, NOT_WEB26);
//         $setup(negedge WEB[26], posedge CLK &&& re_flag, tWSf, NOT_WEB26);
//         $hold(posedge CLK &&& re_flag, posedge WEB[26], tWHr, NOT_WEB26);
//         $hold(posedge CLK &&& re_flag, negedge WEB[26], tWHf, NOT_WEB26);
//         $setup(posedge WEB[25], posedge CLK &&& re_flag, tWSr, NOT_WEB25);
//         $setup(negedge WEB[25], posedge CLK &&& re_flag, tWSf, NOT_WEB25);
//         $hold(posedge CLK &&& re_flag, posedge WEB[25], tWHr, NOT_WEB25);
//         $hold(posedge CLK &&& re_flag, negedge WEB[25], tWHf, NOT_WEB25);
//         $setup(posedge WEB[24], posedge CLK &&& re_flag, tWSr, NOT_WEB24);
//         $setup(negedge WEB[24], posedge CLK &&& re_flag, tWSf, NOT_WEB24);
//         $hold(posedge CLK &&& re_flag, posedge WEB[24], tWHr, NOT_WEB24);
//         $hold(posedge CLK &&& re_flag, negedge WEB[24], tWHf, NOT_WEB24);
//         $setup(posedge WEB[23], posedge CLK &&& re_flag, tWSr, NOT_WEB23);
//         $setup(negedge WEB[23], posedge CLK &&& re_flag, tWSf, NOT_WEB23);
//         $hold(posedge CLK &&& re_flag, posedge WEB[23], tWHr, NOT_WEB23);
//         $hold(posedge CLK &&& re_flag, negedge WEB[23], tWHf, NOT_WEB23);
//         $setup(posedge WEB[22], posedge CLK &&& re_flag, tWSr, NOT_WEB22);
//         $setup(negedge WEB[22], posedge CLK &&& re_flag, tWSf, NOT_WEB22);
//         $hold(posedge CLK &&& re_flag, posedge WEB[22], tWHr, NOT_WEB22);
//         $hold(posedge CLK &&& re_flag, negedge WEB[22], tWHf, NOT_WEB22);
//         $setup(posedge WEB[21], posedge CLK &&& re_flag, tWSr, NOT_WEB21);
//         $setup(negedge WEB[21], posedge CLK &&& re_flag, tWSf, NOT_WEB21);
//         $hold(posedge CLK &&& re_flag, posedge WEB[21], tWHr, NOT_WEB21);
//         $hold(posedge CLK &&& re_flag, negedge WEB[21], tWHf, NOT_WEB21);
//         $setup(posedge WEB[20], posedge CLK &&& re_flag, tWSr, NOT_WEB20);
//         $setup(negedge WEB[20], posedge CLK &&& re_flag, tWSf, NOT_WEB20);
//         $hold(posedge CLK &&& re_flag, posedge WEB[20], tWHr, NOT_WEB20);
//         $hold(posedge CLK &&& re_flag, negedge WEB[20], tWHf, NOT_WEB20);
//         $setup(posedge WEB[19], posedge CLK &&& re_flag, tWSr, NOT_WEB19);
//         $setup(negedge WEB[19], posedge CLK &&& re_flag, tWSf, NOT_WEB19);
//         $hold(posedge CLK &&& re_flag, posedge WEB[19], tWHr, NOT_WEB19);
//         $hold(posedge CLK &&& re_flag, negedge WEB[19], tWHf, NOT_WEB19);
//         $setup(posedge WEB[18], posedge CLK &&& re_flag, tWSr, NOT_WEB18);
//         $setup(negedge WEB[18], posedge CLK &&& re_flag, tWSf, NOT_WEB18);
//         $hold(posedge CLK &&& re_flag, posedge WEB[18], tWHr, NOT_WEB18);
//         $hold(posedge CLK &&& re_flag, negedge WEB[18], tWHf, NOT_WEB18);
//         $setup(posedge WEB[17], posedge CLK &&& re_flag, tWSr, NOT_WEB17);
//         $setup(negedge WEB[17], posedge CLK &&& re_flag, tWSf, NOT_WEB17);
//         $hold(posedge CLK &&& re_flag, posedge WEB[17], tWHr, NOT_WEB17);
//         $hold(posedge CLK &&& re_flag, negedge WEB[17], tWHf, NOT_WEB17);
//         $setup(posedge WEB[16], posedge CLK &&& re_flag, tWSr, NOT_WEB16);
//         $setup(negedge WEB[16], posedge CLK &&& re_flag, tWSf, NOT_WEB16);
//         $hold(posedge CLK &&& re_flag, posedge WEB[16], tWHr, NOT_WEB16);
//         $hold(posedge CLK &&& re_flag, negedge WEB[16], tWHf, NOT_WEB16);
//         $setup(posedge WEB[15], posedge CLK &&& re_flag, tWSr, NOT_WEB15);
//         $setup(negedge WEB[15], posedge CLK &&& re_flag, tWSf, NOT_WEB15);
//         $hold(posedge CLK &&& re_flag, posedge WEB[15], tWHr, NOT_WEB15);
//         $hold(posedge CLK &&& re_flag, negedge WEB[15], tWHf, NOT_WEB15);
//         $setup(posedge WEB[14], posedge CLK &&& re_flag, tWSr, NOT_WEB14);
//         $setup(negedge WEB[14], posedge CLK &&& re_flag, tWSf, NOT_WEB14);
//         $hold(posedge CLK &&& re_flag, posedge WEB[14], tWHr, NOT_WEB14);
//         $hold(posedge CLK &&& re_flag, negedge WEB[14], tWHf, NOT_WEB14);
//         $setup(posedge WEB[13], posedge CLK &&& re_flag, tWSr, NOT_WEB13);
//         $setup(negedge WEB[13], posedge CLK &&& re_flag, tWSf, NOT_WEB13);
//         $hold(posedge CLK &&& re_flag, posedge WEB[13], tWHr, NOT_WEB13);
//         $hold(posedge CLK &&& re_flag, negedge WEB[13], tWHf, NOT_WEB13);
//         $setup(posedge WEB[12], posedge CLK &&& re_flag, tWSr, NOT_WEB12);
//         $setup(negedge WEB[12], posedge CLK &&& re_flag, tWSf, NOT_WEB12);
//         $hold(posedge CLK &&& re_flag, posedge WEB[12], tWHr, NOT_WEB12);
//         $hold(posedge CLK &&& re_flag, negedge WEB[12], tWHf, NOT_WEB12);
//         $setup(posedge WEB[11], posedge CLK &&& re_flag, tWSr, NOT_WEB11);
//         $setup(negedge WEB[11], posedge CLK &&& re_flag, tWSf, NOT_WEB11);
//         $hold(posedge CLK &&& re_flag, posedge WEB[11], tWHr, NOT_WEB11);
//         $hold(posedge CLK &&& re_flag, negedge WEB[11], tWHf, NOT_WEB11);
//         $setup(posedge WEB[10], posedge CLK &&& re_flag, tWSr, NOT_WEB10);
//         $setup(negedge WEB[10], posedge CLK &&& re_flag, tWSf, NOT_WEB10);
//         $hold(posedge CLK &&& re_flag, posedge WEB[10], tWHr, NOT_WEB10);
//         $hold(posedge CLK &&& re_flag, negedge WEB[10], tWHf, NOT_WEB10);
//         $setup(posedge WEB[9], posedge CLK &&& re_flag, tWSr, NOT_WEB9);
//         $setup(negedge WEB[9], posedge CLK &&& re_flag, tWSf, NOT_WEB9);
//         $hold(posedge CLK &&& re_flag, posedge WEB[9], tWHr, NOT_WEB9);
//         $hold(posedge CLK &&& re_flag, negedge WEB[9], tWHf, NOT_WEB9);
//         $setup(posedge WEB[8], posedge CLK &&& re_flag, tWSr, NOT_WEB8);
//         $setup(negedge WEB[8], posedge CLK &&& re_flag, tWSf, NOT_WEB8);
//         $hold(posedge CLK &&& re_flag, posedge WEB[8], tWHr, NOT_WEB8);
//         $hold(posedge CLK &&& re_flag, negedge WEB[8], tWHf, NOT_WEB8);
//         $setup(posedge WEB[7], posedge CLK &&& re_flag, tWSr, NOT_WEB7);
//         $setup(negedge WEB[7], posedge CLK &&& re_flag, tWSf, NOT_WEB7);
//         $hold(posedge CLK &&& re_flag, posedge WEB[7], tWHr, NOT_WEB7);
//         $hold(posedge CLK &&& re_flag, negedge WEB[7], tWHf, NOT_WEB7);
//         $setup(posedge WEB[6], posedge CLK &&& re_flag, tWSr, NOT_WEB6);
//         $setup(negedge WEB[6], posedge CLK &&& re_flag, tWSf, NOT_WEB6);
//         $hold(posedge CLK &&& re_flag, posedge WEB[6], tWHr, NOT_WEB6);
//         $hold(posedge CLK &&& re_flag, negedge WEB[6], tWHf, NOT_WEB6);
//         $setup(posedge WEB[5], posedge CLK &&& re_flag, tWSr, NOT_WEB5);
//         $setup(negedge WEB[5], posedge CLK &&& re_flag, tWSf, NOT_WEB5);
//         $hold(posedge CLK &&& re_flag, posedge WEB[5], tWHr, NOT_WEB5);
//         $hold(posedge CLK &&& re_flag, negedge WEB[5], tWHf, NOT_WEB5);
//         $setup(posedge WEB[4], posedge CLK &&& re_flag, tWSr, NOT_WEB4);
//         $setup(negedge WEB[4], posedge CLK &&& re_flag, tWSf, NOT_WEB4);
//         $hold(posedge CLK &&& re_flag, posedge WEB[4], tWHr, NOT_WEB4);
//         $hold(posedge CLK &&& re_flag, negedge WEB[4], tWHf, NOT_WEB4);
//         $setup(posedge WEB[3], posedge CLK &&& re_flag, tWSr, NOT_WEB3);
//         $setup(negedge WEB[3], posedge CLK &&& re_flag, tWSf, NOT_WEB3);
//         $hold(posedge CLK &&& re_flag, posedge WEB[3], tWHr, NOT_WEB3);
//         $hold(posedge CLK &&& re_flag, negedge WEB[3], tWHf, NOT_WEB3);
//         $setup(posedge WEB[2], posedge CLK &&& re_flag, tWSr, NOT_WEB2);
//         $setup(negedge WEB[2], posedge CLK &&& re_flag, tWSf, NOT_WEB2);
//         $hold(posedge CLK &&& re_flag, posedge WEB[2], tWHr, NOT_WEB2);
//         $hold(posedge CLK &&& re_flag, negedge WEB[2], tWHf, NOT_WEB2);
//         $setup(posedge WEB[1], posedge CLK &&& re_flag, tWSr, NOT_WEB1);
//         $setup(negedge WEB[1], posedge CLK &&& re_flag, tWSf, NOT_WEB1);
//         $hold(posedge CLK &&& re_flag, posedge WEB[1], tWHr, NOT_WEB1);
//         $hold(posedge CLK &&& re_flag, negedge WEB[1], tWHf, NOT_WEB1);
//         $setup(posedge WEB[0], posedge CLK &&& re_flag, tWSr, NOT_WEB0);
//         $setup(negedge WEB[0], posedge CLK &&& re_flag, tWSf, NOT_WEB0);
//         $hold(posedge CLK &&& re_flag, posedge WEB[0], tWHr, NOT_WEB0);
//         $hold(posedge CLK &&& re_flag, negedge WEB[0], tWHf, NOT_WEB0);

//   // ----- Address Checks ------
//         $setup(posedge AD[9], posedge CLK &&& re_flag, tASr, NOT_AD9);
//         $setup(negedge AD[9], posedge CLK &&& re_flag, tASf, NOT_AD9);
//         $hold(posedge CLK &&& re_flag, posedge AD[9], tAHr, NOT_AD9);
//         $hold(posedge CLK &&& re_flag, negedge AD[9], tAHf, NOT_AD9);
//         $setup(posedge AD[8], posedge CLK &&& re_flag, tASr, NOT_AD8);
//         $setup(negedge AD[8], posedge CLK &&& re_flag, tASf, NOT_AD8);
//         $hold(posedge CLK &&& re_flag, posedge AD[8], tAHr, NOT_AD8);
//         $hold(posedge CLK &&& re_flag, negedge AD[8], tAHf, NOT_AD8);
//         $setup(posedge AD[7], posedge CLK &&& re_flag, tASr, NOT_AD7);
//         $setup(negedge AD[7], posedge CLK &&& re_flag, tASf, NOT_AD7);
//         $hold(posedge CLK &&& re_flag, posedge AD[7], tAHr, NOT_AD7);
//         $hold(posedge CLK &&& re_flag, negedge AD[7], tAHf, NOT_AD7);
//         $setup(posedge AD[6], posedge CLK &&& re_flag, tASr, NOT_AD6);
//         $setup(negedge AD[6], posedge CLK &&& re_flag, tASf, NOT_AD6);
//         $hold(posedge CLK &&& re_flag, posedge AD[6], tAHr, NOT_AD6);
//         $hold(posedge CLK &&& re_flag, negedge AD[6], tAHf, NOT_AD6);
//         $setup(posedge AD[5], posedge CLK &&& re_flag, tASr, NOT_AD5);
//         $setup(negedge AD[5], posedge CLK &&& re_flag, tASf, NOT_AD5);
//         $hold(posedge CLK &&& re_flag, posedge AD[5], tAHr, NOT_AD5);
//         $hold(posedge CLK &&& re_flag, negedge AD[5], tAHf, NOT_AD5);
//         $setup(posedge AD[4], posedge CLK &&& re_flag, tASr, NOT_AD4);
//         $setup(negedge AD[4], posedge CLK &&& re_flag, tASf, NOT_AD4);
//         $hold(posedge CLK &&& re_flag, posedge AD[4], tAHr, NOT_AD4);
//         $hold(posedge CLK &&& re_flag, negedge AD[4], tAHf, NOT_AD4);
//         $setup(posedge AD[3], posedge CLK &&& re_flag, tASr, NOT_AD3);
//         $setup(negedge AD[3], posedge CLK &&& re_flag, tASf, NOT_AD3);
//         $hold(posedge CLK &&& re_flag, posedge AD[3], tAHr, NOT_AD3);
//         $hold(posedge CLK &&& re_flag, negedge AD[3], tAHf, NOT_AD3);
//         $setup(posedge AD[2], posedge CLK &&& re_flag, tASr, NOT_AD2);
//         $setup(negedge AD[2], posedge CLK &&& re_flag, tASf, NOT_AD2);
//         $hold(posedge CLK &&& re_flag, posedge AD[2], tAHr, NOT_AD2);
//         $hold(posedge CLK &&& re_flag, negedge AD[2], tAHf, NOT_AD2);
//         $setup(posedge AD[1], posedge CLK &&& re_flag, tASr, NOT_AD1);
//         $setup(negedge AD[1], posedge CLK &&& re_flag, tASf, NOT_AD1);
//         $hold(posedge CLK &&& re_flag, posedge AD[1], tAHr, NOT_AD1);
//         $hold(posedge CLK &&& re_flag, negedge AD[1], tAHf, NOT_AD1);
//         $setup(posedge AD[0], posedge CLK &&& re_flag, tASr, NOT_AD0);
//         $setup(negedge AD[0], posedge CLK &&& re_flag, tASf, NOT_AD0);
//         $hold(posedge CLK &&& re_flag, posedge AD[0], tAHr, NOT_AD0);
//         $hold(posedge CLK &&& re_flag, negedge AD[0], tAHf, NOT_AD0);

//   // ----- Datain Checks ------
//         $setup(posedge DI[0], posedge CLK &&& re_data_flag0, tDSr, NOT_DI0);
//         $setup(negedge DI[0], posedge CLK &&& re_data_flag0, tDSf, NOT_DI0);
//         $hold(posedge CLK &&& re_data_flag0, posedge DI[0], tDHr, NOT_DI0);
//         $hold(posedge CLK &&& re_data_flag0, negedge DI[0], tDHf, NOT_DI0);
//         $setup(posedge DI[1], posedge CLK &&& re_data_flag1, tDSr, NOT_DI1);
//         $setup(negedge DI[1], posedge CLK &&& re_data_flag1, tDSf, NOT_DI1);
//         $hold(posedge CLK &&& re_data_flag1, posedge DI[1], tDHr, NOT_DI1);
//         $hold(posedge CLK &&& re_data_flag1, negedge DI[1], tDHf, NOT_DI1);
//         $setup(posedge DI[2], posedge CLK &&& re_data_flag2, tDSr, NOT_DI2);
//         $setup(negedge DI[2], posedge CLK &&& re_data_flag2, tDSf, NOT_DI2);
//         $hold(posedge CLK &&& re_data_flag2, posedge DI[2], tDHr, NOT_DI2);
//         $hold(posedge CLK &&& re_data_flag2, negedge DI[2], tDHf, NOT_DI2);
//         $setup(posedge DI[3], posedge CLK &&& re_data_flag3, tDSr, NOT_DI3);
//         $setup(negedge DI[3], posedge CLK &&& re_data_flag3, tDSf, NOT_DI3);
//         $hold(posedge CLK &&& re_data_flag3, posedge DI[3], tDHr, NOT_DI3);
//         $hold(posedge CLK &&& re_data_flag3, negedge DI[3], tDHf, NOT_DI3);
//         $setup(posedge DI[4], posedge CLK &&& re_data_flag4, tDSr, NOT_DI4);
//         $setup(negedge DI[4], posedge CLK &&& re_data_flag4, tDSf, NOT_DI4);
//         $hold(posedge CLK &&& re_data_flag4, posedge DI[4], tDHr, NOT_DI4);
//         $hold(posedge CLK &&& re_data_flag4, negedge DI[4], tDHf, NOT_DI4);
//         $setup(posedge DI[5], posedge CLK &&& re_data_flag5, tDSr, NOT_DI5);
//         $setup(negedge DI[5], posedge CLK &&& re_data_flag5, tDSf, NOT_DI5);
//         $hold(posedge CLK &&& re_data_flag5, posedge DI[5], tDHr, NOT_DI5);
//         $hold(posedge CLK &&& re_data_flag5, negedge DI[5], tDHf, NOT_DI5);
//         $setup(posedge DI[6], posedge CLK &&& re_data_flag6, tDSr, NOT_DI6);
//         $setup(negedge DI[6], posedge CLK &&& re_data_flag6, tDSf, NOT_DI6);
//         $hold(posedge CLK &&& re_data_flag6, posedge DI[6], tDHr, NOT_DI6);
//         $hold(posedge CLK &&& re_data_flag6, negedge DI[6], tDHf, NOT_DI6);
//         $setup(posedge DI[7], posedge CLK &&& re_data_flag7, tDSr, NOT_DI7);
//         $setup(negedge DI[7], posedge CLK &&& re_data_flag7, tDSf, NOT_DI7);
//         $hold(posedge CLK &&& re_data_flag7, posedge DI[7], tDHr, NOT_DI7);
//         $hold(posedge CLK &&& re_data_flag7, negedge DI[7], tDHf, NOT_DI7);
//         $setup(posedge DI[8], posedge CLK &&& re_data_flag8, tDSr, NOT_DI8);
//         $setup(negedge DI[8], posedge CLK &&& re_data_flag8, tDSf, NOT_DI8);
//         $hold(posedge CLK &&& re_data_flag8, posedge DI[8], tDHr, NOT_DI8);
//         $hold(posedge CLK &&& re_data_flag8, negedge DI[8], tDHf, NOT_DI8);
//         $setup(posedge DI[9], posedge CLK &&& re_data_flag9, tDSr, NOT_DI9);
//         $setup(negedge DI[9], posedge CLK &&& re_data_flag9, tDSf, NOT_DI9);
//         $hold(posedge CLK &&& re_data_flag9, posedge DI[9], tDHr, NOT_DI9);
//         $hold(posedge CLK &&& re_data_flag9, negedge DI[9], tDHf, NOT_DI9);
//         $setup(posedge DI[10], posedge CLK &&& re_data_flag10, tDSr, NOT_DI10);
//         $setup(negedge DI[10], posedge CLK &&& re_data_flag10, tDSf, NOT_DI10);
//         $hold(posedge CLK &&& re_data_flag10, posedge DI[10], tDHr, NOT_DI10);
//         $hold(posedge CLK &&& re_data_flag10, negedge DI[10], tDHf, NOT_DI10);
//         $setup(posedge DI[11], posedge CLK &&& re_data_flag11, tDSr, NOT_DI11);
//         $setup(negedge DI[11], posedge CLK &&& re_data_flag11, tDSf, NOT_DI11);
//         $hold(posedge CLK &&& re_data_flag11, posedge DI[11], tDHr, NOT_DI11);
//         $hold(posedge CLK &&& re_data_flag11, negedge DI[11], tDHf, NOT_DI11);
//         $setup(posedge DI[12], posedge CLK &&& re_data_flag12, tDSr, NOT_DI12);
//         $setup(negedge DI[12], posedge CLK &&& re_data_flag12, tDSf, NOT_DI12);
//         $hold(posedge CLK &&& re_data_flag12, posedge DI[12], tDHr, NOT_DI12);
//         $hold(posedge CLK &&& re_data_flag12, negedge DI[12], tDHf, NOT_DI12);
//         $setup(posedge DI[13], posedge CLK &&& re_data_flag13, tDSr, NOT_DI13);
//         $setup(negedge DI[13], posedge CLK &&& re_data_flag13, tDSf, NOT_DI13);
//         $hold(posedge CLK &&& re_data_flag13, posedge DI[13], tDHr, NOT_DI13);
//         $hold(posedge CLK &&& re_data_flag13, negedge DI[13], tDHf, NOT_DI13);
//         $setup(posedge DI[14], posedge CLK &&& re_data_flag14, tDSr, NOT_DI14);
//         $setup(negedge DI[14], posedge CLK &&& re_data_flag14, tDSf, NOT_DI14);
//         $hold(posedge CLK &&& re_data_flag14, posedge DI[14], tDHr, NOT_DI14);
//         $hold(posedge CLK &&& re_data_flag14, negedge DI[14], tDHf, NOT_DI14);
//         $setup(posedge DI[15], posedge CLK &&& re_data_flag15, tDSr, NOT_DI15);
//         $setup(negedge DI[15], posedge CLK &&& re_data_flag15, tDSf, NOT_DI15);
//         $hold(posedge CLK &&& re_data_flag15, posedge DI[15], tDHr, NOT_DI15);
//         $hold(posedge CLK &&& re_data_flag15, negedge DI[15], tDHf, NOT_DI15);
//         $setup(posedge DI[16], posedge CLK &&& re_data_flag16, tDSr, NOT_DI16);
//         $setup(negedge DI[16], posedge CLK &&& re_data_flag16, tDSf, NOT_DI16);
//         $hold(posedge CLK &&& re_data_flag16, posedge DI[16], tDHr, NOT_DI16);
//         $hold(posedge CLK &&& re_data_flag16, negedge DI[16], tDHf, NOT_DI16);
//         $setup(posedge DI[17], posedge CLK &&& re_data_flag17, tDSr, NOT_DI17);
//         $setup(negedge DI[17], posedge CLK &&& re_data_flag17, tDSf, NOT_DI17);
//         $hold(posedge CLK &&& re_data_flag17, posedge DI[17], tDHr, NOT_DI17);
//         $hold(posedge CLK &&& re_data_flag17, negedge DI[17], tDHf, NOT_DI17);
//         $setup(posedge DI[18], posedge CLK &&& re_data_flag18, tDSr, NOT_DI18);
//         $setup(negedge DI[18], posedge CLK &&& re_data_flag18, tDSf, NOT_DI18);
//         $hold(posedge CLK &&& re_data_flag18, posedge DI[18], tDHr, NOT_DI18);
//         $hold(posedge CLK &&& re_data_flag18, negedge DI[18], tDHf, NOT_DI18);
//         $setup(posedge DI[19], posedge CLK &&& re_data_flag19, tDSr, NOT_DI19);
//         $setup(negedge DI[19], posedge CLK &&& re_data_flag19, tDSf, NOT_DI19);
//         $hold(posedge CLK &&& re_data_flag19, posedge DI[19], tDHr, NOT_DI19);
//         $hold(posedge CLK &&& re_data_flag19, negedge DI[19], tDHf, NOT_DI19);
//         $setup(posedge DI[20], posedge CLK &&& re_data_flag20, tDSr, NOT_DI20);
//         $setup(negedge DI[20], posedge CLK &&& re_data_flag20, tDSf, NOT_DI20);
//         $hold(posedge CLK &&& re_data_flag20, posedge DI[20], tDHr, NOT_DI20);
//         $hold(posedge CLK &&& re_data_flag20, negedge DI[20], tDHf, NOT_DI20);
//         $setup(posedge DI[21], posedge CLK &&& re_data_flag21, tDSr, NOT_DI21);
//         $setup(negedge DI[21], posedge CLK &&& re_data_flag21, tDSf, NOT_DI21);
//         $hold(posedge CLK &&& re_data_flag21, posedge DI[21], tDHr, NOT_DI21);
//         $hold(posedge CLK &&& re_data_flag21, negedge DI[21], tDHf, NOT_DI21);
//         $setup(posedge DI[22], posedge CLK &&& re_data_flag22, tDSr, NOT_DI22);
//         $setup(negedge DI[22], posedge CLK &&& re_data_flag22, tDSf, NOT_DI22);
//         $hold(posedge CLK &&& re_data_flag22, posedge DI[22], tDHr, NOT_DI22);
//         $hold(posedge CLK &&& re_data_flag22, negedge DI[22], tDHf, NOT_DI22);
//         $setup(posedge DI[23], posedge CLK &&& re_data_flag23, tDSr, NOT_DI23);
//         $setup(negedge DI[23], posedge CLK &&& re_data_flag23, tDSf, NOT_DI23);
//         $hold(posedge CLK &&& re_data_flag23, posedge DI[23], tDHr, NOT_DI23);
//         $hold(posedge CLK &&& re_data_flag23, negedge DI[23], tDHf, NOT_DI23);
//         $setup(posedge DI[24], posedge CLK &&& re_data_flag24, tDSr, NOT_DI24);
//         $setup(negedge DI[24], posedge CLK &&& re_data_flag24, tDSf, NOT_DI24);
//         $hold(posedge CLK &&& re_data_flag24, posedge DI[24], tDHr, NOT_DI24);
//         $hold(posedge CLK &&& re_data_flag24, negedge DI[24], tDHf, NOT_DI24);
//         $setup(posedge DI[25], posedge CLK &&& re_data_flag25, tDSr, NOT_DI25);
//         $setup(negedge DI[25], posedge CLK &&& re_data_flag25, tDSf, NOT_DI25);
//         $hold(posedge CLK &&& re_data_flag25, posedge DI[25], tDHr, NOT_DI25);
//         $hold(posedge CLK &&& re_data_flag25, negedge DI[25], tDHf, NOT_DI25);
//         $setup(posedge DI[26], posedge CLK &&& re_data_flag26, tDSr, NOT_DI26);
//         $setup(negedge DI[26], posedge CLK &&& re_data_flag26, tDSf, NOT_DI26);
//         $hold(posedge CLK &&& re_data_flag26, posedge DI[26], tDHr, NOT_DI26);
//         $hold(posedge CLK &&& re_data_flag26, negedge DI[26], tDHf, NOT_DI26);
//         $setup(posedge DI[27], posedge CLK &&& re_data_flag27, tDSr, NOT_DI27);
//         $setup(negedge DI[27], posedge CLK &&& re_data_flag27, tDSf, NOT_DI27);
//         $hold(posedge CLK &&& re_data_flag27, posedge DI[27], tDHr, NOT_DI27);
//         $hold(posedge CLK &&& re_data_flag27, negedge DI[27], tDHf, NOT_DI27);
//         $setup(posedge DI[28], posedge CLK &&& re_data_flag28, tDSr, NOT_DI28);
//         $setup(negedge DI[28], posedge CLK &&& re_data_flag28, tDSf, NOT_DI28);
//         $hold(posedge CLK &&& re_data_flag28, posedge DI[28], tDHr, NOT_DI28);
//         $hold(posedge CLK &&& re_data_flag28, negedge DI[28], tDHf, NOT_DI28);
//         $setup(posedge DI[29], posedge CLK &&& re_data_flag29, tDSr, NOT_DI29);
//         $setup(negedge DI[29], posedge CLK &&& re_data_flag29, tDSf, NOT_DI29);
//         $hold(posedge CLK &&& re_data_flag29, posedge DI[29], tDHr, NOT_DI29);
//         $hold(posedge CLK &&& re_data_flag29, negedge DI[29], tDHf, NOT_DI29);
//         $setup(posedge DI[30], posedge CLK &&& re_data_flag30, tDSr, NOT_DI30);
//         $setup(negedge DI[30], posedge CLK &&& re_data_flag30, tDSf, NOT_DI30);
//         $hold(posedge CLK &&& re_data_flag30, posedge DI[30], tDHr, NOT_DI30);
//         $hold(posedge CLK &&& re_data_flag30, negedge DI[30], tDHf, NOT_DI30);
//         $setup(posedge DI[31], posedge CLK &&& re_data_flag31, tDSr, NOT_DI31);
//         $setup(negedge DI[31], posedge CLK &&& re_data_flag31, tDSf, NOT_DI31);
//         $hold(posedge CLK &&& re_data_flag31, posedge DI[31], tDHr, NOT_DI31);
//         $hold(posedge CLK &&& re_data_flag31, negedge DI[31], tDHf, NOT_DI31);

//   // ----- Clock Checks ------
//         $width(posedge CLK, tHCK, 0, NOT_CLK_MINH);
//         $width(negedge CLK, tLCK, 0, NOT_CLK_MINL);
//         $period(posedge CLK, tCYC, NOT_CLK_PER);

endspecify

`endif

endmodule
`endcelldefine

`undef numAddr
`undef numOut
`undef numWeb
`undef wordDepth
`undef mintimestep
