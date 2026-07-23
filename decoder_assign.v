module decoder_case (in, enable, out);

  input [3:0] in;
  input enable;
  output wire [15:0] out;

  assign out = (!enable ? 16'h0000 : (
        in == 4'h0 ? 16'h0001:
        in == 4'h1 ? 16'h0002:
        in == 4'h2 ? 16'h0004:
        in == 4'h3 ? 16'h0008:
        in == 4'h4 ? 16'h0010:
        in == 4'h5 ? 16'h0020:
        in == 4'h6 ? 16'h0040:
        in == 4'h7 ? 16'h0080:
        in == 4'h8 ? 16'h0100:
        in == 4'h9 ? 16'h0200:
        in == 4'hA ? 16'h0400:
        in == 4'hB ? 16'h0800:
        in == 4'hC ? 16'h1000:
        in == 4'hD ? 16'h2000:
        in == 4'hE ? 16'h4000:
        in == 4'hF ? 16'h8000: 16'h0000));
        
  //assign out = (enable) ? (1 << in) : 16'b0 ;
        
        
      
endmodule

