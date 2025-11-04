vsim -t ps extend
add wave *

force imm16 16#AAAA 0, 16#55555 20
force signed 0 0, 1 10, 0 20, 1 30

run 40 ps
