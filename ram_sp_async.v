module ram_sp(clk, addr, dataIn, dataOut, cs, wre, oe);
  parameter DATA_WIDTH = 8;
  parameter ADDR_WIDTH = 8;
  parameter RAM_DEPTH = 1 << ADDR_WIDTH;
  
  input       clk, cs, wre, oe;
  input       [ADDR_WIDTH - 1 : 0] addr;
  input       [DATA_WIDTH - 1 : 0] dataIn;
  output      [DATA_WIDTH - 1 : 0] dataOut;
  
  reg [DATA_WIDTH - 1 : 0] mem [0 : RAM_DEPTH - 1];
  reg [DATA_WIDTH - 1 : 0] data_out;
  
  assign dataOut = (cs && !wre && oe) ? data_out : {DATA_WIDTH{1'b0}};
  
  always @(posedge clk) begin:MEM_WRITE
    if(cs && wre) 
      mem[addr] <= dataIn;
  end
  
  always @(posedge clk) begin:MEM_READ
    if(cs && !wre && oe) 
      data_out <= mem[addr];
  end

endmodule