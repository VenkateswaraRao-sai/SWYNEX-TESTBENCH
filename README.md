\# VLSI Design Internship — Task 03: Simulate Testbench



\## Overview

Verilog testbench (`tb\_digital\_controller.v`) simulating the digital controller (`digital\_controller.v`) against the 16 synthetic rows in `practice-data.csv` (`case\_id`, `reset`, `enable`, `input\_a`, `input\_b`, `expected\_output`) and comparing expected vs. observed outputs.



\## Assumptions \& Logic Specification

\- \*\*Data source:\*\* Synthetic practice data only (`16` records, `6` fields).

\- \*\*Reset \& logic behavior:\*\* Active-high `reset` (`reset = 1` forces `out = 0`); valid logic follows `out = (\~reset) \& enable \& input\_a \& input\_b` (`out = 1` only at `T08`).

\- \*\*Missing \& constraint rules:\*\* Missing/empty inputs are never silently replaced; uninitialized 1-bit signals appear as `x` in simulation, and values outside `{0, 1}` are logged as constraint violations.



\## Files \& Workflow

\- \*\*Original inputs (untouched):\*\* `practice-data (1).csv`, `data-dictionary (1).csv`, `validation-template (1).csv`

\- \*\*RTL \& Testbench:\*\* `digital\_controller.v`, `tb\_digital\_controller.v` (edited in gVim)

\- \*\*Working \& validation files:\*\* `working-output.csv`, `validation-working.csv` (with notes and comparison status)



\## Limitations

\- Behavioral/functional simulation of the combinational controller; gate-level timing back-annotation and synthesis timing closure are not modeled here.

\- 1-bit ports represent binary states (`0`/`1`) plus `x`/`z` in simulation rather than raising high-level software errors on out-of-range numeric inputs.



\## Reproducibility

1\. Open `digital\_controller.v` and `tb\_digital\_controller.v` in gVim.

2\. Compile and run `tb\_digital\_controller` in your Verilog simulator.

3\. Compare `expected\_output` against `observed\_output` in `working-output.csv` and verify `validation-working.csv`.

