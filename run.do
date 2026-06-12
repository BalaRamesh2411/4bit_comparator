vlib work
vlog comparator_4bit_tb.v
vsim -voptargs="+acc" work.comparator_4bit_tb
add wave -r *
run -all
