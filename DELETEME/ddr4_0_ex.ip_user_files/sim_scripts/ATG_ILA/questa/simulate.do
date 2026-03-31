onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib ATG_ILA_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {ATG_ILA.udo}

run 1000ns

quit -force
