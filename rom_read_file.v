module rom_read_file(addr, data, re, ce);
  input       re, ce;
  input       [2:0] addr;
  output      [7:0] data;
  
  reg [7:0] mem [0:7]; 
  assign data = (ce && re) ? mem[addr] : 8'b0;
  
  initial begin
    $readmemb("D:/UIT/HDL/BT/rom.list", mem);
  end
endmodule
     

