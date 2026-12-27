# Stage 03 — UART Transmitter

**DUT:** `uart_tx`

Basic TX simulation for three transmitted bytes (0x41, 0x55 and 0xA5). Checks completion and produces a waveform; does not independently compare each serial bit.

## Run (Icarus Verilog / EDA Playground)

Select SystemVerilog and Icarus Verilog, paste the two source files in the respective windows, and run. For a local Linux shell with Icarus installed, from this directory:

```bash
iverilog -Wall -g2012 -o sim.out design.sv testbench.sv
vvp sim.out
```

If the testbench generates `dump.vcd`, view it in GTKWave or EPWave. The original waveforms are not bundled.
