module counter_8bit_load (clk, en, load, in, out, rst);
  input             clk, en, load, rst;
  input   wire [7:0] in; 
  output  reg [7:0] out;
  
  always @(posedge clk or posedge rst)
  begin 
    if(rst)
      out <= 8'b0;
    else if(load) 
      out <= in;
    else if(en)
      out <= out + 1;
  end
endmodule
