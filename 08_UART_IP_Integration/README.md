# Stage 08 — UART IP Integration

**DUT:** `uart_ip_core`

Seventeen test cases for full UART IP integration, bursts, error conditions and FIFO operation.

## Run (Icarus Verilog / EDA Playground)

Select SystemVerilog and Icarus Verilog, paste the two source files in the respective windows, and run. For a local Linux shell with Icarus installed, from this directory:

```bash
iverilog -Wall -g2012 -o sim.out design.sv testbench.sv
vvp sim.out
```

If the testbench generates `dump.vcd`, view it in GTKWave or EPWave. The original waveforms are not bundled.
