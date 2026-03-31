transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+../../../../../../../../opt/fpga/amd/2025.2/data/rsb/busdef" "+incdir+../../../../ddr4_0_ex.gen/sources_1/ip/ddr4_0/ip_1/rtl/map" "+incdir+../../../../ddr4_0_ex.gen/sources_1/ip/ddr4_0/rtl/ip_top" "+incdir+../../../../ddr4_0_ex.gen/sources_1/ip/ddr4_0/rtl/cal" -l xpm -l xil_defaultlib \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../ddr4_0_ex.gen/sources_1/ip/ddr4_0/ddr4_0_sim_netlist.vhdl" \

vlog -work xil_defaultlib \
"glbl.v"

