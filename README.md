# Digital Design Lab Reports (Verilog)

Verilog code, test benches, constraint files, screenshots and written reports from the first four labs of a digital design course (Vivado, Nexys A7 FPGA board). The reports list Yussuf Abdelrahman and Aly Mahmoud as authors. Lab 6 (the single-cycle RISC-V processor) is in the `riscv-single-cycle-processor` repo.

| Lab | Experiments |
|---|---|
| `lab1` | Inverter, a four-digit seven-segment display driver controlled by switches, and an optimised binary-to-BCD converter that avoids the expensive `/` and `%` operators |
| `lab2` | Parameterised ripple-carry adder, a seven-segment display that shows signed (2's complement) numbers, and the two combined into a signed 8-bit adder with display |
| `lab3` | Flip-flop and N-bit register with load, 2x1 mux and N-bit mux, left-shift module, immediate generator; each with a self-checking test bench |
| `lab4` | 32-bit ALU with zero flag, register file with two read ports and one write port, control unit, ALU control unit |

Each lab folder holds the `.v` sources, `.xdc` constraints (where used), the screenshots and a `.docx` report. Open the sources in Vivado to simulate or synthesise them.
