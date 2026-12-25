`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/31/2026 03:07:27 PM
// Design Name: 
// Module Name: bfsk_rx_detector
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

module bfsk_rx_detector (
    input wire clk,

    input wire signed [31:0] fir1_data,
    input wire signed [31:0] fir2_data,
    input wire fir1_valid,
    input wire fir2_valid,

    output reg cal_done = 0,

    output reg [47:0] noise_floor1 = 0,
    output reg [47:0] noise_floor2 = 0,

    output reg [47:0] energy1 = 0,
    output reg [47:0] energy2 = 0,

    output reg rx_bit = 0,
    output reg rx_valid = 0,
    output reg signal_detected = 0
);

    // 100 MHz clock
    // 100 kbps bit rate
    localparam BIT_CYCLES = 1000;
    localparam CAL_CYCLES = 10000;

    // FIR outputs scaled back by 2^15
    wire signed [17:0] y1 =
        fir1_data >>> 15;
    wire signed [17:0] y2 =
        fir2_data >>> 15;

    wire signed [35:0] sq1 = y1 * y1;
    wire signed [35:0] sq2 = y2 * y2;

    wire both_valid = fir1_valid && fir2_valid;

    reg [13:0] cal_count = 0;
    reg [9:0] bit_count = 0;

    reg [47:0] cal_acc1 = 0;
    reg [47:0] cal_acc2 = 0;

    reg [47:0] acc1 = 0;
    reg [47:0] acc2 = 0;

    // Approximately twice the noise energy
    // expected in a 600-sample window.
    wire [47:0] threshold1 = noise_floor1 >> 3;
    wire [47:0] threshold2 = noise_floor2 >> 3;

    always @(posedge clk) begin
        rx_valid <= 0;

        if (!cal_done) begin

            // First 250 cycles:
            // allow FIR pipelines to settle.
            if (both_valid) begin

                if (cal_count >= 250 &&
                    cal_count < 9850) begin
                    cal_acc1 <= cal_acc1 + $unsigned(sq1);
                    cal_acc2 <= cal_acc2 + $unsigned(sq2);
                end

                if (cal_count == CAL_CYCLES-1) begin
                    // Store noise calibration results
                    noise_floor1 <= cal_acc1;
                    noise_floor2 <= cal_acc2;

                    cal_done <= 1;
                    bit_count <= 0;
                end
                else begin
                    cal_count <= cal_count + 1'b1;
                end
            end
        end
        else begin

            // Receive one bit every 1000 clocks
            if (bit_count == BIT_CYCLES-1) begin

                energy1 <= acc1;
                energy2 <= acc2;

                // First check if signal is present
                if ((acc1 <= threshold1) &&
                    (acc2 <= threshold2)) begin

                    signal_detected <= 0;
                end
                else begin
                    signal_detected <= 1;

                    if (acc1 > acc2) begin
                        rx_bit <= 0;
                        rx_valid <= 1;
                    end
                    else if (acc2 > acc1) begin
                        rx_bit <= 1;
                        rx_valid <= 1;
                    end
                end

                acc1 <= 0;
                acc2 <= 0;
                bit_count <= 0;
            end
            else begin
                bit_count <= bit_count + 1'b1;

                // Energy window: samples 300 to 899
                if (bit_count >= 300 &&
                    bit_count < 900 &&
                    both_valid) begin

                    acc1 <= acc1 + $unsigned(sq1);
                    acc2 <= acc2 + $unsigned(sq2);

                end
            end
        end
    end
endmodule
