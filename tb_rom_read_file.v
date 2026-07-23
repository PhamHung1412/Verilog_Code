`timescale 1ns/1ps

module tb_rom_read_file;

  reg re, ce;
  reg [2:0] addr;
  wire [7:0] data;

  // Instantiate DUT
  rom_read_file uut (
    .addr(addr),
    .data(data),
    .re(re),
    .ce(ce)
  );

  initial begin
    // Kh?i t?o
    ce = 0;
    re = 0;
    addr = 0;

    // Delay m?t chút cho ch?c
    #10;

    // B?t ROM
    ce = 1;
    re = 1;

    // ??c t?ng ??a ch?
    addr = 3'd0; #10;
    addr = 3'd1; #10;
    addr = 3'd2; #10;
    addr = 3'd3; #10;
    addr = 3'd4; #10;
    addr = 3'd5; #10;
    addr = 3'd6; #10;
    addr = 3'd7; #10;

    // T?t enable ? ki?m tra output = 0
    re = 0; #10;
    ce = 0; #10;

    // K?t thúc
    $stop;
  end

  // Monitor ?? xem giá tr?
  initial begin
    $monitor("Time=%0t | ce=%b re=%b addr=%d data=%h",
              $time, ce, re, addr, data);
  end

endmodule