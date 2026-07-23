module counter_updown_8bit (clk, en, mode, out, rst);
  input clk, en, mode, rst;
  output reg [7:0] out;
  
  always @(posedge clk or posedge rst)
  begin 
    if(rst)
      out <= 8'b0;
    else if(en) 
    begin 
      if(mode)
        out <= out - 1;
      else
        out <= out + 1;
    end
  end
endmodule
