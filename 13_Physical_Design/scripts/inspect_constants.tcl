
read_db /content/physical_design/uart_cts.odb

set block [ord::get_db_block]

foreach net [$block getNets] {

    set name [$net getName]
    set type [$net getSigType]

    if {$type eq "POWER" || $type eq "GROUND" || $name eq "zero_" || $name eq "one_"} {

        puts "=============================="
        puts "Net: $name"
        puts "Type: $type"
        puts "Special: [$net isSpecial]"
        puts "Instance terminals: [llength [$net getITerms]]"
        puts "Port terminals: [llength [$net getBTerms]]"

        if {![$net isSpecial]} {
            foreach term [$net getITerms] {
                set inst [$term getInst]
                set pin [$term getMTerm]

                puts "Instance: [$inst getName] | Cell: [[$inst getMaster] getName] | Pin: [$pin getName] | Direction: [$pin getIoType]"
            }
        }
    }
}

exit
