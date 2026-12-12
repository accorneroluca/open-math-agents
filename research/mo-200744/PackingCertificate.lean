import Mathlib

/-! Two ingredients of the single-exponential representation bound for MathOverflow 200744:
a compact search can cap the square side at twice the number of disks, and separation of
the desired root explicitly produces a small dyadic isolating interval. -/

namespace SquarePackingRepresentation

def fits (n : ℕ) (L : ℝ) : Prop :=
  0 ≤ L ∧ ∃ x y : Fin n → ℝ,
    (∀ i, 1 ≤ x i ∧ x i + 1 ≤ L ∧ 1 ≤ y i ∧ y i + 1 ≤ L) ∧
    ∀ i j, i ≠ j → 4 ≤ (x i - x j) ^ 2 + (y i - y j) ^ 2

theorem side_at_least_two {n : ℕ} (hn : 1 ≤ n) {L : ℝ} (h : fits n L) : 2 ≤ L := by
  obtain ⟨_, x, _, walls, _⟩ := h
  obtain ⟨left, right, _⟩ := walls ⟨0, hn⟩
  linarith

theorem row_fits (n : ℕ) (hn : 1 ≤ n) : fits n (2 * n) := by
  refine ⟨by positivity, (fun i => 2 * (i.val : ℝ) + 1), (fun _ => 1), ?_, ?_⟩
  · intro i
    have h : (i.val : ℝ) + 1 ≤ n := by exact_mod_cast i.isLt
    have h' : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have hzero : (0 : ℝ) ≤ i.val := by positivity
    exact ⟨by linarith, by linarith, le_rfl, by linarith⟩
  · intro i j h
    have hij : i.val ≠ j.val := fun h' => h (Fin.ext h')
    rcases lt_or_gt_of_ne hij with h' | h'
    · have hstep : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast h'
      nlinarith [sq_nonneg ((j.val : ℝ) - (i.val : ℝ) - 1)]
    · have hstep : (j.val : ℝ) + 1 ≤ i.val := by exact_mod_cast h'
      nlinarith [sq_nonneg ((i.val : ℝ) - (j.val : ℝ) - 1)]

def isolates (p : Polynomial ℤ) (a b : ℚ) (L : ℝ) : Prop :=
  p ≠ 0 ∧ (a : ℝ) < L ∧ L < (b : ℝ) ∧ Polynomial.aeval L p = 0 ∧
  ∀ t : ℝ, (a : ℝ) < t → t < (b : ℝ) → Polynomial.aeval t p = 0 → t = L

/-- In applications choose the positive denominator to be a power of two. Both rational
endpoints are strict even when the target itself is a grid point. -/
theorem isolation_on_mesh (p : Polynomial ℤ) (L : ℝ) (den cap : ℕ)
    (hd : 0 < den) (hlo : 0 ≤ L) (hhi : L ≤ cap) (hp : p ≠ 0)
    (hroot : Polynomial.aeval L p = 0)
    (separated : ∀ t : ℝ, Polynomial.aeval t p = 0 → t ≠ L → 2 / (den : ℝ) ≤ |t - L|) :
    ∃ k : ℤ, 0 ≤ k ∧ k ≤ (den : ℤ) * cap ∧
      isolates p (((k : ℚ) - 1) / den) (((k : ℚ) + 1) / den) L := by
  let k := ⌊L * den⌋
  have hd' : (0 : ℝ) < den := by exact_mod_cast hd
  have hk : (k : ℝ) ≤ L * den := Int.floor_le _
  have hk' : L * den < (k : ℝ) + 1 := Int.lt_floor_add_one _
  have hcap : (k : ℝ) ≤ (den : ℝ) * cap := by
    calc
      (k : ℝ) ≤ L * den := hk
      _ ≤ (cap : ℝ) * den := mul_le_mul_of_nonneg_right hhi hd'.le
      _ = (den : ℝ) * cap := mul_comm _ _
  refine ⟨k, Int.floor_nonneg.mpr (mul_nonneg hlo hd'.le), by exact_mod_cast hcap, ?_⟩
  unfold isolates
  push_cast
  have ha : ((k : ℝ) - 1) / den < L := (div_lt_iff₀ hd').2 (by linarith)
  have hb : L < ((k : ℝ) + 1) / den := (lt_div_iff₀ hd').2 hk'
  refine ⟨hp, ha, hb, hroot, ?_⟩
  intro t hat htb ht
  by_contra hne
  have hdist := separated t ht hne
  have width : ((k : ℝ) + 1) / den - ((k : ℝ) - 1) / den = 2 / den := by ring
  rw [← width] at hdist
  exact (not_lt_of_ge hdist) (abs_lt.mpr ⟨by linarith, by linarith⟩)

#print axioms row_fits
#print axioms side_at_least_two
#print axioms isolation_on_mesh

end SquarePackingRepresentation
