<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="فرستنده و گیرنده دیجیتال BFSK با دو فیلتر FIR روی FPGA" width="100%" />
  <br/><br/>
  <a href="#فهرست-کامل-فایل‌ها"><img alt="Files" src="https://img.shields.io/badge/Files-27-34d399?style=for-the-badge" /></a>
  <a href="#مرجع-ماژول‌های-rtl"><img alt="HDL" src="https://img.shields.io/badge/HDL-8-a78bfa?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>
  <p><strong>فارسی</strong> | <a href="README.md">English Documentation (مستندات کامل)</a></p>

</div>

---

## معرفی جامع پروژه

فرستنده و گیرنده دیجیتال BFSK کامل روی برد ALINX AC7020 شامل فریم ۱۶بیتی (`0xB5/0x63`)، تولید فرکانس DDS (`2 MHz` و `12 MHz`)، کانال نویزی LFSR (`0xACE1`)، دو فیلتر FIR موازی، آشکارساز انرژی خودکالیبره (`10,000` سیکل) و سنکرون‌ساز Preamble.

تمام جداول ماژول‌ها، پورت‌ها، پارامترها، قیدهای `.xdc`، آمار فایل‌های `.coe/.mem` و هش‌های SHA-256 **مستقیماً از سورس واقعی داخل مخزن استخراج شده‌اند**.

---

## آمار و ساختار مخزن

| شاخص | مقدار |
| --- | :---: |
| **کل فایل‌های تمیز** | `27` |
| **فایل‌های Verilog / SystemVerilog** | `8` |
| **فایل‌های VHDL** | `0` |
| **فایل‌های قید XDC** | `7` |
| **فایل‌های حافظه/ضریب (`.coe/.mem`)** | `2` |
| **اسکریپت‌های Python / TCL / MATLAB** | `5` |
| **گزارش‌های PDF** | `0` |
| **مجموع خطوط کد (HDL + اسکریپت)** | `1,109` |
| **حجم کل مخزن** | `103.9 KB` |

## دیاگرام معماری

<div align="center"><img src="docs/architecture.svg" width="100%" /></div>

---

## مرجع ماژول‌های RTL

### 1. ماژول `design_1_wrapper` — [`project_1.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v`](project_1.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v) (`20` خط | SHA-256: `cccd9278`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk_50MHz` |

### 2. ماژول `design_1_xlconstant_0_0` — [`project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv`](project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv) (`86` خط | SHA-256: `64ba8b20`)

### 3. ماژول `design_1_xlconstant_0_0` — [`project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv`](project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv) (`86` خط | SHA-256: `64ba8b20`)

### 4. ماژول `design_1_xlconstant_0_0` — [`project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv`](project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv) (`86` خط | SHA-256: `64ba8b20`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `output` | `wire` | `[0 : 0 ]` | `dout` |

### 5. ماژول `design_1` — [`project_1.srcs/sources_1/bd/design_1/sim/design_1.v`](project_1.srcs/sources_1/bd/design_1/sim/design_1.v) (`101` خط | SHA-256: `3f4a499e`)

### 6. ماژول `design_1` — [`project_1.srcs/sources_1/bd/design_1/synth/design_1.v`](project_1.srcs/sources_1/bd/design_1/synth/design_1.v) (`101` خط | SHA-256: `3f4a499e`)

### 7. ماژول `bfsk_noise_channel` — [`project_1.srcs/sources_1/new/bfsk_noise_channel.v`](project_1.srcs/sources_1/new/bfsk_noise_channel.v) (`56` خط | SHA-256: `9ea145f9`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `tx_enable` |
| `input` | `wire` | `[15:0]` | `signal_in` |
| `input` | `wire` | `1-bit` | `valid_in` |
| `output` | `reg signed` | `[16:0]` | `signal_out` |
| `output` | `reg` | `1-bit` | `valid_out` |

### 8. ماژول `bfsk_rx_buffer` — [`project_1.srcs/sources_1/new/bfsk_rx_buffer.v`](project_1.srcs/sources_1/new/bfsk_rx_buffer.v) (`87` خط | SHA-256: `da454bc3`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rx_bit` |
| `input` | `wire` | `1-bit` | `rx_valid` |

### 9. ماژول `bfsk_rx_detector` — [`project_1.srcs/sources_1/new/bfsk_rx_detector.v`](project_1.srcs/sources_1/new/bfsk_rx_detector.v) (`147` خط | SHA-256: `11ada0d3`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire signed` | `[31:0]` | `fir1_data` |
| `input` | `wire signed` | `[31:0]` | `fir2_data` |
| `input` | `wire` | `1-bit` | `fir1_valid` |
| `input` | `wire` | `1-bit` | `fir2_valid` |

### 10. ماژول `bfsk_tx_control` — [`project_1.srcs/sources_1/new/bfsk_tx_control.v`](project_1.srcs/sources_1/new/bfsk_tx_control.v) (`68` خط | SHA-256: `f7dcfba6`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `tx_enable` |
| `output` | `wire` | `[31:0]` | `phase_inc` |
| `output` | `wire` | `1-bit` | `phase_valid` |
| `output` | `wire` | `1-bit` | `tx_bit` |

---

## فهرست کامل فایل‌ها

