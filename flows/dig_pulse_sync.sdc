# dig_pulse_sync: two asynchronous clocks (src_clk, dst_clk), both 20 ns (50 MHz).
# Based on LibreLane base.sdc; the same env variables (IO_DELAY_CONSTRAINT, MAX_*, CLOCK_UNCERTAINTY ...) apply.
set period 20.0
create_clock [get_ports src_clk] -name src_clk -period $period
create_clock [get_ports dst_clk] -name dst_clk -period $period
# toggle-based CDC: src_tgl -> dst_sr[0] and dst_sr[2] -> ack_sr[0] are 2-FF synchronizer inputs
set_clock_groups -asynchronous -group [get_clocks src_clk] -group [get_clocks dst_clk]

set io_delay [expr $period * $::env(IO_DELAY_CONSTRAINT) / 100]
set_input_delay  $io_delay -clock [get_clocks src_clk] [get_ports {src_rst_n src_pulse}]
set_input_delay  $io_delay -clock [get_clocks dst_clk] [get_ports {dst_rst_n}]
set_output_delay $io_delay -clock [get_clocks src_clk] [get_ports {src_busy}]
set_output_delay $io_delay -clock [get_clocks dst_clk] [get_ports {dst_pulse}]

set_max_fanout $::env(MAX_FANOUT_CONSTRAINT) [current_design]
if { [info exists ::env(MAX_TRANSITION_CONSTRAINT)] } { set_max_transition $::env(MAX_TRANSITION_CONSTRAINT) [current_design] }
if { [info exists ::env(MAX_CAPACITANCE_CONSTRAINT)] } { set_max_capacitance $::env(MAX_CAPACITANCE_CONSTRAINT) [current_design] }

if { ![info exists ::env(SYNTH_CLK_DRIVING_CELL)] } { set ::env(SYNTH_CLK_DRIVING_CELL) $::env(SYNTH_DRIVING_CELL) }
set_driving_cell -lib_cell [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 0] -pin [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 1] [get_ports {src_rst_n src_pulse dst_rst_n}]
set_driving_cell -lib_cell [lindex [split $::env(SYNTH_CLK_DRIVING_CELL) "/"] 0] -pin [lindex [split $::env(SYNTH_CLK_DRIVING_CELL) "/"] 1] [get_ports {src_clk dst_clk}]
set_load [expr $::env(OUTPUT_CAP_LOAD) / 1000.0] [all_outputs]

set_clock_uncertainty $::env(CLOCK_UNCERTAINTY_CONSTRAINT) [all_clocks]
set_clock_transition $::env(CLOCK_TRANSITION_CONSTRAINT) [all_clocks]
set_timing_derate -early [expr 1-[expr $::env(TIME_DERATING_CONSTRAINT) / 100.0]]
set_timing_derate -late  [expr 1+[expr $::env(TIME_DERATING_CONSTRAINT) / 100.0]]
if { [info exists ::env(OPENLANE_SDC_IDEAL_CLOCKS)] && $::env(OPENLANE_SDC_IDEAL_CLOCKS) } {
    unset_propagated_clock [all_clocks]
} else {
    set_propagated_clock [all_clocks]
}
