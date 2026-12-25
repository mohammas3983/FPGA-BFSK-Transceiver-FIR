
################################################################
# This is a generated script based on design: design_1
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2020.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source design_1_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# bfsk_noise_channel, bfsk_rx_buffer, bfsk_rx_detector, bfsk_tx_control

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z020clg400-2
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name design_1

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set clk_50MHz [ create_bd_port -dir I -type clk -freq_hz 50000000 clk_50MHz ]

  # Create instance: bfsk_noise_channel_0, and set properties
  set block_name bfsk_noise_channel
  set block_cell_name bfsk_noise_channel_0
  if { [catch {set bfsk_noise_channel_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bfsk_noise_channel_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bfsk_rx_buffer_0, and set properties
  set block_name bfsk_rx_buffer
  set block_cell_name bfsk_rx_buffer_0
  if { [catch {set bfsk_rx_buffer_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bfsk_rx_buffer_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bfsk_rx_detector_0, and set properties
  set block_name bfsk_rx_detector
  set block_cell_name bfsk_rx_detector_0
  if { [catch {set bfsk_rx_detector_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bfsk_rx_detector_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: bfsk_tx_control_0, and set properties
  set block_name bfsk_tx_control
  set block_cell_name bfsk_tx_control_0
  if { [catch {set bfsk_tx_control_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bfsk_tx_control_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: clk_wiz, and set properties
  set clk_wiz [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clk_wiz ]
  set_property -dict [ list \
   CONFIG.CLKIN1_JITTER_PS {200.0} \
   CONFIG.CLKOUT1_JITTER {162.035} \
   CONFIG.CLKOUT1_PHASE_ERROR {164.985} \
   CONFIG.MMCM_CLKFBOUT_MULT_F {20.000} \
   CONFIG.MMCM_CLKIN1_PERIOD {20.000} \
   CONFIG.MMCM_CLKIN2_PERIOD {10.0} \
   CONFIG.PRIM_IN_FREQ {50} \
 ] $clk_wiz

  # Create instance: dds_compiler_0, and set properties
  set dds_compiler_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:dds_compiler:6.0 dds_compiler_0 ]
  set_property -dict [ list \
   CONFIG.DATA_Has_TLAST {Not_Required} \
   CONFIG.Frequency_Resolution {0.4} \
   CONFIG.Has_TREADY {false} \
   CONFIG.Latency {7} \
   CONFIG.Mode_of_Operation {Standard} \
   CONFIG.Noise_Shaping {None} \
   CONFIG.Output_Frequency1 {0} \
   CONFIG.Output_Selection {Sine} \
   CONFIG.Output_Width {16} \
   CONFIG.PINC1 {0} \
   CONFIG.Parameter_Entry {Hardware_Parameters} \
   CONFIG.Phase_Increment {Streaming} \
   CONFIG.Phase_Width {32} \
   CONFIG.Phase_offset {None} \
   CONFIG.S_PHASE_Has_TUSER {Not_Required} \
 ] $dds_compiler_0

  # Create instance: fir_compiler_0, and set properties
  set fir_compiler_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 fir_compiler_0 ]
  set_property -dict [ list \
   CONFIG.Clock_Frequency {300.0} \
   CONFIG.CoefficientSource {COE_File} \
   CONFIG.Coefficient_File {../../../../../../FIR_2MHz.coe} \
   CONFIG.Coefficient_Fractional_Bits {0} \
   CONFIG.Coefficient_Sets {1} \
   CONFIG.Coefficient_Sign {Signed} \
   CONFIG.Coefficient_Structure {Symmetric} \
   CONFIG.Coefficient_Width {16} \
   CONFIG.ColumnConfig {20,20,60,1} \
   CONFIG.Data_Fractional_Bits {0} \
   CONFIG.Data_Sign {Signed} \
   CONFIG.Data_Width {16} \
   CONFIG.Filter_Architecture {Systolic_Multiply_Accumulate} \
   CONFIG.Output_Rounding_Mode {Full_Precision} \
   CONFIG.Output_Width {32} \
   CONFIG.Quantization {Integer_Coefficients} \
   CONFIG.RateSpecification {Input_Sample_Period} \
   CONFIG.SamplePeriod {1} \
   CONFIG.Sample_Frequency {0.001} \
 ] $fir_compiler_0

  # Create instance: fir_compiler_1, and set properties
  set fir_compiler_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 fir_compiler_1 ]
  set_property -dict [ list \
   CONFIG.Clock_Frequency {300.0} \
   CONFIG.CoefficientSource {COE_File} \
   CONFIG.Coefficient_File {../../../../../../FIR_12MHz.coe} \
   CONFIG.Coefficient_Fractional_Bits {0} \
   CONFIG.Coefficient_Sets {1} \
   CONFIG.Coefficient_Sign {Signed} \
   CONFIG.Coefficient_Structure {Symmetric} \
   CONFIG.Coefficient_Width {16} \
   CONFIG.ColumnConfig {20,20,60,1} \
   CONFIG.Data_Fractional_Bits {0} \
   CONFIG.Data_Sign {Signed} \
   CONFIG.Data_Width {16} \
   CONFIG.Filter_Architecture {Systolic_Multiply_Accumulate} \
   CONFIG.Output_Rounding_Mode {Full_Precision} \
   CONFIG.Output_Width {32} \
   CONFIG.Quantization {Integer_Coefficients} \
   CONFIG.RateSpecification {Input_Sample_Period} \
   CONFIG.SamplePeriod {1} \
   CONFIG.Sample_Frequency {0.001} \
 ] $fir_compiler_1

  # Create instance: ila_0, and set properties
  set ila_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 ila_0 ]
  set_property -dict [ list \
   CONFIG.ALL_PROBE_SAME_MU_CNT {1} \
   CONFIG.C_ENABLE_ILA_AXI_MON {false} \
   CONFIG.C_MONITOR_TYPE {Native} \
   CONFIG.C_NUM_OF_PROBES {5} \
   CONFIG.C_PROBE0_MU_CNT {1} \
   CONFIG.C_PROBE0_WIDTH {16} \
   CONFIG.C_PROBE10_MU_CNT {3} \
   CONFIG.C_PROBE11_MU_CNT {3} \
   CONFIG.C_PROBE12_MU_CNT {3} \
   CONFIG.C_PROBE13_MU_CNT {3} \
   CONFIG.C_PROBE14_MU_CNT {3} \
   CONFIG.C_PROBE15_MU_CNT {3} \
   CONFIG.C_PROBE16_MU_CNT {3} \
   CONFIG.C_PROBE17_MU_CNT {3} \
   CONFIG.C_PROBE18_MU_CNT {3} \
   CONFIG.C_PROBE19_MU_CNT {3} \
   CONFIG.C_PROBE1_MU_CNT {1} \
   CONFIG.C_PROBE20_MU_CNT {3} \
   CONFIG.C_PROBE21_MU_CNT {3} \
   CONFIG.C_PROBE22_MU_CNT {3} \
   CONFIG.C_PROBE23_MU_CNT {3} \
   CONFIG.C_PROBE24_MU_CNT {3} \
   CONFIG.C_PROBE25_MU_CNT {3} \
   CONFIG.C_PROBE26_MU_CNT {3} \
   CONFIG.C_PROBE27_MU_CNT {3} \
   CONFIG.C_PROBE28_MU_CNT {3} \
   CONFIG.C_PROBE29_MU_CNT {3} \
   CONFIG.C_PROBE2_MU_CNT {1} \
   CONFIG.C_PROBE30_MU_CNT {3} \
   CONFIG.C_PROBE31_MU_CNT {3} \
   CONFIG.C_PROBE32_MU_CNT {3} \
   CONFIG.C_PROBE33_MU_CNT {3} \
   CONFIG.C_PROBE34_MU_CNT {3} \
   CONFIG.C_PROBE35_MU_CNT {3} \
   CONFIG.C_PROBE36_MU_CNT {3} \
   CONFIG.C_PROBE37_MU_CNT {3} \
   CONFIG.C_PROBE38_MU_CNT {3} \
   CONFIG.C_PROBE39_MU_CNT {3} \
   CONFIG.C_PROBE3_MU_CNT {1} \
   CONFIG.C_PROBE3_WIDTH {8} \
   CONFIG.C_PROBE40_MU_CNT {3} \
   CONFIG.C_PROBE41_MU_CNT {3} \
   CONFIG.C_PROBE42_MU_CNT {3} \
   CONFIG.C_PROBE43_MU_CNT {3} \
   CONFIG.C_PROBE4_MU_CNT {1} \
   CONFIG.C_PROBE5_MU_CNT {3} \
   CONFIG.C_PROBE6_MU_CNT {3} \
   CONFIG.C_PROBE7_MU_CNT {3} \
   CONFIG.C_PROBE8_MU_CNT {3} \
   CONFIG.C_PROBE9_MU_CNT {3} \
 ] $ila_0

  # Create instance: xlconstant_0, and set properties
  set xlconstant_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 xlconstant_0 ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {0} \
 ] $xlconstant_0

  # Create instance: xlslice_0, and set properties
  set xlslice_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_0 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {16} \
   CONFIG.DIN_TO {1} \
   CONFIG.DIN_WIDTH {17} \
   CONFIG.DOUT_WIDTH {16} \
 ] $xlslice_0

  # Create port connections
  connect_bd_net -net bfsk_noise_channel_0_signal_out [get_bd_pins bfsk_noise_channel_0/signal_out] [get_bd_pins xlslice_0/Din]
  connect_bd_net -net bfsk_noise_channel_0_valid_out [get_bd_pins bfsk_noise_channel_0/valid_out] [get_bd_pins fir_compiler_0/s_axis_data_tvalid] [get_bd_pins fir_compiler_1/s_axis_data_tvalid]
  connect_bd_net -net bfsk_rx_buffer_0_data_out [get_bd_pins bfsk_rx_buffer_0/data_out] [get_bd_pins ila_0/probe3]
  connect_bd_net -net bfsk_rx_buffer_0_data_ready [get_bd_pins bfsk_rx_buffer_0/data_ready] [get_bd_pins ila_0/probe4]
  connect_bd_net -net bfsk_rx_detector_0_cal_done [get_bd_pins bfsk_noise_channel_0/tx_enable] [get_bd_pins bfsk_rx_detector_0/cal_done] [get_bd_pins bfsk_tx_control_0/tx_enable]
  connect_bd_net -net bfsk_rx_detector_0_rx_bit [get_bd_pins bfsk_rx_buffer_0/rx_bit] [get_bd_pins bfsk_rx_detector_0/rx_bit]
  connect_bd_net -net bfsk_rx_detector_0_rx_valid [get_bd_pins bfsk_rx_buffer_0/rx_valid] [get_bd_pins bfsk_rx_detector_0/rx_valid]
  connect_bd_net -net bfsk_tx_control_0_phase_inc [get_bd_pins bfsk_tx_control_0/phase_inc] [get_bd_pins dds_compiler_0/s_axis_phase_tdata]
  connect_bd_net -net bfsk_tx_control_0_phase_valid [get_bd_pins bfsk_tx_control_0/phase_valid] [get_bd_pins dds_compiler_0/s_axis_phase_tvalid]
  connect_bd_net -net bfsk_tx_control_0_tx_bit [get_bd_pins bfsk_tx_control_0/tx_bit] [get_bd_pins ila_0/probe2]
  connect_bd_net -net clk_in1_0_1 [get_bd_ports clk_50MHz] [get_bd_pins clk_wiz/clk_in1]
  connect_bd_net -net dds_compiler_0_m_axis_data_tdata [get_bd_pins bfsk_noise_channel_0/signal_in] [get_bd_pins dds_compiler_0/m_axis_data_tdata] [get_bd_pins ila_0/probe0]
  connect_bd_net -net dds_compiler_0_m_axis_data_tvalid [get_bd_pins bfsk_noise_channel_0/valid_in] [get_bd_pins dds_compiler_0/m_axis_data_tvalid] [get_bd_pins ila_0/probe1]
  connect_bd_net -net fir_compiler_0_m_axis_data_tdata [get_bd_pins bfsk_rx_detector_0/fir1_data] [get_bd_pins fir_compiler_0/m_axis_data_tdata]
  connect_bd_net -net fir_compiler_0_m_axis_data_tvalid [get_bd_pins bfsk_rx_detector_0/fir1_valid] [get_bd_pins fir_compiler_0/m_axis_data_tvalid]
  connect_bd_net -net fir_compiler_1_m_axis_data_tdata [get_bd_pins bfsk_rx_detector_0/fir2_data] [get_bd_pins fir_compiler_1/m_axis_data_tdata]
  connect_bd_net -net fir_compiler_1_m_axis_data_tvalid [get_bd_pins bfsk_rx_detector_0/fir2_valid] [get_bd_pins fir_compiler_1/m_axis_data_tvalid]
  connect_bd_net -net processing_system7_0_FCLK_CLK0 [get_bd_pins bfsk_noise_channel_0/clk] [get_bd_pins bfsk_rx_buffer_0/clk] [get_bd_pins bfsk_rx_detector_0/clk] [get_bd_pins bfsk_tx_control_0/clk] [get_bd_pins clk_wiz/clk_out1] [get_bd_pins dds_compiler_0/aclk] [get_bd_pins fir_compiler_0/aclk] [get_bd_pins fir_compiler_1/aclk] [get_bd_pins ila_0/clk]
  connect_bd_net -net xlconstant_0_dout [get_bd_pins clk_wiz/reset] [get_bd_pins xlconstant_0/dout]
  connect_bd_net -net xlslice_0_Dout [get_bd_pins fir_compiler_0/s_axis_data_tdata] [get_bd_pins fir_compiler_1/s_axis_data_tdata] [get_bd_pins xlslice_0/Dout]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


