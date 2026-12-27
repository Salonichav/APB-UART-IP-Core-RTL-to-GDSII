# UART IP Core

A learning-oriented digital VLSI project that implements a synthesizable UART peripheral with an APB register interface, simulates its functional behavior, maps the RTL to SKY130 HD standard cells, and takes the design through floorplanning, power planning, placement, clock-tree synthesis (CTS), routing, timing repair and GDSII export.

![Actual UART IP core layout generated in the physical-design flow](13_Physical_Design/final/uart_ip_core_layout.png)

## Project highlights

| Metric | Recorded result |
|---|---:|
| Target system clock | 50 MHz (20 ns) |
| UART configuration | 8N1, nominal 9,600 baud |
| TX / RX FIFOs | 16 × 8 bits each |
| SV byte checks | 356 (256 unique + 100 random) |
| Generic synthesis | 1,289 cells; 0 structural problems |
| SKY130 HD technology-mapped cells | 1,206 |
| Mapped standard-cell area | 15,028.1632 µm² |
| Die dimensions | 220 × 220 µm |
| Core area | 39,640.518 µm² |
| Initial core utilization | 37.9% |
| Final setup worst slack | +13.0535 ns |
| Final hold worst slack | +0.1456 ns |
| Final setup / hold total negative slack | 0.00 ns / 0.00 ns |
| Final detailed-router violations | 0 |
| Final routed wire length / via count | 33,110 µm / 10,109 |

Physical results are from the archived [mapping](12_Static_Timing_Analysis/mapping_report.txt), [floorplan](13_Physical_Design/reports/floorplan_report.txt), [final STA](13_Physical_Design/reports/final_sta_report.txt) and [optimized routing](13_Physical_Design/reports/optimized_routing_report.txt) reports. The simulation results were previously reported during project development; no new simulation was run to prepare this archive.

## Architecture

```mermaid
flowchart LR
    CPU[APB master] <--> APB[APB register interface]
    APB --> TXF[TX FIFO 16 x 8]
    TXF --> TXC[TX fetch controller]
    TXC --> TX[UART TX FSM]
    TX --> TD[UART TXD]
    RD[UART RXD] --> SYNC[2-flop synchronizer]
    SYNC --> RX[UART RX FSM]
    RX --> RXF[RX FIFO 16 x 8]
    RXF --> APB
    TX -. status .-> APB
    RX -. status .-> APB
```

The 50 MHz system clock is divided into 5,208 cycles per bit, giving about 9,600.61 baud (nominal 9,600). The integrated core uses per-transmitter/receiver bit counters, not the standalone Stage 02 tick generator. Frames contain one start bit, eight data bits (LSB first), no parity and one stop bit. The receiver uses a two-flop synchronizer and midpoint sampling. The FIFOs have registered read outputs; the APB RXDATA read therefore accounts for the read latency.

### Register map

| Address | Register | Access | Function |
|---|---|---|---|
| 0x00 | TXDATA | Write | Enqueue an 8-bit transmit byte |
| 0x04 | RXDATA | Read | Dequeue an 8-bit receive byte |
| 0x08 | STATUS | Read | Bits 0–5: TX full, TX empty, RX full, RX empty, TX busy, RX busy |
| 0x0C | CONTROL | Read/write | Bit 0: enable TX fetching; bit 1: enable storage of valid RX bytes |

Invalid access / unavailable FIFO operations assert PSLVERR. RX framing error and RX overflow have dedicated output signals.

## Project stages

| Stage | Folder | Content / recorded verification |
|---|---|---|
| 01 | [Original stage record](01_Original_Stage_Record/) | First ZIP duplicates Stage 02; unique original source unavailable |
| 02 | [Baud generator](02_Baud_Generator/) | Waveform-based test |
| 03 | [UART transmitter](03_UART_Transmitter/) | Basic three-byte completion test in recovered file |
| 04 | [UART receiver](04_UART_Receiver/) | 9 self-checks; previously reported passed |
| 05 | [UART loopback](05_UART_Loopback/) | 10/10 passed in provided console log |
| 06 | [Synchronous FIFO](06_Synchronous_FIFO/) | 12/12 passed in provided console log |
| 07 | [APB interface](07_APB_Interface/) | 12 self-checks; previously reported passed |
| 08 | [Integrated UART IP](08_UART_IP_Integration/) | 17 self-checks; previously reported passed |
| 09 | [SystemVerilog verification](09_SystemVerilog_Verification/) | 356 data checks; previously reported passed |
| 10 | [UVM verification](10_UVM_Verification/) | Testbench source retained; simulation not verified |
| 11 | [RTL synthesis](11_RTL_Synthesis/) | Generic Yosys netlist, JSON and reports |
| 12 | [Static timing analysis](12_Static_Timing_Analysis/) | Technology mapping, SDC, pre-layout timing |
| 13 | [Physical design](13_Physical_Design/) | Floorplan through corrected GDSII, routed netlist, reports and final database |

