
set platform /content/OpenROAD-flow-scripts/flow/platforms/sky130hd
set work /content/physical_design

# Load placed design
read_db $work/uart_placement.odb

# Load timing library and constraints
read_liberty $platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_sdc $work/uart_constraints.sdc

# Configure wire RC
source $platform/setRC.tcl

# Configure routing layers
set_routing_layers -signal met1-met5 -clock met2-met5

# Estimate parasitics
estimate_parasitics -placement

# Perform clock tree synthesis
clock_tree_synthesis \
    -root_buf sky130_fd_sc_hd__clkbuf_4 \
    -buf_list {sky130_fd_sc_hd__clkbuf_1 sky130_fd_sc_hd__clkbuf_2 sky130_fd_sc_hd__clkbuf_4} \
    -sink_clustering_enable

# Legalize newly inserted buffers
detailed_placement

# Enable propagated clock analysis
set_propagated_clock [all_clocks]

# Estimate updated parasitics
estimate_parasitics -placement

# Repair timing violations
repair_timing -setup
repair_timing -hold

# Legalize after timing repair
detailed_placement
global_connect
check_placement -verbose

estimate_parasitics -placement

# Report clock tree
puts "===== CLOCK TREE REPORT ====="
report_cts

# Report timing
puts "===== POST-CTS SETUP TIMING ====="
report_checks -path_delay max
report_worst_slack -max

puts "===== POST-CTS HOLD TIMING ====="
report_checks -path_delay min
report_worst_slack -min

# Save CTS results
write_def $work/uart_cts.def
write_db $work/uart_cts.odb

puts "===== CTS COMPLETED ====="

exit
