`timescale 1ns / 1ps

module tb_round_robin_arbiter;

  reg clk;
  reg rst;
  reg [4:1] req;
  wire [3:0] grnt;

  round_robin_arbiter dut (
    .clk(clk),
    .rst(rst),
    .req(req),
    .grnt(grnt)
  );

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial begin
    

    $display("time\t rst req  grnt");
    $monitor("%0t\t %b   %b  %b", $time, rst, req, grnt);

    rst = 1;
    req = 4'b0000;

    #12;
    rst = 0;

    #10 req = 4'b0001;   // req[1]
    #40 req = 4'b0010;   // req[2]
    #40 req = 4'b0100;   // req[3]
    #40 req = 4'b1000;   // req[4]

    #20 req = 4'b1011;   // multiple requests
    #60 req = 4'b1111;   // all requests active
    #60 req = 4'b0000;   // no request

    #20;
    $finish;
  end

endmodule