## How it works

A 4-bit CPU with a 4-bit program counter, four 4-bit registers, 12-bit
instructions, an integrated ALU and a zero flag. It supports load immediate,
arithmetic, conditional jump, output and halt.

uo[3:0] shows the CPU output and uo[4] shows the halt status.

## How to test

Apply a clock, hold rst_n low, then release it. The built-in demo program
should halt with output 12, so uo_out reads 28.

## External hardware

None
