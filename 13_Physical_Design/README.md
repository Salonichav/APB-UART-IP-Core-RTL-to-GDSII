# Stage 13 — SKY130 physical design

This folder contains the actual OpenROAD checkpoints, timing/routing reports, final layout and original Tcl scripts.

## Results and files

- [Final layout image](final/uart_ip_core_layout.png) and [corrected GDSII](final/uart_ip_core_fixed.gds)
- [Final routed DEF](final/uart_optimized_routed.def), [SPEF parasitics](final/uart_optimized_routed.spef), [routed Verilog](final/uart_optimized_routed.v)
- [Final ODB](final/uart_optimized_final.odb) (OpenDB design database including final extracted results)
- [Final STA report](reports/final_sta_report.txt) and [optimized routing log](reports/optimized_routing_report.txt)
- [Router DRC report](reports/optimized_routing_drc.txt) is empty: the optimized routing log explicitly reports zero violations.

The preliminary GDS from the unsuccessful conversion is omitted; use only the corrected GDS. The GDS record stream has been checked for cell-reference completeness (80 structures, one top cell `uart_ip_core`, no missing cell references). This is not DRC/LVS signoff.

## Reproduction notes

Original implementation ran OpenROAD on Google Colab with the SKY130 HD platform from OpenROAD-flow-scripts and KLayout for GDS conversion. The Tcl scripts retain the original absolute paths and can overwrite checkpoint outputs; run them in a new working directory. To reproduce the original Colab conditions:

1. Install compatible OpenROAD and KLayout; obtain the matching SKY130 HD platform at `/content/OpenROAD-flow-scripts/flow/platforms/sky130hd`.
2. Create `/content/physical_design`; copy the mapped netlist, SDC and the original scripts into that directory.
3. Run the following scripts in sequence (e.g. `openroad -exit floorplan.tcl` from the working directory):
   - `floorplan.tcl`
   - `power_plan.tcl`
   - `placement.tcl`
   - `cts.tcl`
   - `fix_constants.tcl` (route the constant-zero output bits through a tie-low cell)
   - `routing.tcl`
   - `post_route_sta.tcl`
   - `electrical_repair.tcl`
   - `optimized_routing.tcl`
   - `final_sta.tcl`
4. The original GDS merge was run separately with the KLayout DEF/GDS merge tool, a corrected technology file, and the matching standard-cell GDS. The corrected technology file and successful conversion log are preserved. The exact Python conversion commands were not included in the submitted archive. Open the supplied GDS in KLayout to inspect the completed layout.
5. The external platform is a dependency, not included in the portfolio copy. The mapped netlist/SDC are included again here intentionally because the original physical design scripts start with these two inputs.

For non-Colab systems, replace `/content/physical_design` and the platform path in each Tcl file, and adjust technology file absolute LEF paths consistently. Review third-party platform and standard-cell layout license terms before publicly distributing the generated GDS.
