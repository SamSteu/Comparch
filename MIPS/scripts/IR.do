vsim -t ps IR 
add wave *

force clk 0 0, 1 10, 0 20, 1 30, 0 40, 1 50, 0 60, 1 70, 0 80
force enable 1 0, 0 40, 1 60
force D 16#FFFFFFFF 0, 16#00000000 20, 16#FFFFFFFF 40

run 80