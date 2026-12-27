# Stage 06 — Synchronous FIFO

**DUT:** `sync_fifo`

Twelve self-checks covering reset, read/write, ordering, full/empty, overflow/underflow, simultaneous operations and pointer wraparound.

## Run (Icarus Verilog / EDA Playground)

Select SystemVerilog and Icarus Verilog, paste the two source files in the respective windows, and run. For a local Linux shell with Icarus installed, from this directory:

```bash
iverilog -Wall -g2012 -o sim.out design.sv testbench.sv
vvp sim.out
```

If the testbench generates `dump.vcd`, view it in GTKWave or EPWave. The original waveforms are not bundled.
