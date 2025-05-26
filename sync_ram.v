`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Design Name: DEVELOP A SIMPLE SYNCHRONOUS RAM MODULE WITH READ AND WRITE OPERATIONS.
// Module Name: sync_ram
//////////////////////////////////////////////////////////////////////////////////
module sync_ram (
    input clk,
    input we,                  // Write Enable
    input [3:0] addr,          // 4-bit address
    input [7:0] din,           // Data input
    output reg [7:0] dout      // Data output
);

    // Declare RAM
    reg [7:0] mem [0:15];      // 16 x 8-bit memory

    always @(posedge clk) begin
        if (we)
            mem[addr] <= din;  // Write operation
        else
            dout <= mem[addr]; // Read operation
    end
endmodule

