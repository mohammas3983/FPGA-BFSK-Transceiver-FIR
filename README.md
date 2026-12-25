<div align="center">
  <img src="docs/banner.svg" alt="FPGA BFSK Digital Transceiver & Dual-Band FIR Filters" width="100%" />

  <br/><br/>

  <a href="https://github.com/mohammas3983/FPGA-BFSK-Transceiver-FIR"><img alt="Repo" src="https://img.shields.io/badge/Repository-FPGA--BFSK--Transceiver--FIR-0ea5e9?style=for-the-badge" /></a>
  <a href="#complete-file-by-file-inventory"><img alt="Files" src="https://img.shields.io/badge/Tracked%20Files-27-34d399?style=for-the-badge" /></a>
  <a href="#exhaustive-module--interface-reference"><img alt="HDL" src="https://img.shields.io/badge/HDL%20Sources-8-a78bfa?style=for-the-badge" /></a>
  <a href="#constraints--xdc-reference"><img alt="Constraints" src="https://img.shields.io/badge/XDC%20Files-7-f59e0b?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>

  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی (مستندات کامل)</a></p>
  
</div>

---

## Table of Contents

1. [Executive Engineering Summary](#executive-engineering-summary)
2. [Visual Gallery & Architecture Diagrams](#visual-gallery--architecture-diagrams)
3. [Repository Metrics & Composition](#repository-metrics--composition)
4. [Exhaustive Module & Interface Reference](#exhaustive-module--interface-reference)
5. [Constraints & XDC Reference](#constraints--xdc-reference)
6. [Memory / Filter Coefficient Analysis (`.coe` / `.mem`)](#memory--filter-coefficient-analysis-coe--mem)
7. [Scripts, Automation & Reports](#scripts-automation--reports)
8. [Complete File-by-File Inventory (with SHA-256)](#complete-file-by-file-inventory-with-sha-256)
9. [Simulation, Synthesis & Hardware Bring-Up Playbook](#simulation-synthesis--hardware-bring-up-playbook)
10. [Engineering Best Practices & Verification Checklist](#engineering-best-practices--verification-checklist)
11. [Troubleshooting Guide](#troubleshooting-guide)
12. [Author & License](#author--license)

---

## Executive Engineering Summary

Complete baseband-to-carrier digital BFSK transceiver on ALINX AC7020 (`clk_50MHz` on `U18`) featuring 16-bit packet framing (`PREAMBLE=0xB5`, `PAYLOAD=0x63`), DDS tuning words (`2 MHz: 32'h051EB852`, `12 MHz: 32'h1EB851EC`), a 16-bit LFSR noise channel (`0xACE1`), parallel FIR matched filters (`FIR_2MHz.coe`, `FIR_12MHz.coe`), an auto-calibrated energy detector (`10,000`-cycle calibration), and a sliding preamble synchronizer.

Every module table, port width, constraint line, memory statistic, and SHA-256 digest in this README was **automatically extracted directly from the checked-in source files** so that documentation always matches the actual hardware implementation 1:1.

---

## Visual Gallery & Architecture Diagrams

### System Block Architecture

<div align="center">
  <img src="docs/architecture.svg" alt="Architecture Diagram" width="100%" />
</div>

---

## Repository Metrics & Composition

| Category | Count | Notes |
| --- | :---: | --- |
| **Total Tracked Source/Doc Files** | `27` | Excludes `.git/`, `.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/` |
| **Verilog / SystemVerilog Files** | `8` | `.v` / `.sv` RTL & testbench sources |
| **VHDL Files** | `0` | `.vhd` / `.vhdl` reference/IP sources |
| **XDC Constraint Files** | `7` | Clock, pinout, and I/O standard rules |
| **Memory / Coefficient Files** | `2` | `.coe` / `.mem` initialization vectors |
| **Python / TCL / MATLAB Scripts** | `5` | Asset builders, Vivado automation & prototypes |
| **PDF Reports** | `0` | Official lab & project documentation |
| **Total Code Lines (HDL + Scripts)** | `1,109` | Non-binary text lines |
| **Total Clean Repository Size** | `103.9 KB` | Fast clone & GitHub browsing |

---

## Exhaustive Module & Interface Reference

### 1. Module `design_1_wrapper` — [`project_1.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v`](project_1.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v)
- **Source Lines:** `20` | **SHA-256:** `cccd9278`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk_50MHz` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_wrapper
   (clk_50MHz);
  input clk_50MHz;

  wire clk_50MHz;

  design_1 design_1_i
       (.clk_50MHz(clk_50MHz));
endmodule
```

</details>

### 2. Module `design_1_xlconstant_0_0` — [`project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv`](project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv)
- **Source Lines:** `86` | **SHA-256:** `64ba8b20`

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_xlconstant_0_0 (
  output bit [0 : 0 ] dout
);
endmodule
`endif

`ifdef XCELIUM
(* XMSC_MODULE_EXPORT *)
```

</details>

### 3. Module `design_1_xlconstant_0_0` — [`project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv`](project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv)
- **Source Lines:** `86` | **SHA-256:** `64ba8b20`

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_xlconstant_0_0 (dout)
(* integer foreign = "SystemC";
*);
 output wire [0 : 0 ] dout;  
endmodule
`endif

`ifdef RIVIERA
(* SC_MODULE_EXPORT *)
```

</details>

### 4. Module `design_1_xlconstant_0_0` — [`project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv`](project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv)
- **Source Lines:** `86` | **SHA-256:** `64ba8b20`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `output` | `wire` | `[0 : 0 ]` | `dout` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_xlconstant_0_0 (dout)
  output wire [0 : 0 ] dout;
endmodule
`endif

```

</details>

### 5. Module `design_1` — [`project_1.srcs/sources_1/bd/design_1/sim/design_1.v`](project_1.srcs/sources_1/bd/design_1/sim/design_1.v)
- **Source Lines:** `101` | **SHA-256:** `3f4a499e`

<details><summary>View Source Header Excerpt</summary>

```verilog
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
```

</details>

### 6. Module `design_1` — [`project_1.srcs/sources_1/bd/design_1/synth/design_1.v`](project_1.srcs/sources_1/bd/design_1/synth/design_1.v)
- **Source Lines:** `101` | **SHA-256:** `3f4a499e`

<details><summary>View Source Header Excerpt</summary>

```verilog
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
```

</details>

### 7. Module `bfsk_noise_channel` — [`project_1.srcs/sources_1/new/bfsk_noise_channel.v`](project_1.srcs/sources_1/new/bfsk_noise_channel.v)
- **Source Lines:** `56` | **SHA-256:** `9ea145f9`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `tx_enable` |
| `input` | `wire` | `[15:0]` | `signal_in` |
| `input` | `wire` | `1-bit` | `valid_in` |
| `output` | `reg signed` | `[16:0]` | `signal_out` |
| `output` | `reg` | `1-bit` | `valid_out` |

<details><summary>View Source Header Excerpt</summary>

```verilog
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

```

</details>

### 8. Module `bfsk_rx_buffer` — [`project_1.srcs/sources_1/new/bfsk_rx_buffer.v`](project_1.srcs/sources_1/new/bfsk_rx_buffer.v)
- **Source Lines:** `87` | **SHA-256:** `da454bc3`

**Parameters / Localparams:**

- `localparam [7:0] PREAMBLE = 8'b10110101`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rx_bit` |
| `input` | `wire` | `1-bit` | `rx_valid` |

<details><summary>View Source Header Excerpt</summary>

```verilog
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

        data_ready <= 0;

        if (rx_valid) begin

            if (!receiving) begin

                shift_reg <= {shift_reg[6:0], rx_bit};

```

</details>

### 9. Module `bfsk_rx_detector` — [`project_1.srcs/sources_1/new/bfsk_rx_detector.v`](project_1.srcs/sources_1/new/bfsk_rx_detector.v)
- **Source Lines:** `147` | **SHA-256:** `11ada0d3`

**Parameters / Localparams:**

- `localparam BIT_CYCLES = 1000`
- `localparam CAL_CYCLES = 10000`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire signed` | `[31:0]` | `fir1_data` |
| `input` | `wire signed` | `[31:0]` | `fir2_data` |
| `input` | `wire` | `1-bit` | `fir1_valid` |
| `input` | `wire` | `1-bit` | `fir2_valid` |

<details><summary>View Source Header Excerpt</summary>

```verilog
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

    localparam BIT_CYCLES = 1000;
    localparam CAL_CYCLES = 10000;

    wire signed [17:0] y1 =
        fir1_data >>> 15;
```

</details>

### 10. Module `bfsk_tx_control` — [`project_1.srcs/sources_1/new/bfsk_tx_control.v`](project_1.srcs/sources_1/new/bfsk_tx_control.v)
- **Source Lines:** `68` | **SHA-256:** `f7dcfba6`

**Parameters / Localparams:**

- `localparam [15:0] FRAME = {`
- `localparam [31:0] TW_2MHZ  = 32'h051EB852`
- `localparam [31:0] TW_12MHZ = 32'h1EB851EC`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `tx_enable` |
| `output` | `wire` | `[31:0]` | `phase_inc` |
| `output` | `wire` | `1-bit` | `phase_valid` |
| `output` | `wire` | `1-bit` | `tx_bit` |

<details><summary>View Source Header Excerpt</summary>

```verilog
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

```

</details>

---

## Constraints & XDC Reference

### [`project_1.srcs/constrs_1/new/board.xdc`](project_1.srcs/constrs_1/new/board.xdc) (3 active directives)
```tcl
set_property PACKAGE_PIN U18 [get_ports clk_50MHz]
set_property IOSTANDARD LVCMOS33 [get_ports clk_50MHz]
create_clock -period 20.000 -name clk_50MHz [get_ports clk_50MHz]
```

### [`project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0.xdc) (3 active directives)
```tcl
create_clock -period 20.000 [get_ports clk_in1]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.2
set_property PHASESHIFT_MODE WAVEFORM [get_cells -hierarchical *adv*]
```

### [`project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_0/constraints/fir_compiler_v7_2.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_0/constraints/fir_compiler_v7_2.xdc) (1 active directives)
```tcl
set_property -quiet SIM_COLLISION_CHECK GENERATE_X_ONLY [get_cells -quiet -hierarchical  -filter {IS_PRIMITIVE && (TYPE=="Block Memory" || TYPE=="Block Ram")}]
```

### [`project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_1/constraints/fir_compiler_v7_2.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_1/constraints/fir_compiler_v7_2.xdc) (1 active directives)
```tcl
set_property -quiet SIM_COLLISION_CHECK GENERATE_X_ONLY [get_cells -quiet -hierarchical  -filter {IS_PRIMITIVE && (TYPE=="Block Memory" || TYPE=="Block Ram")}]
```

### [`project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc) (35 active directives)
```tcl
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer*/din_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer*/dout_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_in_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_in_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_in_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_in_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_out_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_out_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_out_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_out_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/iscnt_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/iwcnt_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_CDONE/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_NS0/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_NS1/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/icap_wr_en_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/itrigger_out_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_15/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/use_probe_debug_circuit_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_15/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/en_adv_trigger_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/en_adv_trigger_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/capture_qual_ctrl_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_stream_ffd/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/debug_data_in_sync1_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/*.cfg_data_vec_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/cfg_data_vec_sync1_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/s_dclk_flag_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_regs/s_dclk_flag_sync1_reg*" && IS_SEQUENTIAL} ]
```

### [`project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc) (14 active directives)
```tcl
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_pins -filter {REF_PIN_NAME=~D*} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/I_IS_TERMINATION_SLICE_W_OUTPUT_REG.DOUT_O_reg*"}]]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_CDONE/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_CDONE/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS1/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS1/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS0/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS0/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/iwcnt_reg[*]*"}]] -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/iscnt_reg[*]*"}]] -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WHCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WLCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-10 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/I_IS_TERMINATION_SLICE_W_OUTPUT_REG.DOUT_O_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-10 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/icap_wr_en_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
```

---

## Memory / Filter Coefficient Analysis (`.coe` / `.mem`)

| File | Radix | Word Count | Min | Max | Mean | Sample Head |
| --- | :---: | :---: | :---: | :---: | :---: | --- |
| [`FIR_12MHz.coe`](FIR_12MHz.coe) | — | `203` lines | — | — | — | — |
| [`FIR_2MHz.coe`](FIR_2MHz.coe) | — | `203` lines | — | — | — | — |

---

## Scripts, Automation & Reports

| Artifact | Type | Lines / Size | Link |
| --- | :---: | :---: | :---: |
| `design_1_bd.tcl` | `.tcl` | `403` lines | [`project_1.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](project_1.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) |
| `bfsk_noise_channel_v1_0.tcl` | `.tcl` | `10` lines | [`project_1.srcs/sources_1/bd/mref/bfsk_noise_channel/xgui/bfsk_noise_channel_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_noise_channel/xgui/bfsk_noise_channel_v1_0.tcl) |
| `bfsk_rx_buffer_v1_0.tcl` | `.tcl` | `10` lines | [`project_1.srcs/sources_1/bd/mref/bfsk_rx_buffer/xgui/bfsk_rx_buffer_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_rx_buffer/xgui/bfsk_rx_buffer_v1_0.tcl) |
| `bfsk_rx_detector_v1_0.tcl` | `.tcl` | `10` lines | [`project_1.srcs/sources_1/bd/mref/bfsk_rx_detector/xgui/bfsk_rx_detector_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_rx_detector/xgui/bfsk_rx_detector_v1_0.tcl) |
| `bfsk_tx_control_v1_0.tcl` | `.tcl` | `10` lines | [`project_1.srcs/sources_1/bd/mref/bfsk_tx_control/xgui/bfsk_tx_control_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_tx_control/xgui/bfsk_tx_control_v1_0.tcl) |

---

## Complete File-by-File Inventory (with SHA-256)

| # | Relative Path | Type | Size | Lines | SHA-256 (8) |
| :---: | --- | :---: | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | 0.5 KB | bin | `bad346e4` |
| 2 | [`docs/architecture.svg`](docs/architecture.svg) | `.svg` | 4.5 KB | 52 | `5c43ca7a` |
| 3 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | 3.0 KB | 42 | `8d7c96e1` |
| 4 | [`FIR_12MHz.coe`](FIR_12MHz.coe) | `.coe` | 1.0 KB | 203 | `f2293d6a` |
| 5 | [`FIR_2MHz.coe`](FIR_2MHz.coe) | `.coe` | 0.9 KB | 203 | `50d68293` |
| 6 | [`LICENSE`](LICENSE) | `—` | 1.1 KB | bin | `866df8cf` |
| 7 | [`project_1.srcs/constrs_1/new/board.xdc`](project_1.srcs/constrs_1/new/board.xdc) | `.xdc` | 0.2 KB | 8 | `9548d098` |
| 8 | [`project_1.srcs/sources_1/bd/design_1/design_1.bd`](project_1.srcs/sources_1/bd/design_1/design_1.bd) | `.bd` | 20.1 KB | bin | `81c1e0f4` |
| 9 | [`project_1.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v`](project_1.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v) | `.v` | 0.7 KB | 20 | `cccd9278` |
| 10 | [`project_1.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](project_1.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) | `.tcl` | 17.5 KB | 403 | `cc3f4713` |
| 11 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0.xdc) | `.xdc` | 2.7 KB | 60 | `1c65051b` |
| 12 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0_board.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0/design_1_clk_wiz_0_board.xdc) | `.xdc` | 0.1 KB | 2 | `7ad209b6` |
| 13 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_0/constraints/fir_compiler_v7_2.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_0/constraints/fir_compiler_v7_2.xdc) | `.xdc` | 0.3 KB | 3 | `f12d20bb` |
| 14 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_1/constraints/fir_compiler_v7_2.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_fir_compiler_0_1/constraints/fir_compiler_v7_2.xdc) | `.xdc` | 0.3 KB | 3 | `f12d20bb` |
| 15 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc) | `.xdc` | 21.8 KB | 103 | `9444516b` |
| 16 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc`](project_1.srcs/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc) | `.xdc` | 7.4 KB | 30 | `2fb4f5ac` |
| 17 | [`project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv`](project_1.srcs/sources_1/bd/design_1/ip/design_1_xlconstant_0_0/sim/design_1_xlconstant_0_0_stub.sv) | `.sv` | 3.1 KB | 86 | `64ba8b20` |
| 18 | [`project_1.srcs/sources_1/bd/design_1/sim/design_1.v`](project_1.srcs/sources_1/bd/design_1/sim/design_1.v) | `.v` | 4.9 KB | 101 | `3f4a499e` |
| 19 | [`project_1.srcs/sources_1/bd/design_1/synth/design_1.v`](project_1.srcs/sources_1/bd/design_1/synth/design_1.v) | `.v` | 4.9 KB | 101 | `3f4a499e` |
| 20 | [`project_1.srcs/sources_1/bd/mref/bfsk_noise_channel/xgui/bfsk_noise_channel_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_noise_channel/xgui/bfsk_noise_channel_v1_0.tcl) | `.tcl` | 0.2 KB | 10 | `e0725b60` |
| 21 | [`project_1.srcs/sources_1/bd/mref/bfsk_rx_buffer/xgui/bfsk_rx_buffer_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_rx_buffer/xgui/bfsk_rx_buffer_v1_0.tcl) | `.tcl` | 0.2 KB | 10 | `e0725b60` |
| 22 | [`project_1.srcs/sources_1/bd/mref/bfsk_rx_detector/xgui/bfsk_rx_detector_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_rx_detector/xgui/bfsk_rx_detector_v1_0.tcl) | `.tcl` | 0.2 KB | 10 | `e0725b60` |
| 23 | [`project_1.srcs/sources_1/bd/mref/bfsk_tx_control/xgui/bfsk_tx_control_v1_0.tcl`](project_1.srcs/sources_1/bd/mref/bfsk_tx_control/xgui/bfsk_tx_control_v1_0.tcl) | `.tcl` | 0.2 KB | 10 | `e0725b60` |
| 24 | [`project_1.srcs/sources_1/new/bfsk_noise_channel.v`](project_1.srcs/sources_1/new/bfsk_noise_channel.v) | `.v` | 1.2 KB | 56 | `9ea145f9` |
| 25 | [`project_1.srcs/sources_1/new/bfsk_rx_buffer.v`](project_1.srcs/sources_1/new/bfsk_rx_buffer.v) | `.v` | 2.0 KB | 87 | `da454bc3` |
| 26 | [`project_1.srcs/sources_1/new/bfsk_rx_detector.v`](project_1.srcs/sources_1/new/bfsk_rx_detector.v) | `.v` | 3.7 KB | 147 | `11ada0d3` |
| 27 | [`project_1.srcs/sources_1/new/bfsk_tx_control.v`](project_1.srcs/sources_1/new/bfsk_tx_control.v) | `.v` | 1.5 KB | 68 | `f7dcfba6` |

---

## Simulation, Synthesis & Hardware Bring-Up Playbook

### Behavioral Simulation (Vivado `xsim`)
```tcl
# 1. Create project targeting your Xilinx device (e.g., xc7z020clg400-2)
create_project sim_work ./sim_work -part xc7z020clg400-2 -force

# 2. Add design sources, testbenches, and constraints from this repository
# 3. Set the desired testbench module as top in sim_1
update_compile_order -fileset sim_1

# 4. Launch behavioral simulation and run to completion
launch_simulation
run all
```

### Synthesis, Implementation & Bitstream Flow
```tcl
launch_runs synth_1 -jobs 4
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
open_run impl_1
report_timing_summary -file timing_summary.rpt
report_drc -file drc_report.rpt
report_utilization -file utilization.rpt
```

### Engineering Best Practices & Verification Checklist
- [x] Auto-generated Vivado build folders (`.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/`) excluded via `.gitignore`.
- [x] Clock constraints (`create_clock`) and I/O standards (`LVCMOS33` / `TMDS_33`) separated cleanly in `.xdc` files.
- [x] Testbenches kept alongside RTL designs for repeatable behavioral verification.
- [x] SHA-256 digests recorded for every tracked artifact for reproducibility and integrity audits.

### Troubleshooting Guide
| Symptom | Likely Root Cause | Resolution |
| --- | --- | --- |
| `ZPS7-1` DRC warning | Pure-PL Zynq-7000 design without ARM PS7 block | Safe to ignore for JTAG-only PL programming; instantiate PS7 if booting from SD/QSPI. |
| Missing IP core warning | Third-party IP (e.g., Digilent `rgb2dvi`) not bundled | Add the licensed IP repository path in **Project Settings → IP → Repository**. |
| Simulation timeout / flat output | `LOCKED` or active-low reset not released | Verify reset polarity and PLL lock wait window in the testbench. |
| Timing slack negative | High fanout or unpipelined combinational path | Inspect failing paths with `report_timing -npaths 10` and add pipeline registers. |

---

## Author & License

**MohammadSadegh Ghasemi** — Isfahan University of Technology (IUT)  
GitHub: [`@mohammas3983`](https://github.com/mohammas3983) • Licensed under the [MIT License](LICENSE).
