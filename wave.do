onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /testbench/clk_i_wire
add wave -noupdate /testbench/rst_i_wire
add wave -noupdate /testbench/req_i_wire
add wave -noupdate -radix hexadecimal -childformat {{{/testbench/data_i_wire[9]} -radix hexadecimal} {{/testbench/data_i_wire[8]} -radix hexadecimal} {{/testbench/data_i_wire[7]} -radix hexadecimal} {{/testbench/data_i_wire[6]} -radix hexadecimal} {{/testbench/data_i_wire[5]} -radix hexadecimal} {{/testbench/data_i_wire[4]} -radix hexadecimal} {{/testbench/data_i_wire[3]} -radix hexadecimal} {{/testbench/data_i_wire[2]} -radix hexadecimal} {{/testbench/data_i_wire[1]} -radix hexadecimal} {{/testbench/data_i_wire[0]} -radix hexadecimal}} -subitemconfig {{/testbench/data_i_wire[9]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[8]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[7]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[6]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[5]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[4]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[3]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[2]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[1]} {-height 15 -radix hexadecimal} {/testbench/data_i_wire[0]} {-height 15 -radix hexadecimal}} /testbench/data_i_wire
add wave -noupdate /testbench/ack_i_wire
add wave -noupdate /testbench/req_o_wire
add wave -noupdate /testbench/ack_o_wire
add wave -noupdate -expand -group dut /testbench/switch_module_inst/clk_i
add wave -noupdate -expand -group dut /testbench/switch_module_inst/rst_i
add wave -noupdate -expand -group dut -divider interfata_intrare
add wave -noupdate -expand -group dut /testbench/switch_module_inst/req_i
add wave -noupdate -expand -group dut -radix hexadecimal -childformat {{{/testbench/switch_module_inst/data_i[9]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[8]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[7]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[6]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[5]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[4]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[3]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[2]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[1]} -radix hexadecimal} {{/testbench/switch_module_inst/data_i[0]} -radix hexadecimal}} -subitemconfig {{/testbench/switch_module_inst/data_i[9]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[8]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[7]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[6]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[5]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[4]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[3]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[2]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[1]} {-height 15 -radix hexadecimal} {/testbench/switch_module_inst/data_i[0]} {-height 15 -radix hexadecimal}} /testbench/switch_module_inst/data_i
add wave -noupdate -expand -group dut /testbench/switch_module_inst/ack_o
add wave -noupdate -expand -group dut -divider interfata_iesire
add wave -noupdate /testbench/switch_module_inst/req_o
add wave -noupdate /testbench/switch_module_inst/data_o
add wave -noupdate /testbench/switch_module_inst/ack_i
add wave -noupdate /testbench/switch_module_inst/wr_i
add wave -noupdate /testbench/switch_module_inst/rd_i
add wave -noupdate -radix unsigned /testbench/switch_module_inst/wr_cnt_o
add wave -noupdate -radix unsigned /testbench/switch_module_inst/rd_cnt_o
add wave -noupdate /testbench/switch_module_inst/fifo_full_o
add wave -noupdate /testbench/switch_module_inst/fifo_empty_o
add wave -noupdate /testbench/switch_module_inst/memory
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {270 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 274
configure wave -valuecolwidth 71
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {129 ps} {221 ps}
