
create_clock -name PCLK -period 20.000 [get_ports PCLK]

set_clock_uncertainty 0.2 [get_clocks PCLK]

set_input_delay -clock PCLK -max 2.0 [get_ports {PRESETn PSEL PENABLE PWRITE PADDR* PWDATA*}]
set_input_delay -clock PCLK -min 0.0 [get_ports {PRESETn PSEL PENABLE PWRITE PADDR* PWDATA*}]

set_output_delay -clock PCLK -max 2.0 [all_outputs]
set_output_delay -clock PCLK -min 0.0 [all_outputs]

set_false_path -from [get_ports uart_rxd]
