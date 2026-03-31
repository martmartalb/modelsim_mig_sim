transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+ATG_ILA  -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.ATG_ILA xil_defaultlib.glbl

do {ATG_ILA.udo}

run 1000ns

endsim

quit -force
