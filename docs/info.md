# 4-bit Educational CPU

## Overview
A custom 4-bit educational CPU implemented in Verilog.

## Architecture
- 4-bit program counter
- Four 4-bit general-purpose registers
- 12-bit instruction format
- Integrated 4-bit ALU
- Zero flag
- Load immediate, arithmetic, conditional jump, output and halt instructions

## Tiny Tapeout Interface

| Signal | Description |
|---|---|
| clk | Clock |
| rst_n | Active-low reset |
| uo_out[3:0] | CPU output |
| uo_out[4] | Halt status |
| uio_out | Unused |
| uio_oe | Unused |

## Expected Test Result
The demonstration program should halt with output 12.

Expected uo_out = 28.
