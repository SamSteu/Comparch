vsim -t ps PC 
add wave *

force clk 0 0, 1 10 , 0 20, 1 30, 0 40, 1 50, 0 60, 1 70, 0 80
force reset_n 0 0, 1 5
force en 0 0, 1 20, 0 60

run 80 ps