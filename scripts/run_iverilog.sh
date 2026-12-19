#!/usr/bin/env bash
set -euo pipefail
iverilog -g2012 -DWAVES -o simv rtl/*.sv tb/tb_risc_system.sv
vvp simv
echo "Open risc_system.vcd with GTKWave."
