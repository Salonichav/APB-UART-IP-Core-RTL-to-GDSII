# Stage 12 — Technology mapping and static timing analysis

- Original RTL: [Stage 11 design.sv](../11_RTL_Synthesis/design.sv).
- Technology: SKY130 HD, typical process, 25 °C, 1.80 V.
- Clock period: 20 ns (50 MHz); clock uncertainty: 0.2 ns; input/output max delay: 2 ns and min delay: 0 ns. The asynchronous UART RX input is false-pathed.
- Archived Liberty file: `sky130.lib` (library: `sky130_fd_sc_hd__tt_025C_1v80`; SHA-256: `ec0e1067a35c8bf20b11e58d1e8ac53326067e4dac84a125cc1b917a3518d0d9`). Obtain it from the original Stage12_STA.zip or the matching licensed SKY130 HD platform; it is intentionally not republished in this portfolio copy.

The scripts retain their original Google Colab paths. To rerun in a Linux/Colab environment with Yosys and OpenSTA installed, copy the Stage 11 RTL to `/content/design.sv`, the original Liberty to `/content/sky130.lib`, and `uart_constraints.sdc`, `synthesis.ys`, `timing_analysis.tcl` into `/content`. Then:

```bash
cd /content
yosys -s synthesis.ys > mapping_report.txt 2>&1
sta timing_analysis.tcl > timing_report.txt 2>&1
```

For a different working directory, edit all original absolute paths consistently before running. Mapping/STA results are archived, not rerun as part of packaging. Pre-layout setup slack was +14.09 ns; hold slack was -0.18 ns. OpenSTA also reports one input missing input delay (the asynchronous RX is intentionally false-pathed in the supplied SDC; confirm this constraint in later signoff).
