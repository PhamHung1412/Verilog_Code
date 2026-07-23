module rom_case(addr, data, re, ce);
  input       re, ce;
  input       [2:0] addr;
  output reg  [7:0] data;

  always @(*)
  begin 
    if(ce && re) begin
      case(addr)
        3'd0: data = 8'h00;
        3'd1: data = 8'h11;
        3'd2: data = 8'h22;
        3'd3: data = 8'h33;
        3'd4: data = 8'h44;
        3'd5: data = 8'h55;
        3'd6: data = 8'h66;
        3'd7: data = 8'h77;
        default: data = 8'h00;
      endcase
    end
    else data = 8'h00;
  end
endmodule
     
