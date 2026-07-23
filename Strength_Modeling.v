module Strength_Modeling(
    input a,
    input b,
    output c
  );
    
    //assign (supply1, supply0) c = a;  assign (supply1, supply0) c = b;
    //assign (supply1, supply0) c = a;  assign (strong1, strong0) c = b;
    //assign (supply1, supply0) c = a;  assign (pull1, pull0)     c = b;
    //assign (supply1, supply0) c = a;  assign (weak1, weak0)     c = b;
    //assign (supply1, supply0) c = a;  assign c5 = 1'bz;

    //assign (strong1, strong0) c = a;  assign (strong1, strong0) c = b;
    //assign (strong1, strong0) c = a;  assign (pull1, pull0)     c = b;
    //assign (strong1, strong0) c = a;  assign (weak1, weak0)     c = b;
    //assign (strong1, strong0) c= a;  assign c10 = 1'bz;

    //assign (pull1, pull0)     c = a; assign (pull1, pull0)     c = b;
    //assign (pull1, pull0)     c = a; assign (weak1, weak0)     c = b;
    //assign (pull1, pull0)     c = a; assign c = 1'bz;

    //assign (weak1, weak0)     c = a; assign (weak1, weak0)     c = b;
    //assign (weak1, weak0)     c = a; assign c = 1'bz;

    assign c = 1'bz;                     assign c = 1'bz;
endmodule

