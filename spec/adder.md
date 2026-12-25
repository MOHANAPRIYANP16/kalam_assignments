# Block: adder
Purpose: Parameterized W-bit unsigned binary adder with carry-in and carry-out.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| a | in | W | First addend |
| b | in | W | Second addend |
| cin | in | 1 | Carry input bit |
| sum | out | W | Lower W bits of the sum |
| cout | out | 1 | Carry output bit (MSB of W+1-bit result) |

## Behaviour
R1. The combinational output `{cout, sum}` shall equal `a + b + cin` as a `(W+1)`-bit unsigned sum for all inputs.
R2. `sum` shall equal bits `[W-1:0]` of the `(W+1)`-bit result, and `cout` shall equal bit `[W]`.

## Corner cases
- `a = 0, b = 0, cin = 0` produces `sum = 0, cout = 0`.
- `a = 2^W - 1, b = 2^W - 1, cin = 1` produces `sum = 2^W - 1, cout = 1`.
- `a = 0, b = 2^(W-1), cin = 0` sets MSB of `sum` without setting `cout`.

## Assumptions
- Parameter `W >= 1` (tested at `W = 4` and `W = 32`).
- Purely combinational; no clock or reset.

## How it is tested
- `tb_adder.sv` via `python dksf_check.py --only adder`: exhaustive 512 cases at `W = 4`, 6 directed 32-bit corner cases, and 1,000 random 32-bit cases.
