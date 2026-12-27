
set platform /content/OpenROAD-flow-scripts/flow/platforms/sky130hd
set work /content/physical_design

# Load floorplan database
read_db $work/uart_floorplan.odb

# Load timing library and constraints
read_liberty $platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_sdc $work/uart_constraints.sdc

# Configure power and ground connections
source $platform/global_connect.tcl
global_connect

# Insert tap cells
set ::env(TAP_CELL_NAME) sky130_fd_sc_hd__tapvpwrvgnd_1
source $platform/tapcell.tcl

# Connect newly inserted cells
global_connect

# Configure and generate power distribution network
source $platform/pdn.tcl
pdngen

# Save power planning results
write_def $work/uart_pdn.def
write_db $work/uart_pdn.odb

puts "===== POWER PLANNING COMPLETED ====="

exit
