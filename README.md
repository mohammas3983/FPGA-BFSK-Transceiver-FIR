<div align="center">
  <img src="docs/banner.svg" alt="FPGA BFSK Transceiver Banner" width="100%" />

  <br/><br/>

  [![Vivado](https://img.shields.io/badge/Xilinx%20Vivado-Block%20Design-E01E5A?style=for-the-badge&logo=xilinx&logoColor=white)](#getting-started)
  [![Board](https://img.shields.io/badge/Board-ALINX%20AC7020-2EA44F?style=for-the-badge)](#hardware-constraints)
  [![Modulation](https://img.shields.io/badge/Modulation-BFSK%20%282%20%2F%2012%20MHz%29-38BDF8?style=for-the-badge)](#tx-modulator--dds-tuning-words)
  [![Channel](https://img.shields.io/badge/Noise-16--bit%20LFSR%200xACE1-F59E0B?style=for-the-badge)](#lfsr-noise-channel-model)
  [![License](https://img.shields.io/badge/License-MIT-6366F1?style=for-the-badge)](LICENSE)

  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی (مستندات کامل)</a></p>
</div>

---

## Project Overview

A complete **digital Binary Frequency-Shift Keying (BFSK) transceiver** implemented on an **ALINX AC7020 (Zynq-7020)** FPGA using **Verilog HDL**, **Xilinx DDS Compiler**, **Dual FIR Compiler IP cores**, and **ILA probing**.

The design performs a full baseband-to-carrier loopback entirely on-chip:
1. **Packet Framing & TX Control (`bfsk_tx_control.v`)** — transmits a 16-bit frame (`PREAMBLE + PAYLOAD`) at `1,000` clock cycles per symbol.
2. **DDS Carrier Synthesis** — switches phase increments cleanly between **`f₀ = 2 MHz`** (bit `0`) and **`f₁ = 12 MHz`** (bit `1`).
3. **Synthetic Noise Channel (`bfsk_noise_channel.v`)** — injects zero-mean pseudo-random noise from a 16-bit maximal-length LFSR (`0xACE1`).
4. **Dual-Band FIR Matched Filtering** — parallel `2 MHz` (`FIR_2MHz.coe`) and `12 MHz` (`FIR_12MHz.coe`) bandpass filters separate the two tones.
5. **Auto-Calibrated Energy Detector (`bfsk_rx_detector.v`)** — measures the idle noise floor over **`10,000` cycles**, computes adaptive thresholds (`noise_floor >> 3`), and decides each symbol by comparing squared branch energies.
6. **Preamble Sync & Deserializer (`bfsk_rx_buffer.v`)** — locks onto the 8-bit preamble (`10110101`) and outputs the recovered 8-bit payload (`data_out`, `data_ready`).

---

## System Architecture

<div align="center">
  <img src="docs/architecture.svg" alt="BFSK Dual-FIR Transceiver Architecture" width="100%" />
</div>

---

## Packet Frame Format & DDS Tuning Words

### 16-Bit Transmitted Frame (`bfsk_tx_control.v`)

```text
  MSB                                                                     LSB
 ┌────────────────────────────────────┬────────────────────────────────────┐
 │         PREAMBLE (8 bits)          │          PAYLOAD (8 bits)          │
 │            1011_0101               │             0110_0011              │
 │            (0xB5)                  │             (0x63)                 │
 └────────────────────────────────────┴────────────────────────────────────┘
          Transmitted MSB-first • 1,000 clock cycles per bit
```

### DDS Phase Increments (32-Bit Tuning Words)

| Bit Value | Symbol Frequency | Hex Tuning Word (`phase_inc`) | Formula Reference |
| :---: | :---: | :---: | :---: |
| **`0`** | **`2 MHz`** | `32'h051EB852` | `round(2³² × 2 / 50) = 85,899,346` |
| **`1`** | **`12 MHz`** | `32'h1EB851EC` | `round(2³² × 12 / 50) = 515,396,076` (50 MHz base) |

---

## LFSR Noise Channel Model (`bfsk_noise_channel.v`)

- **Seed:** `16'hACE1`
- **Feedback Polynomial (taps 15, 13, 12, 10):**
  ```verilog
  wire feedback = lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10];
  ```
- **Zero-Mean Signed Noise:** `noise = $signed({1'b0, lfsr[7:0]}) - 9'sd128` → range `[-128, +127]`
- **Output Signal:** 17-bit signed sum `sine + noise` when `tx_enable == 1`, or pure `noise` when `tx_enable == 0` (used for receiver noise-floor calibration!).

---

## Auto-Calibrated Non-Coherent Energy Detector (`bfsk_rx_detector.v`)

| Stage | Parameter | Operation |
| --- | :---: | --- |
| **Calibration** | `CAL_CYCLES = 10000` | Integrates squared branch outputs (`y₁²`, `y₂²`) over samples `[250 .. 9850)` while TX is silent to avoid FIR transient bias. |
| **Scaling** | `>>> 15` | Shifts 32-bit signed FIR outputs right by 15 bits to 18-bit signed values before squaring (`36-bit` product). |
| **Threshold** | `>> 3` | Sets adaptive energy threshold `threshold = noise_floor >> 3` (matching 1,000-cycle bit window vs ~9,600-cycle cal window). |
| **Detection** | `BIT_CYCLES = 1000` | Compares accumulated `energy1` (2 MHz) vs `energy2` (12 MHz) to emit `rx_bit`, `rx_valid`, and `signal_detected`. |

---

## Complete RTL Module Reference

| Module | Key Ports | Role |
| --- | --- | --- |
| `bfsk_tx_control` | `clk`, `tx_enable`, `phase_inc[31:0]`, `phase_valid`, `tx_bit` | Frame serializer & DDS tuning-word multiplexer |
| `bfsk_noise_channel` | `clk`, `tx_enable`, `signal_in[15:0]`, `valid_in`, `signal_out[16:0]`, `valid_out` | 16-bit LFSR AWGN-like noise adder |
| `bfsk_rx_detector` | `fir1_data/valid`, `fir2_data/valid`, `cal_done`, `noise_floor1/2`, `energy1/2`, `rx_bit`, `rx_valid`, `signal_detected` | Noise-floor calibration & non-coherent energy decision |
| `bfsk_rx_buffer` | `rx_bit`, `rx_valid`, `data_out[7:0]`, `data_ready` | Sliding 8-bit preamble matcher (`0xB5`) & byte deserializer |

---

## Hardware Constraints (`board.xdc`)

| Signal | Pin | I/O Standard | Clock Period |
| --- | :---: | :---: | :---: |
| `clk_50MHz` | `U18` | `LVCMOS33` | `20.000 ns` (50.000 MHz) |

---

## Getting Started

1. Open Vivado and recreate the block design using `project_1.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl` or add `project_1.srcs/sources_1/bd/design_1/design_1.bd`.
2. Load `FIR_2MHz.coe` and `FIR_12MHz.coe` into the two Xilinx `FIR Compiler` IP instances.
3. Attach the `ILA` probe core to inspect `tx_bit`, `signal_out`, `energy1/2`, `rx_bit`, `data_out`, and `data_ready` in real time.
4. Keep `tx_enable = 0` for the first `10,000` valid cycles so `cal_done` asserts before transmitting.

---

<div align="center">
  <strong>MohammadSadegh Ghasemi</strong> — Isfahan University of Technology (IUT)<br/>
  GitHub: <a href="https://github.com/mohammas3983">@mohammas3983</a>
</div>