| # | مسیر فایل | نوع | حجم | SHA-256 |
| :---: | --- | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | `0.5 KB` | `bad346e4` |
| 2 | [`docs/architecture.svg`](docs/architecture.svg) | `.svg` | `4.5 KB` | `5c43ca7a` |
| 3 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | `3.0 KB` | `8d7c96e1` |
| 4 | [`FIR_12MHz.coe`](FIR_12MHz.coe) | `.coe` | `1.0 KB` | `f2293d6a` |
| 5 | [`FIR_2MHz.coe`](FIR_2MHz.coe) | `.coe` | `0.9 KB` | `50d68293` |
| 6 | [`LICENSE`](LICENSE) | `—` | `1.1 KB` | `866df8cf` |
| 7 | [`project_1.srcs/constrs_1/new/board.xdc`](project_1.srcs/constrs_1/new/board.xdc) | `.xdc` | `0.2 KB` | `9548d098` |
| 8 | [`project_1.srcs/sources_1/bd/design_1/design_1.bd`](project_1.srcs/sources_1/bd/design_1/design_1.bd) | `.bd` | `20.1 KB` | `81c1e0f4` |
| 9 | [`project_1.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v`](project_1.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v) | `.v` | `0.7 KB` | `cccd9278` |
| 10 | [`project_1.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](project_1.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) | `.tcl` | `17.5 KB` | `cc3f4713` |
| 11 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0.xdc) | `.xdc` | `2.7 KB` | `1c65051b` |
| 12 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0_board.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0_board.xdc) | `.xdc` | `0.1 KB` | `7ad209b6` |
| 13 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_0/constraints/fir_compiler_v7_2.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_0/constraints/fir_compiler_v7_2.xdc) | `.xdc` | `0.3 KB` | `f12d20bb` |
| 14 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_1/constraints/fir_compiler_v7_2.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_1/constraints/fir_compiler_v7_2.xdc) | `.xdc` | `0.3 KB` | `f12d20bb` |
| 15 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc) | `.xdc` | `21.8 KB` | `9444516b` |
| 16 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc) | `.xdc` | `7.4 KB` | `2fb4f5ac` |
| 17 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv`](project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv) | `.sv` | `3.1 KB` | `64ba8b20` |
| 18 | [`project_1.srcs/sources_1/bd/design_1/sim/design_1.v`](project_1.srcs/sources_1/bd/design_1/sim/design_1.v) | `.v` | `4.9 KB` | `3f4a499e` |
| 19 | [`project_1.srcs/sources_1/bd/design_1/synth/design_1.v`](project_1.srcs/sources_1/bd/design_1/synth/design_1.v) | `.v` | `4.9 KB` | `3f4a499e` |
| 20 | [`project_1.srcs/sources_1/bd/mref/bfsk_noise_channel/xgui/bfsk_noise_channel_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_noise_channel/xgui/bfsk_noise_channel_v1_0.tcl) | `.tcl` | `0.2 KB` | `e0725b60` |
| 21 | [`project_1.srcs/sources_1/bd/mref/bfsk_rx_buffer/xgui/bfsk_rx_buffer_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_rx_buffer/xgui/bfsk_rx_buffer_v1_0.tcl) | `.tcl` | `0.2 KB` | `e0725b60` |
| 22 | [`project_1.srcs/sources_1/bd/mref/bfsk_rx_detector/xgui/bfsk_rx_detector_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_rx_detector/xgui/bfsk_rx_detector_v1_0.tcl) | `.tcl` | `0.2 KB` | `e0725b60` |
| 23 | [`project_1.srcs/sources_1/bd/mref/bfsk_tx_control/xgui/bfsk_tx_control_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_tx_control/xgui/bfsk_tx_control_v1_0.tcl) | `.tcl` | `0.2 KB` | `e0725b60` |
| 24 | [`project_1.srcs/sources_1/new/bfsk_noise_channel.v`](project_1.srcs/sources_1/new/bfsk_noise_channel.v) | `.v` | `1.2 KB` | `9ea145f9` |
| 25 | [`project_1.srcs/sources_1/new/bfsk_rx_buffer.v`](project_1.srcs/sources_1/new/bfsk_rx_buffer.v) | `.v` | `2.0 KB` | `da454bc3` |
| 26 | [`project_1.srcs/sources_1/new/bfsk_rx_detector.v`](project_1.srcs/sources_1/new/bfsk_rx_detector.v) | `.v` | `3.7 KB` | `11ada0d3` |
| 27 | [`project_1.srcs/sources_1/new/bfsk_tx_control.v`](project_1.srcs/sources_1/new/bfsk_tx_control.v) | `.v` | `1.5 KB` | `f7dcfba6` |

---

## راهنمای اجرا و عیب‌یابی

- فایل‌های RTL و تست‌بنچ‌ها را در یک پروژه Vivado هدف قرار داده و `Behavioral Simulation` یا `Synthesis → Implementation → Bitstream` را اجرا کنید.
- هشدار `ZPS7-1` در طراحی‌های تمام-PL روی Zynq-7000 طبیعی است و مانع پروگرم کردن از طریق JTAG نیست.
- تمام پوشه‌های بیلد سنگین Vivado و `ipshared/` توسط `.gitignore` حذف شده‌اند.

---

<div align="center"><strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a> | لایسنس MIT</div>
</div>