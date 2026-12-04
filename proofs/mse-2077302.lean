import OMAStatements.S_mse_2077302
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

open OMA.S_mse_2077302 MeasureTheory Set

-- @julianibarz used a buyer active at a single point to make the seller objective
-- zero. An interior seller spike then violates midpoint convexity.
theorem OMA.disproof : ¬ (type_of% @OMA.S_mse_2077302.main) := by
  intro claim
  let s (w : ℝ) : ℝ := if w = 1 then 4 else 0
  let b (v : ℝ) : Option ℝ := if v = 4 then some 0 else none
  have bounds (w) : 0 ≤ s w ∧ s w ≤ 4 := by dsimp [s]; split <;> norm_num
  have gs (x w) : Gs 4 8 2 b x w = 0 := by
    unfold Gs
    rw [intervalIntegral.integral_zero_ae, mul_zero]
    filter_upwards [volume.ae_ne (4 : ℝ)] with v hv _
    simp [b, hv]
  have gc {y v : ℝ} (hy : 0 ≤ y) (hv : v ≤ 4) :
      Gc 2 8 2 (fun w => some (s w)) y v = 0 := by
    unfold Gc
    rw [intervalIntegral.integral_zero_ae, mul_zero]
    filter_upwards with w _
    simp [max_eq_right (show s w + v - 8 - y ≤ 0 by linarith [(bounds w).2])]
  have sol : IsSolution 4 2 8 2 (fun w => some (s w)) b := by
    constructor
    · intro w hw
      have hf : FeasibleX 4 8 2 b w :=
        ⟨4, by norm_num, 4, by norm_num, 0, by simp [b], by norm_num, by linarith [hw.2]⟩
      exact ⟨fun hn => (hn hf).elim, fun _ =>
        ⟨s w, (bounds w).1, rfl, fun x _ => by rw [gs, gs]⟩⟩
    · intro v hv
      have hf : FeasibleY 2 8 2 (fun w => some (s w)) v ↔ v = 4 := by
        constructor
        · rintro ⟨y, hy, w, _, x, hx, _, hu⟩
          cases hx
          linarith [(bounds w).2, hv.2]
        · rintro rfl
          exact ⟨0, by norm_num, 1, by norm_num, 4, by simp [s], by norm_num, by norm_num⟩
      exact ⟨fun hn => if_neg (hn ∘ hf.mpr), fun h =>
        ⟨0, le_rfl, if_pos (hf.mp h), fun y hy => by rw [gc hy hv.2, gc le_rfl hv.2]⟩⟩
  obtain ⟨_, _, c, d, h, _⟩ := claim 4 2 8 2 (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) _ _ sol
  have left := h 0 (by norm_num) _ rfl
  have mid := h 1 (by norm_num) _ rfl
  have right := h 2 (by norm_num) _ rfl
  have hl := (le_max_left _ _).trans left.ge
  have hr := (le_max_left _ _).trans right.ge
  rcases le_max_iff.mp mid.le with hm | hm <;> norm_num [s] at hl hr hm
  linarith
