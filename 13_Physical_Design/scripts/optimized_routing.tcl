
set platform /content/OpenROAD-flow-scripts/flow/platforms/sky130hd
set work /content/physical_design

# Load CTS database
read_db $work/uart_optimized.odb

# Load timing library and constraints
read_liberty $platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_sdc $work/uart_constraints.sdc

# Configure wire RC
source $platform/setRC.tcl

# Enable propagated clock
set_propagated_clock [all_clocks]

# Configure routing layers
set_routing_layers -signal met1-met5 -clock met2-met5

# Perform global routing
global_route \
    -guide_file $work/uart_optimized_route.guide \
    -congestion_iterations 50

# Estimate routing parasitics
estimate_parasitics -global_routing

# Save global routing results
write_db $work/uart_optimized_global_route.odb

puts "===== GLOBAL ROUTING COMPLETED ====="

# Perform detailed routing
detailed_route \
    -output_drc $work/optimized_routing_drc.txt

# Save detailed routing results
write_def $work/uart_optimized_routed.def
write_db $work/uart_optimized_routed.odb
write_verilog $work/uart_optimized_routed.v

puts "===== DETAILED ROUTING COMPLETED ====="

exit
