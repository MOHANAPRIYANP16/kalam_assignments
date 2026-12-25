# Debug log - Week 1

## Bug 1: Adder carry-out wired to wrong bit and truncated sum
Date: 2026-12-22    Block: adder    Found by: checker
Symptom: `FAIL W=4 a=0 b=7 cin=1: got cout=1 sum=8, expected cout=0 sum=8`
Hypothesis: I thought `a + b + cin` was overflowing `sum`, so `cout` was firing early on bit 3.
Root cause: `full` was declared as `logic [W-1:0]` instead of `logic [W:0]`, and `cout` was assigned `full[W-1]` (the MSB of `sum`) instead of `full[W]`.
Fix: Changed `full` to `logic [W:0]` and assigned `cout = full[W]`, with explicit `(W+1)`-bit zero-extension on `a`, `b`, and `cin`.
Proof: `python dksf_check.py --only adder` now passes 1518/1518 checks.
Lesson: Always size intermediate sums to `W+1` bits when you need a carry-out.

## Bug 2: Decoder inferred latch when enable is low
Date: 2026-12-25    Block: decoder    Found by: checker / lint
Symptom: `FAIL en=0 (after a=0): got y=00000001, expected 00000000` (plus latch warning on `y` in `always_comb`)
Hypothesis: I expected `y` to default to zero automatically when `en` went low.
Root cause: Without an `else` branch or default assignment, `always_comb` holds the previous value of `y` when `en == 0`, inferring a latch.
Fix: Replaced the incomplete `always_comb` block with `assign y = en ? (8'd1 << a) : 8'd0;`.
Proof: `python dksf_check.py --only decoder lint` verifies both `en = 1` and `en = 0` transitions with zero latch warnings.
Lesson: Every combinational output must be assigned on every path, including the disabled case.