For each simulation stage, use its own design/testbench pair; do not compile all snapshots together because module names repeat. The RTL used for synthesis/physical design is [Stage 11 design.sv](11_RTL_Synthesis/design.sv). Earlier simulation snapshots differ, and no equivalence check between them is included.

## Physical design progression

```mermaid
flowchart TD
    A[Synthesizable RTL] --> B[Yosys mapping to SKY130 HD]
    B --> C[Pre-layout static timing analysis]
    C --> D[Floorplan and pin placement]
    D --> E[Power distribution and tap cells]
    E --> F[Global and detailed placement]
    F --> G[Clock-tree synthesis and hold repair]
    G --> H[Constant-zero tie-cell correction]
    H --> I[Global and detailed routing]
    I --> J[Electrical and timing repair]
    J --> K[Optimized routing and extracted STA]
    K --> L[Corrected GDSII export]
```

| STA milestone | Setup WNS (ns) | Hold WNS (ns) |
|---|---:|---:|
| Pre-layout | +14.09 | −0.18 |
| Placement | +12.86 | −0.15 |
| After CTS | +12.72 | 0.00 (rounded) |
| First detailed route | +12.69 | −0.00 (rounded) |
| Final optimized route | +13.0535 | +0.1456 |

Final timing is positive under the supplied typical-corner SDC and extracted parasitics. The last electrical constraint check prints no listed violations, and detailed routing reports zero router violations. These are educational flow results, not fabrication signoff.

## Tools and how to explore

- **Icarus Verilog / EDA Playground / EPWave:** stages 02–09 simulation.
- **SystemVerilog UVM simulator:** required for stage 10 (run still pending).
- **Yosys:** RTL synthesis and technology mapping (mapping report records version 0.33).
- **OpenSTA:** static timing analysis (project build reported version 3.2.0).
- **OpenROAD:** floorplanning, power planning, placement, CTS, routing, repair and extraction (project log records build 26Q4-4911-gb6acd764df).
- **KLayout:** viewing the exported GDSII layout.
- **SKY130 HD:** standard-cell platform, typical corner 25 °C / 1.80 V.

Read each stage's README for how to run the preserved source and reproduce the saved reports. Open the corrected GDS in KLayout or view the included PNG. The original physical scripts use Colab paths; third-party tools and platform libraries are separate prerequisites.

## Scope and limitations

- The original first-stage source is missing; uploaded stages 01 and 02 are duplicates. Stage 03's archived testbench is basic, not a comprehensive self-checking TX verification suite.
- Stage 10 is unverified. The 256 unique input byte values in Stage 09 represent byte-value coverage, not full functional or RTL code coverage.
- Synthesized RTL and earlier verified RTL snapshots are preserved separately. Gate-level simulation / formal equivalence, CDC signoff and multi-corner STA have not been demonstrated.
- The final routing check is not foundry DRC, LVS, antenna, power integrity, IR-drop or electromigration signoff. No fabricated silicon is claimed.
- The project is an educational implementation of a standard interface; it is not an independently certified production-ready IP.
- Source archives remain unchanged. Generated simulator executables, VCDs, environment dotfiles, duplicate nested ZIPs, the external Liberty library (available in the original Stage 12 ZIP), and the preliminary incorrect GDS are omitted from the GitHub copy. Original scripts and final reports/netlists are preserved. No new project license is assigned; verify relevant third-party SKY130 platform terms before making the repository public.

See [Packaging notes](PACKAGING_NOTES.md) for an archive-to-folder inventory.
