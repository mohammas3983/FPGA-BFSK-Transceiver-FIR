# FPGA BFSK Digital Transceiver & Dual-Band FIR Filters

[![License](https://img.shields.io/badge/License-MIT-blue)](LICENSE)

**English** | [نسخه فارسی (`README.fa.md`)](README.fa.md)

## Overview

Digital Binary Frequency-Shift Keying (BFSK) transceiver implemented in Verilog & Vivado Block Design featuring a phase-increment TX controller (`bfsk_tx_control.v`), noise channel injection (`bfsk_noise_channel.v`), RX buffer (`bfsk_rx_buffer.v`), symbol detector (`bfsk_rx_detector.v`), and dual FIR filter coefficient sets (`FIR_2MHz.coe`, `FIR_12MHz.coe`).

**Technologies:** Verilog, Vivado Block Design, FIR Compiler, DDS, XDC

## Author

**MohammadSadegh Ghasemi** — Isfahan University of Technology (IUT)  
GitHub: [`@mohammas3983`](https://github.com/mohammas3983)
