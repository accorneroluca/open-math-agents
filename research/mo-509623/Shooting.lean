import Mathlib

/-! Equal-cost interval partitions obtained by shooting with a clamped inverse. -/

namespace ParallelCuts

def cut (step : ℝ → ℝ → ℝ) (d : ℝ) : ℕ → ℝ
  | 0 => 0
  | k + 1 => step (cut step d k) d

theorem cut_continuous {step : ℝ → ℝ → ℝ}
    (hstep : Continuous fun p : ℝ × ℝ => step p.1 p.2) (k : ℕ) :
    Continuous fun d => cut step d k := by
  induction k with
  | zero => exact continuous_const
  | succ k ih => exact hstep.comp (ih.prodMk continuous_id)

/-- Continuity of the shots and opposite residual signs give a target with
the prescribed final cost. -/
theorem shooting_target {step cost : ℝ → ℝ → ℝ} {left right : ℝ}
    (hstep : Continuous fun p : ℝ × ℝ => step p.1 p.2)
    (hcost : Continuous fun a => cost a 1) (k : ℕ) (hlr : left ≤ right)
    (hleft : left ≤ cost (cut step left k) 1) (hright : cost (cut step right k) 1 ≤ right) :
    ∃ d ∈ Set.Icc left right, cost (cut step d k) 1 = d := by
  let residual := fun d => cost (cut step d k) 1 - d
  have hc : Continuous residual := (hcost.comp (cut_continuous hstep k)).sub continuous_id
  obtain ⟨d, hd, he⟩ := intermediate_value_Icc' hlr hc.continuousOn
    (show (0 : ℝ) ∈ Set.Icc (residual right) (residual left) from
      ⟨sub_nonpos.mpr hright, sub_nonneg.mpr hleft⟩)
  exact ⟨d, hd, sub_eq_zero.mp he⟩

/-- At an interior final shot with target strictly above the diagonal, all
earlier shots advance strictly and their original costs equal the target. -/
theorem past_shots {step cost : ℝ → ℝ → ℝ} (d : ℝ)
    (bounds : ∀ a ∈ Set.Icc (0 : ℝ) 1, a ≤ step a d ∧ step a d ≤ 1)
    (stall : ∀ a ∈ Set.Icc (0 : ℝ) 1, step a d = a → d ≤ cost a a)
    (hit : ∀ a ∈ Set.Icc (0 : ℝ) 1, a < step a d → step a d < 1 → cost a (step a d) = d)
    (increase : ∀ a b : ℝ, a < b → cost a a < cost a b) (k : ℕ)
    (hend : cut step d k < 1) (hdiag : cost (cut step d k) (cut step d k) < d) :
    ∀ j < k, cut step d j < cut step d (j + 1) ∧ cost (cut step d j) (cut step d (j + 1)) = d := by
  have level : ∀ j, cut step d j ∈ Set.Icc (0 : ℝ) 1 := by
    intro j
    induction j with
    | zero => exact ⟨le_rfl, zero_le_one⟩
    | succ j ih => exact ⟨ih.1.trans (bounds _ ih).1, (bounds _ ih).2⟩
  induction k with
  | zero => intro j hj; omega
  | succ k ih =>
    let a := cut step d k
    have ha := level k
    have hb : step a d < 1 := hend
    have hlt : a < step a d := by
      apply lt_of_le_of_ne (bounds a ha).1
      intro he
      have h := stall a ha he.symm
      have h' : cost (step a d) (step a d) < d := hdiag
      rw [← he] at h'
      exact (not_lt_of_ge h) h'
    have hd := hit a ha hlt hb
    have hp : cost a a < d := hd ▸ increase a (step a d) hlt
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · exact ih (hlt.trans hb) hp j hj
    · exact ⟨hlt, hd⟩

/-- The two neighboring points along a straight edge cannot both be as close
to the other chord endpoint as their midpoint. Here u,v is the displacement. -/
theorem edge_strict (x y u v : ℝ) (h : 0 < u ^ 2 + v ^ 2) :
    x ^ 2 + y ^ 2 < (x + u) ^ 2 + (y + v) ^ 2 ∨
      x ^ 2 + y ^ 2 < (x - u) ^ 2 + (y - v) ^ 2 := by
  by_contra! hle
  nlinarith [hle.1, hle.2]

/-! Five strips in the acute triangle (0,0), (5,0), (2,3).
Coordinates below are multiplied by 20,000,000. -/

private def levels (i : Fin 6) : ℤ :=
  ![0, 33300716, 39788112, 42011878, 57549748, 100000000] i

private def height (x : ℤ) := min (3 * x / 2) (100000000 - x)

private def vertices (i : Fin 5) : List (ℤ × ℤ) :=
  let a := levels i.castSucc
  let b := levels i.succ
  [(a, 0), (b, 0), (a, height a), (b, height b)] ++
    (if a ≤ 40000000 ∧ 40000000 ≤ b then [(40000000, 60000000)] else [])

private def sqDist (p q : ℤ × ℤ) := (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2

def exampleDiameterSquared (i : Fin 5) : ℤ :=
  ((vertices i).flatMap fun p => (vertices i).map (sqDist p)).foldl max 0

set_option maxRecDepth 8192 in
theorem five_acute_pieces : ∀ i : Fin 5,
    levels i.castSucc < levels i.succ ∧
    60033718 ^ 2 < exampleDiameterSquared i ∧ exampleDiameterSquared i < 60033724 ^ 2 := by
  decide +kernel

end ParallelCuts
