transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+ATG_VIO  -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.ATG_VIO xil_defaultlib.glbl

do {ATG_VIO.udo}

run 1000ns

endsim

quit -force
