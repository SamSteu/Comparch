vsim -t ps PC
add wave *

force clk 0 0, 1 10, 0 20
force reset_n 0 0, 1 5
force sel_a 0 0, 1 5
force a 16#FFAA 0

run 20