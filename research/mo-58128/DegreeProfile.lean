import Mathlib

/-!
# A degree bound from the endpoint probabilities of oriented edges

Here E is the set of oriented edges and p is the endpoint distribution on
the nonisolated vertices. The marginal identity states that both orientations
are counted. The upper bound on the product sum removes the diagonal.
-/

open Finset Real
namespace HigherCliqueBound
noncomputable section

private theorem jensen_exp {ι : Type*} (s : Finset ι) (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hs : ∑ i ∈ s, w i = 1) :
    exp (∑ i ∈ s, w i*z i) ≤ ∑ i ∈ s, w i*exp (z i) := by
  simpa only [smul_eq_mul] using
    convexOn_exp.map_sum_le hw hs (fun i _ => Set.mem_univ (z i))

theorem endpoint_bound {V : Type*} [Fintype V] (E : Finset (V×V))
    (p : V → ℝ) (hp : ∀ v, 0 < p v) (hs : ∑ v, p v = 1) (hq : 0 < (E.card:ℝ))
    (marginal : ∀ z : V → ℝ, ∑ e ∈ E, (z e.1+z e.2) = 2*E.card*∑ v, p v*z v)
    (diagonal : ∑ e ∈ E, p e.1*p e.2 ≤ 1-∑ v, (p v)^2) :
    (E.card:ℝ) ≤ (∑ v, sqrt (p v))^2*((∑ v, sqrt (p v))^2-1) := by
  classical
  let H := ∑ v, p v*log (p v)
  let B := exp H
  let N := (∑ v, sqrt (p v))^2
  have hB : 0 < B := exp_pos _
  have hsum : B ≤ ∑ v, (p v)^2 := by
    simpa [B,H,exp_log (hp _),pow_two] using
      jensen_exp univ p (fun v => log (p v)) (fun v _ => (hp v).le) hs
  have hi (v : V) : p v*exp (-log (p v)/2) = sqrt (p v) := by
    apply Real.log_injOn_pos (mul_pos (hp _) (exp_pos _)) (sqrt_pos_of_pos (hp _))
    rw [log_mul (hp _).ne' (exp_pos _).ne',log_exp,log_sqrt (hp v).le]
    ring
  have hN : 1/B ≤ N := by
    have h := jensen_exp univ p (fun v => -log (p v)/2) (fun v _ => (hp v).le) hs
    simp only [hi] at h
    have hH : ∑ v, p v*(-log (p v)/2) = -H/2 := by
      calc
        _ = ∑ v, ((-1/2:ℝ)*(p v*log (p v))) := by apply sum_congr rfl; intros; ring
        _ = (-1/2:ℝ)*H := (mul_sum ..).symm
        _ = -H/2 := by ring
    rw [hH] at h
    have sq := pow_le_pow_left₀ (exp_pos _).le h 2
    simpa [N,B,pow_two,← exp_add,show -H/2+(-H/2) = -H by ring,exp_neg] using sq
  have hc : (E.card:ℝ)*B^2 ≤ 1-∑ v, (p v)^2 := by
    have hav : ∑ _ ∈ E, (1:ℝ)/E.card = 1 := by simp [hq.ne']
    have h := jensen_exp E (fun _ => 1/E.card) (fun e => log (p e.1)+log (p e.2))
      (fun _ _ => by positivity) hav
    rw [← mul_sum,marginal (fun v => log (p v))] at h
    have hH : (1/(E.card:ℝ))*(2*E.card*∑ v, p v*log (p v))=H+H := by
      dsimp [H]
      field_simp
      ring
    rw [hH,exp_add] at h
    simp only [exp_add,exp_log (hp _),← mul_sum] at h
    have hh : B*B*E.card ≤ ∑ e ∈ E,p e.1*p e.2 := by
      change B*B ≤ (1/E.card)*∑ e ∈ E,p e.1*p e.2 at h
      field_simp at h
      linarith
    nlinarith
  have hB1 : B ≤ 1 := by nlinarith [mul_nonneg hq.le (sq_nonneg B)]
  have hInv : 1 ≤ 1/B := (le_div_iff₀ hB).mpr (by linarith)
  have hmul : (E.card:ℝ) ≤ (1/B)*(1/B-1) := by
    apply (mul_le_mul_iff_of_pos_right (sq_pos_of_pos hB)).mp
    have hcancel : (1/B)*(1/B-1)*B^2=1-B := by field_simp
    rw [hcancel]
    linarith
  exact hmul.trans (mul_le_mul hN (by linarith) (by linarith) (hInv.trans hN |>.trans' (by norm_num)))

end
end HigherCliqueBound
