#!/usr/bin/env bash
set -euo pipefail
verilator --lint-only --timing -Wall rtl/*.sv tb/tb_risc_system.sv
