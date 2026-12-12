import Mathlib

/-!
# Exact 28-step constants for the dyadic prime-count record calculation

The list entry at height `s` is the weighted count of walks ending at `s`
without visiting negative heights. An up-step has weight two and a down-step
weight one. The paper derives the density bound that uses these integers.
-/

namespace PrimeRecordDensity

private def advance (counts : List ℕ) : List ℕ :=
  (0 :: counts.map (2 * ·)).zipWith (· + ·) (counts.drop 1 ++ [0, 0])

def survivingWeight (steps start : ℕ) : ℕ :=
  ((advance^[steps]) (List.replicate start 0 ++ [1])).sum

set_option maxHeartbeats 1000000 in
theorem exactWeights :
    survivingWeight 27 0 = 3840133464064 ∧ survivingWeight 28 1 = 17258691575808 := by
  decide

theorem finiteWindowBound :
    (6 / 25 : ℚ) <
      1 - 3 * (2 * survivingWeight 27 0 / 3 ^ 28 : ℚ) *
        (survivingWeight 28 1 / 3 ^ 28 : ℚ) := by
  rw [exactWeights.1, exactWeights.2]
  norm_num

end PrimeRecordDensity

#print axioms PrimeRecordDensity.exactWeights
#print axioms PrimeRecordDensity.finiteWindowBound
