
set platform /content/OpenROAD-flow-scripts/flow/platforms/sky130hd
set work /content/physical_design

# Load power-planned design
read_db $work/uart_pdn.odb

# Load timing library
read_liberty $platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Load timing constraints
read_sdc $work/uart_constraints.sdc

# Configure wire resistance and capacitance
source $platform/setRC.tcl

# Configure routing layers
set_routing_layers -signal met1-met5 -clock met2-met5

# Perform global placement
global_placement -density 0.55

# Perform detailed placement
detailed_placement

# Verify placement
check_placement -verbose

# Estimate placement parasitics
estimate_parasitics -placement

# Report timing after placement
puts "===== PLACEMENT SETUP TIMING ====="
report_checks -path_delay max
report_worst_slack -max

puts "===== PLACEMENT HOLD TIMING ====="
report_checks -path_delay min
report_worst_slack -min

# Save placement results
write_def $work/uart_placement.def
write_db $work/uart_placement.odb

puts "===== PLACEMENT COMPLETED ====="

exit
