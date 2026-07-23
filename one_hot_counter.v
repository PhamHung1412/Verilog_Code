module one_hot_counter(clk, en, out, rst);
  input clk, en, rst;
  output reg [7:0] out;
  
  always @(posedge clk or posedge rst)
  begin
    if(rst)
      out <= 8'b00000001;
    else if(en)
      out <= {out[6:0], out[7]};
  end
endmodule