module gray_counter (clk, en, out, rst);
  input clk, en, rst;
  output reg [7:0] out;
  
  reg [7:0] temp;
  always @(posedge clk or posedge rst)
  begin 
    if(rst)
    begin
      temp <= 8'b0;
      out <= 8'b0;
    end
    else if(en) 
    begin
      temp <= temp + 1;
      out <= (temp + 1) ^ (temp >> 1);
    end
  end
  
/*  always @ (posedge clk) 
    if (rst) 
      count <= 0; 
    else if (enable) 
      count <= count + 1; 
      
    assign out = { count[7], (count[7] ^ count[6]),(count[6] ^ 
                 count[5]),(count[5] ^ count[4]), (count[4] ^ 
                 count[3]),(count[3] ^ count[2]), (count[2] ^ 
                 count[1]),(count[1] ^ count[0]) };
*/
endmodule