transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+../../../../../../../../opt/fpga/amd/2025.2/data/rsb/busdef" "+incdir+../../../../ddr4_0_ex.gen/sources_1/ip/ATG_VIO/hdl/verilog" "+incdir+../../../../ddr4_0_ex.gen/sources_1/ip/ATG_VIO/hdl" -l xpm -l xil_defaultlib \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../ddr4_0_ex.gen/sources_1/ip/ATG_VIO/sim/ATG_VIO.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

