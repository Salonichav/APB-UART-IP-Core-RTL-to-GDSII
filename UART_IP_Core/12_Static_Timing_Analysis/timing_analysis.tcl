
read_liberty /content/sky130.lib

read_verilog /content/uart_mapped.v

link_design uart_ip_core

read_sdc /content/uart_constraints.sdc

puts "\n===== CLOCK INFORMATION ====="
report_clock_properties [all_clocks]

puts "\n===== TIMING CONSTRAINT CHECK ====="
check_setup -verbose

puts "\n===== SETUP TIMING ANALYSIS ====="
report_checks -path_delay max -group_path_count 5

puts "\n===== HOLD TIMING ANALYSIS ====="
report_checks -path_delay min -group_path_count 5

puts "\n===== WORST SETUP SLACK ====="
report_worst_slack -max

puts "\n===== WORST HOLD SLACK ====="
report_worst_slack -min

puts "\n===== TOTAL NEGATIVE SLACK ====="
report_tns

exit
