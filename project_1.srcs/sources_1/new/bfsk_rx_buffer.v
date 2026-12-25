`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/31/2026 03:18:34 PM
// Design Name: 
// Module Name: bfsk_rx_buffer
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

module bfsk_rx_buffer (
    input wire clk,
    input wire rx_bit,
    input wire rx_valid,

    output reg [7:0] data_out = 8'b0,
    output reg data_ready = 1'b0
);

    localparam [7:0] PREAMBLE = 8'b10110101;

    reg [7:0] shift_reg = 0;
    reg [7:0] data_buffer = 0;
    reg receiving = 0;
    reg [3:0] bit_count = 0;

    always @(posedge clk) begin

        // Default: no new complete data
        data_ready <= 0;

        // Only process valid detected bits
        if (rx_valid) begin

            if (!receiving) begin

                // Search for preamble
                shift_reg <= {shift_reg[6:0], rx_bit};

                if ({shift_reg[6:0], rx_bit}
                    == PREAMBLE) begin

                    // Preamble detected
                    receiving <= 1;
                    bit_count <= 0;
                    data_buffer <= 0;
                end
            end
            else begin

                // Receive 8 data bits
                data_buffer <=
                    {data_buffer[6:0], rx_bit};

                if (bit_count == 7) begin

                    // Update output ONLY after
                    // preamble + 8 data bits

                    data_out <=
                        {data_buffer[6:0], rx_bit};

                    data_ready <= 1;

                    receiving <= 0;
                    bit_count <= 0;

                end
                else begin
                    bit_count <= bit_count + 1'b1;
                end
            end
        end
    end

endmodule
