vlog -reportprogress 300 -work work *.v
vsim -gui work.testbench
do wave.do
log -r *
run -all