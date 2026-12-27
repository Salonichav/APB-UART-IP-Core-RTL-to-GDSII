# Stage 11 — RTL synthesis

`design.sv` is the source used for the physical-design flow (top: `uart_ip_core`). The identical Stage 12 design source is referenced here rather than duplicated.

The original Yosys script and generic synthesized Verilog/JSON outputs are included. Run from this directory with Yosys installed:

```bash
yosys run.ys
```

The archived report shows 1,289 generic cells and the structural check reports zero problems. This is not logical equivalence verification. Stage 08/09/10 source snapshots are separately preserved; they are not claimed to be bit-for-bit identical to the Stage 11 source.
