vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xpm -64 -incr -mfcu  -sv "+incdir+../../../../../../../../opt/fpga/amd/2025.2/data/rsb/busdef" "+incdir+../../../../ddr4_0_ex.gen/sources_1/ip/ddr4_0/ip_1/rtl/map" "+incdir+../../../../ddr4_0_ex.gen/sources_1/ip/ddr4_0/rtl/ip_top" "+incdir+../../../../ddr4_0_ex.gen/sources_1/ip/ddr4_0/rtl/cal" \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93  \
"/opt/fpga/amd/2025.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../../ddr4_0_ex.gen/sources_1/ip/ddr4_0/ddr4_0_sim_netlist.vhdl" \

vlog -work xil_defaultlib \
"glbl.v"

