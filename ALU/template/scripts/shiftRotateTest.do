vsim -t ns shift_unit 
add wave *
force op 000 0, 001 20, 010 40, 011 60, 111 80
force a 16#0011FF0F 0, 16#0FF00FC0 20, 16#0011FF0F 40, 16#0110FF00 60, 16#F0000000 80
force b 10000 0, 00100 20, 10000 40, 00100 60, 10000 80

run 100 ns