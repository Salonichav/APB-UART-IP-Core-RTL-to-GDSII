
set platform /content/OpenROAD-flow-scripts/flow/platforms/sky130hd
set work /content/physical_design

# Load CTS database
read_db $work/uart_cts.odb

read_liberty $platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_sdc $work/uart_constraints.sdc

source $platform/setRC.tcl

set block [ord::get_db_block]

# Find constant-zero net
set zero_net [$block findNet zero_]

if {$zero_net eq "NULL"} {
    error "Constant-zero net not found"
}

# Verify existing connections
foreach port [$zero_net getBTerms] {
    puts "Constant-zero port: [$port getName] Direction: [$port getIoType]"

    if {[$port getIoType] ne "OUTPUT"} {
        error "Unexpected non-output terminal on zero_"
    }
}

if {[llength [$zero_net getITerms]] != 0} {
    error "Unexpected existing instance connections"
}

# Find SKY130 tie cell
set db [ord::get_db]
set master [$db findMaster sky130_fd_sc_hd__conb_1]

if {$master eq "NULL"} {
    error "Tie cell master not found"
}

# Create tie-low instance
set tie_inst [odb::dbInst_create $block $master uart_tie_low]

# Classify constant net as a signal
$zero_net setSigType SIGNAL

# Connect tie-low output
set lo_pin [$tie_inst findITerm LO]
$lo_pin connect $zero_net

# Initial tie-cell location in database units
set dbu [$block getDbUnitsPerMicron]

$tie_inst setLocation \
    [expr {int(100 * $dbu)}] \
    [expr {int(100 * $dbu)}]

$tie_inst setPlacementStatus PLACED

# Connect tie-cell power pins
source $platform/global_connect.tcl
global_connect

# Legalize placement
detailed_placement
check_placement -verbose

# Save corrected database separately
write_db $work/uart_cts_fixed.odb
write_def $work/uart_cts_fixed.def

puts "===== CONSTANT NET CORRECTION COMPLETED ====="

exit
