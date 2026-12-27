
set platform /content/OpenROAD-flow-scripts/flow/platforms/sky130hd
set work /content/physical_design

# Load corrected CTS database
read_db $work/uart_cts_fixed.odb

# Load timing library and constraints
read_liberty $platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_sdc $work/uart_constraints.sdc

# Configure RC and routing layers
source $platform/setRC.tcl

set_routing_layers -signal met1-met5 -clock met2-met5

set_propagated_clock [all_clocks]

# Estimate placement parasitics
estimate_parasitics -placement

# Repair slew and capacitance violations
repair_design -slew_margin 20 -cap_margin 20

# Legalize modified cells
detailed_placement

estimate_parasitics -placement

# Repair timing
repair_timing -setup
repair_timing -hold -hold_margin 0.05

# Legalize and reconnect power
detailed_placement

source $platform/global_connect.tcl
global_connect

check_placement -verbose

estimate_parasitics -placement

# Report electrical violations
report_check_types -max_slew -max_capacitance -violators

# Report timing with higher precision
report_worst_slack -max -digits 4
report_worst_slack -min -digits 4

# Save optimized database
write_db $work/uart_optimized.odb
write_def $work/uart_optimized.def

puts "===== ELECTRICAL OPTIMIZATION COMPLETED ====="

exit
