vsim -t ps mux2x16
add wave *

force i0 1010101010101010 0
force i1 0101010101010101 0
force sel 0 0, 1 10

run 20 ps