vsim -t ps comparator
add wave *
force op 001 0, 011 500, 100 700, 101 900, 110 1200

force a_31 1 0, 0 100, 1 400

force b_31 0 0, 1 300

force diff_31 0 0, 1 200, 0 400

force carry 0 0, 1 1000, 0 1300

force zero 0 0, 1 100, 0 200, 1 600, 0 800, 1 1000, 0 1100


run 1400 ps