import Mathlib

/-!
# OEIS A194186, differences between second-kind Ramanujan and Labos primes

Vladimir Shevelev (2011) conjectured that the sequence is unbounded and that
the indices of its nonzero terms have natural density `2 / (exp 2 + 1)`.
The sequence has offset 1. Its defining entries are OEIS A193507 and A080359.

Source: https://oeis.org/A194186
Credit: @accorneroluca, with Codex (gpt-6).
-/

namespace OMA.S_oeis_a194186

/-- The number of primes in the half-open interval `(x/2, x]`. -/
def count (x : ℕ) : ℕ := Nat.primeCounting x - Nat.primeCounting (x / 2)

/-- A193507. A prime cutoff after which the count is at least `n` at all primes. -/
noncomputable def S (n : ℕ) : ℕ :=
  sInf {p : ℕ | p.Prime ∧ ∀ q : ℕ, p ≤ q → q.Prime → n ≤ count q}

/-- A080359. The first positive integer at which the count equals `n`. -/
noncomputable def L (n : ℕ) : ℕ := sInf {x : ℕ | 0 < x ∧ count x = n}

/-- A194186. The difference at the same index, starting at index one. -/
noncomputable def a (n : ℕ) : ℤ := (S n : ℤ) - (L n : ℤ)

theorem main :
    (∀ M : ℤ, ∃ n : ℕ, 1 ≤ n ∧ M < a n) ∧
      Filter.Tendsto
        (fun N : ℕ => (((Finset.Icc 1 N).filter (fun n => a n ≠ 0)).card : ℝ) / (N : ℝ))
        Filter.atTop (nhds (2 / (Real.exp 2 + 1))) := by
  sorry

end OMA.S_oeis_a194186
