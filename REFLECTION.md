# Week 1 reflection

1. The hardest bug this week and how I found it: The adder carry-out bug was the trickiest at first because `sum` was right while `cout` was wrong; running `dksf_check.py --only adder` showed `cout=1` whenever bit 3 of `sum` was 1, which pointed straight to `full[W-1]`.
2. One system-thinking moment (how my block affects others): Seeing my `adder` and `comparator` swapped into the Kalam SoC VP as shadow views showed how a single-bit bug in `alu_adder` or `br_cmp` would break every arithmetic and branch instruction in firmware.
3. One Forge Code value I practised, with an example: "Test like lives depend on it" — in `tank_level.sv`, I made sure `pump_on` stays `0` whenever `sensor_ok` is `0` so a faulty sensor never runs the pump dry.
4. One thing I'd do differently: Write the block spec and check boundary cases before touching RTL, and run `dksf_check.py` after every small edit instead of waiting until the end.
5. Hours spent: live 3  lab 5  reading 2
