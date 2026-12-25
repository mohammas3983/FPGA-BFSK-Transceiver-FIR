//Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
//Date        : Sat Oct 31 15:51:20 2026
//Host        : OBSIDIAN running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=11,numReposBlks=11,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=4,numPkgbdBlks=0,bdsource=USER,da_board_cnt=5,da_clkrst_cnt=7,da_ps7_cnt=1,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk_50MHz);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_50MHZ CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_50MHZ, CLK_DOMAIN design_1_clk_in1_0, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input clk_50MHz;

  wire [16:0]bfsk_noise_channel_0_signal_out;
  wire bfsk_noise_channel_0_valid_out;
  wire [7:0]bfsk_rx_buffer_0_data_out;
  wire bfsk_rx_buffer_0_data_ready;
  wire bfsk_rx_detector_0_cal_done;
  wire bfsk_rx_detector_0_rx_bit;
  wire bfsk_rx_detector_0_rx_valid;
  wire [31:0]bfsk_tx_control_0_phase_inc;
  wire bfsk_tx_control_0_phase_valid;
  wire bfsk_tx_control_0_tx_bit;
  wire clk_in1_0_1;
  wire [15:0]dds_compiler_0_m_axis_data_tdata;
  wire dds_compiler_0_m_axis_data_tvalid;
  wire [31:0]fir_compiler_0_m_axis_data_tdata;
  wire fir_compiler_0_m_axis_data_tvalid;
  wire [31:0]fir_compiler_1_m_axis_data_tdata;
  wire fir_compiler_1_m_axis_data_tvalid;
  wire processing_system7_0_FCLK_CLK0;
  wire [0:0]xlconstant_0_dout;
  wire [15:0]xlslice_0_Dout;

  assign clk_in1_0_1 = clk_50MHz;
  design_1_bfsk_noise_channel_0_0 bfsk_noise_channel_0
       (.clk(processing_system7_0_FCLK_CLK0),
        .signal_in(dds_compiler_0_m_axis_data_tdata),
        .signal_out(bfsk_noise_channel_0_signal_out),
        .tx_enable(bfsk_rx_detector_0_cal_done),
        .valid_in(dds_compiler_0_m_axis_data_tvalid),
        .valid_out(bfsk_noise_channel_0_valid_out));
  design_1_bfsk_rx_buffer_0_0 bfsk_rx_buffer_0
       (.clk(processing_system7_0_FCLK_CLK0),
        .data_out(bfsk_rx_buffer_0_data_out),
        .data_ready(bfsk_rx_buffer_0_data_ready),
        .rx_bit(bfsk_rx_detector_0_rx_bit),
        .rx_valid(bfsk_rx_detector_0_rx_valid));
  design_1_bfsk_rx_detector_0_0 bfsk_rx_detector_0
       (.cal_done(bfsk_rx_detector_0_cal_done),
        .clk(processing_system7_0_FCLK_CLK0),
        .fir1_data(fir_compiler_0_m_axis_data_tdata),
        .fir1_valid(fir_compiler_0_m_axis_data_tvalid),
        .fir2_data(fir_compiler_1_m_axis_data_tdata),
        .fir2_valid(fir_compiler_1_m_axis_data_tvalid),
        .rx_bit(bfsk_rx_detector_0_rx_bit),
        .rx_valid(bfsk_rx_detector_0_rx_valid));
  design_1_bfsk_tx_control_0_0 bfsk_tx_control_0
       (.clk(processing_system7_0_FCLK_CLK0),
        .phase_inc(bfsk_tx_control_0_phase_inc),
        .phase_valid(bfsk_tx_control_0_phase_valid),
        .tx_bit(bfsk_tx_control_0_tx_bit),
        .tx_enable(bfsk_rx_detector_0_cal_done));
  design_1_clk_wiz_0 clk_wiz
       (.clk_in1(clk_in1_0_1),
        .clk_out1(processing_system7_0_FCLK_CLK0),
        .reset(xlconstant_0_dout));
  design_1_dds_compiler_0_0 dds_compiler_0
       (.aclk(processing_system7_0_FCLK_CLK0),
        .m_axis_data_tdata(dds_compiler_0_m_axis_data_tdata),
        .m_axis_data_tvalid(dds_compiler_0_m_axis_data_tvalid),
        .s_axis_phase_tdata(bfsk_tx_control_0_phase_inc),
        .s_axis_phase_tvalid(bfsk_tx_control_0_phase_valid));
  design_1_fir_compiler_0_0 fir_compiler_0
       (.aclk(processing_system7_0_FCLK_CLK0),
        .m_axis_data_tdata(fir_compiler_0_m_axis_data_tdata),
        .m_axis_data_tvalid(fir_compiler_0_m_axis_data_tvalid),
        .s_axis_data_tdata(xlslice_0_Dout),
        .s_axis_data_tvalid(bfsk_noise_channel_0_valid_out));
  design_1_fir_compiler_0_1 fir_compiler_1
       (.aclk(processing_system7_0_FCLK_CLK0),
        .m_axis_data_tdata(fir_compiler_1_m_axis_data_tdata),
        .m_axis_data_tvalid(fir_compiler_1_m_axis_data_tvalid),
        .s_axis_data_tdata(xlslice_0_Dout),
        .s_axis_data_tvalid(bfsk_noise_channel_0_valid_out));
  design_1_ila_0_0 ila_0
       (.clk(processing_system7_0_FCLK_CLK0),
        .probe0(dds_compiler_0_m_axis_data_tdata),
        .probe1(dds_compiler_0_m_axis_data_tvalid),
        .probe2(bfsk_tx_control_0_tx_bit),
        .probe3(bfsk_rx_buffer_0_data_out),
        .probe4(bfsk_rx_buffer_0_data_ready));
  design_1_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout));
  design_1_xlslice_0_0 xlslice_0
       (.Din(bfsk_noise_channel_0_signal_out),
        .Dout(xlslice_0_Dout));
endmodule
