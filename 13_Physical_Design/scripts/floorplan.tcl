
# SKY130 technology directory
set platform /content/OpenROAD-flow-scripts/flow/platforms/sky130hd

# Read technology and standard-cell LEF files
read_lef $platform/lef/sky130_fd_sc_hd.tlef
read_lef $platform/lef/sky130_fd_sc_hd_merged.lef

# Read Liberty timing library
read_liberty $platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Read technology-mapped UART netlist
read_verilog /content/physical_design/uart_mapped.v

# Link the top-level design
link_design uart_ip_core

# Read timing constraints
read_sdc /content/physical_design/uart_constraints.sdc

# Initialize floorplan
initialize_floorplan \
    -die_area {0 0 220 220} \
    -core_area {10 10 210 210} \
    -site unithd

# Create routing tracks
source $platform/make_tracks.tcl

# Place input and output pins
place_pins \
    -hor_layers met3 \
    -ver_layers met2

# Set routing layers
set_routing_layers -signal met1-met5 -clock met2-met5

# Save floorplan
write_def /content/physical_design/uart_floorplan.def
write_db /content/physical_design/uart_floorplan.odb

puts "===== FLOORPLANNING COMPLETED ====="

exit
