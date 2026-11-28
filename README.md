# Unsigned 16-bit ALU

A single-module unsigned 16-bit ALU in Verilog. A 4-bit function select chooses one of 15 operations, grouped into arithmetic, logic, compare and shift, each with its own flag.

## Operations

| `ALU_FUN` | Operation | Group |
| --- | --- | --- |
| `0000`–`0011` | Add, subtract, multiply, divide | Arithmetic |
| `0100`–`1001` | AND, OR, NAND, NOR, XOR, XNOR | Logic |
| `1010`–`1100` | Equal (`1`), greater than (`2`), less than (`3`) | Compare |
| `1101`–`1110` | Shift right by 1, shift left by 1 | Shift |

The result is registered on the clock edge. `arith_flag`, `logic_flag`, `cmp_flag` and `shift_flag` indicate which group produced the result.

## Repository map

| File | Purpose |
| --- | --- |
| `Unsigned_ALU.v` | ALU module (16-bit operands, 16-bit registered output) |
| `Unsigned_ALU_tb.v` | Testbench |

## Verification status

RTL and a testbench are included. No fresh simulation results are supplied by this documentation.
