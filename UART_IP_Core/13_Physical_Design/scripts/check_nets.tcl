
set work /content/physical_design

read_db $work/uart_cts.odb

set block [ord::get_db_block]

foreach net [$block getNets] {
    set type [$net getSigType]

    if {$type eq "POWER" || $type eq "GROUND"} {
        puts "Net: [$net getName]"
        puts "Type: $type"
        puts "Special: [$net isSpecial]"
        puts "Connected terminals: [llength [$net getITerms]]"
        puts "-----------------------------"
    }
}

exit
