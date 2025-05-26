`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Design Name: DEVELOP A SIMPLE SYNCHRONOUS RAM MODULE WITH READ AND WRITE OPERATIONS.
// Module Name: sync_ram
//////////////////////////////////////////////////////////////////////////////////
module tb_sync_ram;
    reg clk, we;
    reg [3:0] addr;
    reg [7:0] din;
    wire [7:0] dout;

    // Instantiate the RAM module
    sync_ram uut (.clk(clk),.we(we), .addr(addr),.din(din), .dout(dout));

    // Clock generator
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns clock period
    end

    // Test sequence
    initial begin
        $monitor($time,"%b %h %h %h", we, addr, din, dout);

        // Initial values
        we = 0; addr = 0; din = 0;

        // Write to addresses 0-3
        #10 we = 1; addr = 4'h0; din = 8'hAA;
        #10 addr = 4'h1; din = 8'hBB;
        #10 addr = 4'h2; din = 8'hCC;
        #10 addr = 4'h3; din = 8'hDD;

        // Read from addresses 0-3
        #10 we = 0; addr = 4'h0;
        #10 addr = 4'h1;
        #10 addr = 4'h2;
        #10 addr = 4'h3;

        #10 $finish;
    end
endmodule

