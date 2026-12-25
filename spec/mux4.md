# Block: mux4
Purpose: Parameterized W-bit 4-to-1 combinational multiplexer.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| d0 | in | W | Data input selected when `sel == 2'd0` |
| d1 | in | W | Data input selected when `sel == 2'd1` |
| d2 | in | W | Data input selected when `sel == 2'd2` |
| d3 | in | W | Data input selected when `sel == 2'd3` |
| sel | in | 2 | 2-bit select line |
| y | out | W | Selected data output |

## Behaviour
R1. Output `y` shall equal `d0` when `sel == 2'd0`, `d1` when `sel == 2'd1`, `d2` when `sel == 2'd2`, and `d3` when `sel == 2'd3`.
R2. Implemented using `always_comb` and a `case` statement with no inferred latches.

## Corner cases
- All-zero and all-ones data words on each input channel.
- Rapid switching of `sel` between `2'd0` and `2'd3`.

## Assumptions
- Parameter `W >= 1` (default `W = 8`).
- Purely combinational.

## How it is tested
- `tb_mux4.sv` via `python dksf_check.py --only mux4`: 1,000 randomized `W = 8` vectors covering all `sel` values.
