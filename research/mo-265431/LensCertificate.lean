import Mathlib

/-!
# Centered disk of an intersection of two congruent disks

The maximal centered disk is characterized even when the available rotations
are specified only by density on the unit circle.
-/

namespace CentroidLens

open Metric Set

theorem radial_test (a b : ℂ) (R : ℝ) :
    (∀ q : ℂ, ‖q‖=1 → ‖a+q*b‖ ≤ R) ↔ ‖a‖+‖b‖ ≤ R := by
  constructor
  · intro test
    by_cases ha : a=0
    · simpa [ha] using test 1 (by simp)
    by_cases hb : b=0
    · simpa [hb] using test 1 (by simp)
    have hna := norm_pos_iff.mpr ha
    have hnb := norm_pos_iff.mpr hb
    let s : ℝ := ‖b‖/‖a‖
    let q : ℂ := (s:ℂ)*a/b
    have hs : 0 ≤ s := (div_pos hnb hna).le
    have hn : ‖q‖ = 1 := by
      simp [q,s,Complex.norm_real,hna.ne',hnb.ne']
    have he : a+q*b = ((1+s:ℝ):ℂ)*a := by
      simp [q,hb]
      ring
    have h := test q hn
    rw [he,norm_mul,Complex.norm_real,Real.norm_eq_abs,
      abs_of_nonneg (by linarith : 0 ≤ 1+s)] at h
    dsimp [s] at h
    field_simp at h
    linarith
  · intro h q hq
    exact (norm_add_le a (q*b)).trans (by simpa [norm_mul,hq] using h)

theorem dense_radial_test (q : ℕ → ℂ) (a b : ℂ) (R : ℝ)
    (dense : sphere (0:ℂ) 1 ⊆ closure (range q))
    (h : ∀ n, ‖a+q n*b‖ ≤ R) : ‖a‖+‖b‖ ≤ R := by
  apply (radial_test _ _ _).mp
  intro v hv
  have cl : IsClosed {u : ℂ | ‖a+u*b‖ ≤ R} := isClosed_le (by fun_prop) continuous_const
  apply closure_minimal (s := range q) ?_ cl (dense (by simpa [mem_sphere] using hv))
  rintro _ ⟨n,rfl⟩
  exact h n

/-- In coordinates centered at the midpoint, the disk centers are ±a.
All rotations of a point about the midpoint lie in the lens exactly when
that point belongs to the disk of radius R−‖a‖. -/
theorem lens_disk (a z : ℂ) (R : ℝ) :
    (∀ q : ℂ, ‖q‖=1 → ‖a+q*z‖ ≤ R ∧ ‖-a+q*z‖ ≤ R) ↔ ‖z‖ ≤ R-‖a‖ := by
  constructor
  · intro h
    have := (radial_test _ _ _).mp fun q hq => (h q hq).1
    linarith
  · intro h q hq
    refine ⟨(radial_test a z R).mpr (by linarith) q hq,
      (radial_test (-a) z R).mpr ?_ q hq⟩
    rw [norm_neg]
    linarith

theorem strip_intersection {x y s c : ℝ} (hy : |y| ≤ 7/6)
    (hr : |-x*s+y*c| ≤ 7/6) (hc : |c| ≤ 1) (hs : 0 < |s|) :
    |x| ≤ (7/3)/|s| := by
  apply (le_div_iff₀ hs).mpr
  calc
    |x| * |s| = |y*c-(-x*s+y*c)| := by rw [← abs_mul]; congr 1; ring
    _ ≤ |y*c| + |-x*s+y*c| := abs_sub _ _
    _ ≤ 7/3 := by rw [abs_mul]; nlinarith [mul_le_mul hy hc (abs_nonneg c) (by norm_num)]

end CentroidLens
