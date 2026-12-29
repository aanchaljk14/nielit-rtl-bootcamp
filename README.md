# Verilog lab work with Verilator

These are my lab experiments from the NIELIT RTL bootcamp (ChipCraft: RTL, IP Integration, and SoC Signoff).

I used Verilator to simulate my Verilog designs with testbenches. Along the way, I learned what Verilator shows as output for different types of errors, which helps me find what's wrong in my code.

## Errors I ran into

| Mistake | Verilator output | Fix |
|---------|------------------|-----|
| Missing `;` | `%Error: syntax error` | Add `;` (check above the reported line) |
| `se1[1]` for `sel[1]` | `IMPLICIT` warning, illegal bit select error | Correct to `sel` |
| `an3` for `and3` | `IMPLICIT`, `UNUSEDSIGNAL`, `UNDRIVEN` warnings | Correct to `and3` |
| `1ns/1s` timescale | `%Error:` precision larger than time unit | Use `1ns/1ps` |

## Designs so far
- AND gate
- 4x1 mux (gate level, dataflow, behavioral)
- Half adder (gate level, dataflow, behavioral)
- JK flip-flop
- Counters: 4-bit up, 4-bit down, ripple up
