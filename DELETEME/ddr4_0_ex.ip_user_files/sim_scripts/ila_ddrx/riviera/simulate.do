transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+ila_ddrx  -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.ila_ddrx xil_defaultlib.glbl

do {ila_ddrx.udo}

run 1000ns

endsim

quit -force
