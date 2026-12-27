
set platform /content/OpenROAD-flow-scripts/flow/platforms/sky130hd
set work /content/physical_design

# Load routed physical design
read_db $work/uart_optimized_routed.odb

# Load timing library
read_liberty $platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Load original timing constraints
read_sdc $work/uart_constraints.sdc

# Configure wire resistance and capacitance
source $platform/setRC.tcl

# Enable propagated clock analysis
set_propagated_clock [all_clocks]

# Extract routed interconnect parasitics
extract_parasitics \
    -ext_model_file $platform/rcx_patterns.rules

# Generate SPEF file
write_spef $work/uart_optimized_routed.spef

# Load extracted parasitics for timing analysis
read_spef $work/uart_optimized_routed.spef

# Setup timing analysis
puts "===== POST-ROUTING SETUP TIMING ====="

report_checks -path_delay max -group_path_count 5
report_worst_slack -max -digits 4
report_tns -max

# Hold timing analysis
puts "===== POST-ROUTING HOLD TIMING ====="

report_checks -path_delay min -group_path_count 5
report_worst_slack -min -digits 4
report_tns -min

# Check electrical constraints
puts "===== ELECTRICAL CONSTRAINT CHECK ====="

report_check_types -max_slew -max_capacitance -max_fanout -violators

# Save final database
write_db $work/uart_optimized_final.odb

puts "===== POST-ROUTING STA COMPLETED ====="

exit
