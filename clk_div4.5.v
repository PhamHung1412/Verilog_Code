module clk_div3 (clk_in, en, rst, clk_out);
  input clk_in;
  input en;
  input rst;
  output clk_out;

  reg [2:0] cnt1, cnt2;
  reg flag1, flag2;

  always @(posedge clk_in or posedge rst) begin
    if (rst) begin
      cnt1  <= 3'b0;
      flag1 <= 1'b0;
    end
    else if (en) begin
      if ((cnt1 == 3 && flag2) || (!flag1 && cnt1 == 4)) begin
        cnt1  <= 0;
        flag1 <= ~flag1;
      end
      else begin
        cnt1 <= cnt1 + 1;
      end
    end
  end
  always @(negedge clk_in or posedge rst) begin
    if (rst) begin
      cnt2  <= 3'b0;
      flag2 <= 1'b0;
    end
    else if (en) begin
      if ((cnt2 == 3 && !flag2) || (flag2 && cnt2 == 4)) begin
        cnt2  <= 3'b0;
        flag2 <= ~flag2;
      end
      else begin
        cnt2 <= cnt2 + 1;
      end
    end
  end

  assign clk_out = (cnt1 < 3 && cnt2 < 3) & en;

endmodule