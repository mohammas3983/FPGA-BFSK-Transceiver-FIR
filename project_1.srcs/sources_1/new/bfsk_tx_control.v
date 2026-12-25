`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/31/2026 02:09:10 PM
// Design Name: 
// Module Name: bfsk_tx_control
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

module bfsk_tx_control (
    input wire clk,
    input wire tx_enable,

    output wire [31:0] phase_inc,
    output wire phase_valid,
    output wire tx_bit
);

    reg [9:0] counter = 0;
    reg [3:0] bit_index = 0;

    localparam [15:0] FRAME = {
        8'b10110101,
        8'b01100011
    };

    localparam [31:0] TW_2MHZ  = 32'h051EB852;
    localparam [31:0] TW_12MHZ = 32'h1EB851EC;

    assign tx_bit = FRAME[15-bit_index];

    assign phase_inc = tx_bit ? TW_12MHZ : TW_2MHZ;

    assign phase_valid = 1'b1;

    always @(posedge clk) begin
        if (!tx_enable) begin
            counter <= 0;
            bit_index <= 0;
        end
        else begin
            if (counter == 999) begin
                counter <= 0;

                if (bit_index == 15)
                    bit_index <= 0;
                else
                    bit_index <= bit_index + 1'b1;
            end
            else begin
                counter <= counter + 1'b1;
            end
        end
    end
endmodule

