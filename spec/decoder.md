# Block: decoder
Purpose: 3-to-8 one-hot combinational decoder with active-high enable.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| en | in | 1 | Active-high output enable |
| a | in | 3 | 3-bit binary input index (0 to 7) |
| y | out | 8 | One-hot 8-bit decoded output |

## Behaviour
R1. When `en == 1'b1`, `y` shall have exactly one bit set: `y[a] = 1'b1` and all other bits `0`.
R2. When `en == 1'b0`, `y` shall equal `8'b0000_0000` regardless of `a`.

## Corner cases
- Toggling `en` from `1` to `0` immediately clears `y` to `8'b0` without holding the previous value (no latch).
- Boundary indices `a = 3'd0` (`8'b0000_0001`) and `a = 3'd7` (`8'b1000_0000`).

## Assumptions
- Purely combinational; `a` is a valid 3-bit binary value.

## How it is tested
- `tb_decoder.sv` via `python dksf_check.py --only decoder`: all 8 indices tested with `en = 1` followed by `en = 0`, plus 1,000 random cases.
