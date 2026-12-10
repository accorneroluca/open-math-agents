import Mathlib

/-! Uniform integrability of rescaled positive GOE gaps from log-concave survival. -/
namespace GapTails
open Real Set Filter MeasureTheory
open scoped Topology

theorem logTail (g : ℝ → ℝ) (hc : ConcaveOn ℝ (Ici 0) g) (h0 : g 0 = 0)
    (h2 : g 2 ≤ -2) {t : ℝ} (ht : 2 ≤ t) : g t ≤ -t := by
  rcases ht.eq_or_lt with rfl | h
  · exact h2
  have hs := hc.slope_anti_adjacent (x := 0) (y := 2) (z := t)
    (by simp) (by exact le_trans (by norm_num) h.le) (by norm_num) h
  rw [h0, sub_zero, sub_zero] at hs
  have hdiv : (g t-g 2)/(t-2) ≤ -1 := hs.trans (by linarith)
  have := (div_le_iff₀ (by linarith : 0 < t-2)).mp hdiv
  linarith

theorem envelope (S : ℝ → ℝ) (hc : ConcaveOn ℝ (Ici 0) (fun t => log (S t)))
    (h0 : S 0 = 1) (h2 : log (S 2) ≤ -2)
    (hb : ∀ t, 0 ≤ t → 0 < S t ∧ S t ≤ 1) {t : ℝ} (ht : 0 ≤ t) :
    S t ≤ exp 2 * exp (-t) := by
  rw [← exp_add]
  by_cases large : 2 ≤ t
  · have h := logTail _ hc (by simp [h0]) h2 large
    rw [← exp_log (hb t ht).1]
    apply exp_le_exp.mpr
    linarith
  · exact (hb t ht).2.trans (one_le_exp (by linarith))

theorem integralLimit (S : ℕ → ℝ → ℝ) (L : ℝ → ℝ)
    (meas : ∀ n, Measurable (S n))
    (hc : ∀ n, ConcaveOn ℝ (Ici 0) (fun t => log (S n t)))
    (h0 : ∀ n, S n 0 = 1) (h2 : ∀ n, log (S n 2) ≤ -2)
    (hb : ∀ n t, 0 ≤ t → 0 < S n t ∧ S n t ≤ 1)
    (hl : ∀ t, 0 < t → Tendsto (fun n => S n t) atTop (𝓝 (L t))) :
    Tendsto (fun n => ∫ t in Ioi 0, S n t) atTop (𝓝 (∫ t in Ioi 0, L t)) := by
  apply tendsto_integral_of_dominated_convergence (fun t : ℝ => exp 2 * exp (-t))
  · exact fun n => (meas n).aestronglyMeasurable
  · exact (integrableOn_exp_neg_Ioi 0).const_mul _
  · intro n
    filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ioi] with t ht
    have ht' : 0 ≤ t := le_of_lt ht
    rw [Real.norm_eq_abs, abs_of_pos (hb n t ht').1]
    exact envelope _ (hc n) (h0 n) (h2 n) (hb n) ht'
  · filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ioi] with t ht
    exact hl t ht

end GapTails
