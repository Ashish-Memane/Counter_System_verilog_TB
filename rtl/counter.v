//`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ashish Memane
// 
// Create Date: 16.02.2026 15:21:27
// Design Name: MOD-12 Counter 
// Module Name: counter
// Project Name: MOD-12 Counter
// Target Devices: 
// Tool Versions: 
// Description:  
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module counter(clock, reset_n, load, up_down, data_in, count);

// declaration of the inputs
input clock;
input reset_n;          // active low
input load;
input up_down;
input [3:0] data_in;

// declaration of the output
output reg [3:0] count;

// the counter logic body
always @(posedge clock)
    if(!reset_n)
        count <= 4'b0000;
    else if (load)              // load active high
        count <= data_in;
    else if (up_down == 0) begin           // up_down = 0 -> up counting || up_down = 1 -> down counting
        if (count == 11)
            count <= 4'd0;   // wrap back to 0 when reaches to 11
        else
            count <= count + 1'b1;
    end else begin
        if (count == 0)
            count <= 4'd11;         // wrap back to 11 after reaches to 0
    else
            count <= count - 1'b1;
end

 
endmodule
