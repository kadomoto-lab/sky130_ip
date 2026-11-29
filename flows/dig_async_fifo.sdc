# dig_async_fifo: two asynchronous clocks (wclk, rclk), both 20 ns (50 MHz).
# Based on LibreLane base.sdc; the same env variables (IO_DELAY_CONSTRAINT, MAX_*, CLOCK_UNCERTAINTY ...) apply.
set wperiod 20.0
set rperiod 20.0
create_clock [get_ports wclk] -name wclk -period $wperiod
create_clock [get_ports rclk] -name rclk -period $rperiod
# CDC: only gray-coded pointers cross (wgray -> u_w2r 2-FF sync in rclk, rgray -> u_r2w 2-FF sync in wclk), plus the
# memory read mem[rbin] -> rdata, which is stable when read (the write happened >= 2 rclk cycles before rempty fell).
set_clock_groups -asynchronous -group [get_clocks wclk] -group [get_clocks rclk]

set wio [expr $wperiod * $::env(IO_DELAY_CONSTRAINT) / 100]
set rio [expr $rperiod * $::env(IO_DELAY_CONSTRAINT) / 100]
set w_in  [get_ports {wrst_n winc wdata[*]}]
set r_in  [get_ports {rrst_n rinc}]
set_input_delay  $wio -clock [get_clocks wclk] $w_in
set_input_delay  $rio -clock [get_clocks rclk] $r_in
set_output_delay $wio -clock [get_clocks wclk] [get_ports {wfull wlevel[*]}]
set_output_delay $rio -clock [get_clocks rclk] [get_ports {rempty rlevel[*] rdata[*]}]

set_max_fanout $::env(MAX_FANOUT_CONSTRAINT) [current_design]
if { [info exists ::env(MAX_TRANSITION_CONSTRAINT)] } { set_max_transition $::env(MAX_TRANSITION_CONSTRAINT) [current_design] }
if { [info exists ::env(MAX_CAPACITANCE_CONSTRAINT)] } { set_max_capacitance $::env(MAX_CAPACITANCE_CONSTRAINT) [current_design] }

if { ![info exists ::env(SYNTH_CLK_DRIVING_CELL)] } { set ::env(SYNTH_CLK_DRIVING_CELL) $::env(SYNTH_DRIVING_CELL) }
set_driving_cell -lib_cell [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 0] -pin [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 1] $w_in
set_driving_cell -lib_cell [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 0] -pin [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 1] $r_in
set_driving_cell -lib_cell [lindex [split $::env(SYNTH_CLK_DRIVING_CELL) "/"] 0] -pin [lindex [split $::env(SYNTH_CLK_DRIVING_CELL) "/"] 1] [get_ports {wclk rclk}]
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
