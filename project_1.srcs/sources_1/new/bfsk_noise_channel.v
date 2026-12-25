`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/31/2026 02:26:08 PM
// Design Name: 
// Module Name: bfsk_noise_channel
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


module bfsk_noise_channel (
    input wire clk,
    input wire tx_enable,
    input wire [15:0] signal_in,
    input wire valid_in,

    output reg signed [16:0] signal_out,
    output reg valid_out
);

    reg [15:0] lfsr = 16'hACE1;

    wire feedback =
        lfsr[15] ^ lfsr[13] ^
        lfsr[12] ^ lfsr[10];

    wire signed [8:0] noise =
        $signed({1'b0, lfsr[7:0]}) - 9'sd128;

    wire signed [16:0] sine =
        $signed({signal_in[15],signal_in});

    always @(posedge clk) begin

        lfsr <= {lfsr[14:0], feedback};

        if (tx_enable)
            signal_out <= sine + noise;
        else
            signal_out <= noise;

        valid_out <= valid_in;
    end
endmodule
