module fifo_sync(clk, rst, we, re, wdata, rdata, full, almost_full, empty, almost_empty);
  parameter DATA_WIDTH = 8;
  parameter ADDR_WIDTH = 8;
  parameter FIFO_DEPTH = (1 << ADDR_WIDTH);
  
  input       clk, rst, we, re;
  input       [DATA_WIDTH - 1 : 0] wdata;
  output reg  [DATA_WIDTH - 1 : 0] rdata;
  output      full, almost_full, empty, almost_empty;
  
  reg         [ADDR_WIDTH - 1 : 0] w_ptr;
  reg         [ADDR_WIDTH - 1 : 0] r_ptr;
  reg         [ADDR_WIDTH : 0] cnt;        
  reg [DATA_WIDTH - 1 : 0] fifo [0 : FIFO_DEPTH - 1];
  
  assign full = (cnt == FIFO_DEPTH);
  assign empty = (cnt == 0);
  assign almost_full = (cnt >= FIFO_DEPTH - 5);
  assign almost_empty = (cnt <= 5);
    
  always @(posedge clk or posedge rst) begin: W_PTR
    if(rst) 
      w_ptr <= 0;
    else if(we && !full) begin
      fifo[w_ptr] <= wdata;
      w_ptr <= w_ptr + 1;
    end  
  end
  
  always @(posedge clk or posedge rst) begin: R_PTR
    if(rst) 
      r_ptr <= 0;
    else if(re && !empty) begin
      rdata <= fifo[r_ptr];
      r_ptr <= r_ptr + 1;
    end
  end
  
  always @(posedge clk or posedge rst) begin: CNT
    if(rst) 
      cnt <= 0;
    else if(re && !we && cnt != 0)
      cnt <= cnt - 1;
    else if(!re && we && cnt != FIFO_DEPTH)
      cnt <= cnt + 1; 
    else
      cnt <= cnt;
  end
  
  
endmodule   