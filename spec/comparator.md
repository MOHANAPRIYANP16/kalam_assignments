# Block: comparator
Purpose: Parameterized W-bit comparator supporting both unsigned and two's complement signed inputs.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| a | in | W | First operand |
| b | in | W | Second operand |
| is_signed | in | 1 | Mode select: 0 = unsigned, 1 = two's complement signed |
| lt | out | 1 | High when `a < b` |
| eq | out | 1 | High when `a == b` |
| gt | out | 1 | High when `a > b` |

## Behaviour
R1. Exactly one of `lt`, `eq`, `gt` shall be `1'b1` for every input combination.
R2. When `is_signed == 1'b0`, `a` and `b` are compared as unsigned `W`-bit integers.
R3. When `is_signed == 1'b1`, `a` and `b` are compared as two's complement signed `W`-bit integers.

## Corner cases
- `a == b` for `0`, `-1` (`4'b1111`), and `MIN_INT` (`4'b1000`).
- `4'b1111` vs `4'b0001`: `gt = 1` when `is_signed = 0` (`15 > 1`), `lt = 1` when `is_signed = 1` (`-1 < 1`).

## Assumptions
- Parameter `W >= 1` (tested at `W = 4`).
- Purely combinational.

## How it is tested
- `tb_comparator.sv` via `python dksf_check.py --only comparator`: exhaustive 512 cases covering all `a`, `b`, and `is_signed` combinations at `W = 4`.
