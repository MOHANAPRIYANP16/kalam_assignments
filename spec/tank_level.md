# Block: tank_level
Purpose: Village water-tank level indicator and pump safety controller.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| level | in | 4 | 4-bit water level sensor reading (0 to 15) |
| sensor_ok | in | 1 | Sensor health flag (1 = valid, 0 = faulty) |
| state | out | 2 | Encoded tank state (`tank_state_e`: EMPTY, LOW, HALF, FULL) |
| led | out | 4 | 4-bit LED bar indicator on panchayat office wall |
| pump_on | out | 1 | Pump control signal (1 = pump running) |
| fault | out | 1 | Fault indicator (1 = sensor faulty) |

## Behaviour
R1. When `sensor_ok == 1'b0`, `fault = 1'b1`, `pump_on = 1'b0`, `led = 4'b1010`, and `state = EMPTY` regardless of `level`.
R2. When `sensor_ok == 1'b1`, `fault = 1'b0` and `level` maps to: `0–2` -> `EMPTY` (`led = 4'b0001`, `pump_on = 1'b1`), `3–6` -> `LOW` (`led = 4'b0011`, `pump_on = 1'b0`), `7–11` -> `HALF` (`led = 4'b0111`, `pump_on = 1'b0`), `12–15` -> `FULL` (`led = 4'b1111`, `pump_on = 1'b0`).
R3. `pump_on` is `1'b1` if and only if `sensor_ok == 1'b1` and `state == EMPTY`.

## Corner cases
- `sensor_ok = 0` with `level = 0`: `pump_on` must stay `0` so the pump never runs blind.
- Boundary levels: `2` vs `3`, `6` vs `7`, `11` vs `12`, and `15`.

## Assumptions
- Uses `tank_state_e` from `lib/tank_pkg.sv`.
- Purely combinational.

## How it is tested
- `tb_tank_level.sv` via `python dksf_check.py --only tank_level`: exhaustive 32 cases (all 16 `level` values for `sensor_ok = 0` and `sensor_ok = 1`).
