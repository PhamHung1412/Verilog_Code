module ram_dp_async(clk, addr1, dataIn1, dataOut1, cs1, wre1, oe1, addr2, dataIn2, dataOut2, cs2, wre2, oe2);
  parameter DATA_WIDTH = 8;
  parameter ADDR_WIDTH = 8;
  parameter RAM_DEPTH = 1 << ADDR_WIDTH;
  
  input       clk, cs1, cs2, wre1, wre2, oe1, oe2;
  input       [ADDR_WIDTH - 1 : 0] addr1;
  input       [ADDR_WIDTH - 1 : 0] addr2;
  input       [DATA_WIDTH - 1 : 0] dataIn1;
  output      [DATA_WIDTH - 1 : 0] dataOut1;
  input       [DATA_WIDTH - 1 : 0] dataIn2;
  output      [DATA_WIDTH - 1 : 0] dataOut2;
  
  reg [DATA_WIDTH - 1 : 0] mem [0 : RAM_DEPTH - 1];
  reg [DATA_WIDTH - 1 : 0] data_out1;
  reg [DATA_WIDTH - 1 : 0] data_out2;
  
  assign dataOut1 = (cs1 && !wre1 && oe1) ? data_out1 : {DATA_WIDTH{1'b0}};
  assign dataOut2 = (cs2 && !wre2 && oe2) ? data_out2 : {DATA_WIDTH{1'b0}};
  
  always @(*) begin:MEM_WRITE
    if(cs1 && wre1) 
      mem[addr1] <= dataIn1;
    if(cs2 && wre2) 
      mem[addr2] <= dataIn2;
  end
  
  always @(addr1 or cs1 or wre1 or oe1) begin:MEM_READ_1
    if(cs1 && !wre1 && oe1) 
      data_out1 <= mem[addr1];
    else
      data_out1 <= 0;
  end
  always @(addr2 or cs2 or wre2 or oe2) begin:MEM_READ_2
    if(cs2 && !wre2 && oe2) 
      data_out2 <= mem[addr2];
    else
      data_out2 <= 0;
  end  
  

endmodule

