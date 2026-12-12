import Mathlib

namespace OrthogonalCrossingSpectrum

/-- Contribution to the change in crossings when an endpoint passes the other support.
The sign records which side its incident transverse edge extends towards. -/
def toggle (x lo hi : ℤ) (gains : Bool) : ℤ :=
  if lo < x ∧ x < hi then (if gains then 1 else -1) else 0

/-- For two intervals with distinct endpoints, swapping their adjacent support lines
changes the total crossing number by zero or two in either direction. The hypothesis
that the segments are adjacent in support order justifies ignoring other lines in the
geometric application. The formula below makes the endpoint calculation explicit. -/
theorem endpoint_swap {a b c d : ℤ} (hab : a < b) (hcd : c < d)
    (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d)
    (p q r s : Bool) :
    let delta := toggle a c d p + toggle b c d q + toggle c a b r + toggle d a b s
    delta = -2 ∨ delta = 0 ∨ delta = 2 := by
  dsimp only
  unfold toggle
  split_ifs <;> omega

/-- A walk on the integers with increments `0` or `±2` visits every intermediate
integer of the starting parity between its initial and terminal values. -/
theorem parity_intermediate (f : ℕ → ℤ) (m : ℕ)
    (step : ∀ i < m, f (i + 1) - f i = -2 ∨ f (i + 1) - f i = 0 ∨ f (i + 1) - f i = 2)
    (target : ℤ) (lo : f 0 ≤ target) (hi : target ≤ f m) (parity : target % 2 = f 0 % 2) :
    ∃ i ≤ m, f i = target := by
  have par : ∀ i ≤ m, f i % 2 = f 0 % 2 := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      intro hi'
      have prev := ih (by omega)
      rcases step i (by omega) with h | h | h <;> omega
  induction m with
  | zero => exact ⟨0, le_rfl, le_antisymm lo hi⟩
  | succ m ih =>
    by_cases h : target ≤ f m
    · obtain ⟨i, hi', heq⟩ := ih (fun i hi' => step i (by omega)) h (fun i hi' => par i (by omega))
      exact ⟨i, by omega, heq⟩
    · refine ⟨m + 1, le_rfl, ?_⟩
      have prev := par m (by omega)
      rcases step m (by omega) with h' | h' | h' <;> omega

#print axioms endpoint_swap
#print axioms parity_intermediate

end OrthogonalCrossingSpectrum
