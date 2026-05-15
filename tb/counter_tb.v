`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ashish Memane
// 
// Create Date: 16.02.2026 15:47:14
// Design Name: 
// Module Name: counter_tb
// Project Name: 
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


module counter_tb();

// declaration of the input regs and output wire
reg clock;
reg reset_n;
reg load;
reg up_down;
reg [3:0] data_in;

wire [3:0] count;

// instantiation of the dut
counter dut(
            .clock(clock), 
            .reset_n(reset_n),
            .load(load),
            .up_down(up_down),
            .data_in(data_in),
            .count(count)
            );

// generating clock
initial begin
    clock = 1'b0;
    forever #10 clock = ~clock;
end

// initializing the initial
task initialize();
    begin
        reset_n = 1'b0;
        load = 1'b0;
        up_down = 1'b0;
        data_in = 4'b0;  
    end  
endtask    
    
initial begin
    initialize;
    #25;
    @(negedge clock);
    reset_n = 1'b1;
    data_in = 4'd5;
    load = 1'b1;
    up_down = 1'b0;
    @(negedge clock);
    load = 1'b0;
    
    #100;
    up_down = 1'b1;
   
end

initial begin

    $monitor("count = %d", count);
    
end

endmodule
