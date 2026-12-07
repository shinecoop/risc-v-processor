# RISC-V Microprocessor
CPU modules and testbenches written in SystemVerilog on a subset of the RV32I instruction set.

## File Structure 
Component directories contain 
- component `.sv` files (e.g. `alu.sv`)
- testbench directory 
- waveform directory housing Value Change Dump (`.vcd`) files generated during simulation

`./cpu/instructions` houses assembly instruction files and the same files assembled into hexadecimal machine code 

## Data Path
- Hexadecimal machine code is loaded into instruction memory. Individual 32-bit instructions are fetched using the program counter (PC).
- The control unit decodes instructions and generates control signals for operand selection, write-back selection, and register or memory write enables.
- Source operands are read from the register file. The ALU operates on the selected operands, which may include a register value or an immediate value.
- For sequential execution with 32-bit instructions, the PC advances by 4 bytes. Jump instructions and taken conditional branches redirect execution, enabling loops and other control flow. RISC-V uses J-type encoding for `JAL`, I-type encoding for `JALR`, and B-type encoding for conditional branches.
- Load and store instructions access data memory using an address computed by the ALU. Loads use I-type encoding; stores use S-type encoding.

## Tools
- **SystemVerilog (`.sv`)** — hardware description and verification language used for CPU modules and testbenches.
- **Icarus Verilog (`iverilog`)** — compiles HDL source files and testbenches for simulation. Use `-g2012` to enable SystemVerilog language support; support for some features is limited.
- **Icarus Verilog runtime (`vvp`)** — runs the simulation compiled by `iverilog`. Testbenches can generate `.vcd` waveform files during simulation.
- **GNU RISC-V `objcopy`** — used to produce hexadecimal representation of assembly instructions for instruction memory. 
- **GTKWave (optional)** — a waveform viewer that can open `.vcd` files to inspect signal values over time. Used mostly for debugging. 

Assembly sources and hexadecimal machine-code files are stored in `./cpu/instructions`. The assembler used before the `objcopy` conversion step is not documented here yet.

## Using CPU 
- update the assembly instructions in `./cpu/instructions/1.s`
- view the resulting waveforms by running `./cpu/run.sh`
