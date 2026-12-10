import Mathlib

/-!
# A half-space lower bound for the hull of common vertices

There are n pairs of coordinates. A transversal selects one coordinate in
each pair. After dilation by 2n−1, the common-vertex hull in the accompanying
construction is the nonnegative region whose transversal sums are at most
2n−1. Every explicit linear half-space description requires at least 2ⁿ rows.
-/

namespace PairHull

abbrev Space (n : ℕ) := Fin n × Bool → ℝ
abbrev Selector (n : ℕ) := Fin n → Bool

def InHull {n : ℕ} (x : Space n) : Prop :=
  (∀ p, 0 ≤ x p) ∧ ∀ s : Selector n, ∑ i, x (i, s i) ≤ 2 * (n : ℝ) - 1

def witness {n : ℕ} (s : Selector n) (p : Fin n × Bool) : ℝ :=
  if p.2 = s p.1 then 2 else 0

theorem outside {n : ℕ} (s : Selector n) : ¬ InHull (witness s) := by
  intro h
  have hs := h.2 s
  simp [witness] at hs
  linarith

theorem midpoint_inside {n : ℕ} {s t : Selector n} (hne : s ≠ t) :
    InHull ((1 / 2 : ℝ) • (witness s + witness t)) := by
  classical
  obtain ⟨j, hj⟩ : ∃ j, s j ≠ t j := Function.ne_iff.mp hne
  constructor
  · intro p
    simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul, witness]
    positivity
  · intro u
    calc
      ∑ i, ((1 / 2 : ℝ) • (witness s + witness t)) (i, u i)
          ≤ ∑ i : Fin n, ((2 : ℝ) - if i = j then 1 else 0) := by
            apply Finset.sum_le_sum
            intro i _
            simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul, witness]
            split_ifs <;> norm_num
            grind
      _ = 2 * (n : ℝ) - 1 := by simp [Finset.sum_sub_distrib, mul_comm]

/-- Every row can exclude at most one witness because different witnesses
have a feasible midpoint. -/
theorem halfspace_lower_bound {n m : ℕ} (L : Fin m → Space n →ₗ[ℝ] ℝ)
    (b : Fin m → ℝ) (desc : ∀ x, InHull x ↔ ∀ j, L j x ≤ b j) :
    2 ^ n ≤ m := by
  classical
  have separated (s : Selector n) : ∃ j, b j < L j (witness s) := by
    by_contra! h
    exact outside s ((desc _).2 h)
  choose row hrow using separated
  have inj : Function.Injective row := by
    intro s t h
    by_contra hne
    have hmid := (desc _).1 (midpoint_inside hne) (row t)
    have hs := hrow s
    rw [h] at hs
    simp only [map_smul, map_add, smul_eq_mul] at hmid
    linarith [hrow t]
  simpa [Selector] using Fintype.card_le_of_injective row inj

end PairHull
