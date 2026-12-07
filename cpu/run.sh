#!/bin/bash

#instruction assembly to hex
riscv64-unknown-elf-as -march=rv32i -mabi=ilp32 -o 1.o 1.s

riscv64-unknown-elf-objcopy \
  -j .text \
  -O verilog \
  --verilog-data-width=4 \
  1.o \
  1.hex

#simulating verilog
iverilog -g2012 -o sim.vpp cpu.sv ../alu/alu.sv ../alu/rcadder.sv \
../control-unit/control-unit.sv ../data-memory/data-memory.sv ../instruction-memory/im.sv \
../register-file/rf.sv ./testbenches/cputb.sv \
&& vvp sim.vpp \
&& gtkwave ./waveforms/cpuwf.vcd
