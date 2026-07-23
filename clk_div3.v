module clk_div3 (clk_in, en, rst, clk_out);
  input clk_in;
  input en;
  input rst;
  output reg clk_out;
  
  reg [1:0] cnt;
  
  always @(posedge clk_in or posedge rst)
  begin 
    if (rst) 
    begin
      clk_out <= 1'b0;
      cnt <= 2'b0;
    end
    else if (en) 
    begin
      if (cnt == 2) 
      begin
        cnt <= 2'b0;
        clk_out <= ~clk_out; 
      end
      else
        cnt <= cnt + 1;
    end
  end

endmodule