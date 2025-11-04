vsim -t ps mux2x5
add wave *

force i0 10101 0
force i1 01010 0
force sel 0 0, 1 10

run 20 ps