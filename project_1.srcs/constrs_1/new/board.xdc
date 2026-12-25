
## ALINX AC7020 - PL clock 50 MHz

set_property PACKAGE_PIN U18 [get_ports clk_50MHz]
set_property IOSTANDARD LVCMOS33 [get_ports clk_50MHz]

create_clock -period 20.000 -name clk_50MHz [get_ports clk_50MHz]

