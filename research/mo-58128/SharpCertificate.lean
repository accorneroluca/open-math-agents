import Mathlib

/-!
# Local and scalar certificates for the sharp four-clique bound

The six booleans in `profile` encode the edges 12, 13, 14, 23, 24, 34.
The graph removal and graph construction arguments are in the accompanying paper.
-/

namespace FourCliqueBound

open Finset
noncomputable section

def weight (j : ℕ) : ℝ := max 0 ((7*(j:ℝ)-9)/12)

theorem profile (a b c d e f : Bool)
    (hj : a.toNat+b.toNat+c.toNat+d.toNat+e.toNat+f.toNat ≤ 5) :
    18 * weight (a.toNat+b.toNat+c.toNat+d.toNat+e.toNat+f.toNat) ≤
      (Real.sqrt (a.toNat+b.toNat+c.toNat) + Real.sqrt (a.toNat+d.toNat+e.toNat) +
        Real.sqrt (b.toNat+d.toNat+f.toNat) + Real.sqrt (c.toNat+e.toNat+f.toNat))^2 := by
  have h2 : (14142/10000 : ℝ) ≤ Real.sqrt 2 := (Real.le_sqrt (by norm_num) (by norm_num)).2 (by norm_num)
  have h3 : (17320/10000 : ℝ) ≤ Real.sqrt 3 := (Real.le_sqrt (by norm_num) (by norm_num)).2 (by norm_num)
  have hm := mul_le_mul h2 h3 (by norm_num : (0:ℝ) ≤ 17320/10000) (Real.sqrt_nonneg 2)
  have h₂ := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
  have h₃ := Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> norm_num at hj
  all_goals norm_num [weight,max_def] <;> nlinarith only [h2,h3,hm,h₂,h₃]

theorem clean_incidence (j d : ℕ) (I : Bool) (hj : j ≤ 5) (hd : d ≤ 3)
    (light : 4 ≤ j → d ≤ 2) (contribution : I = true → d = 2) :
    (I.toNat:ℝ)+weight j*d ≤ 1+2*weight j := by
  interval_cases j <;> interval_cases d <;> cases I <;> norm_num [weight,max_def] at *

/-- Two applications of finite Cauchy–Schwarz. Here k is the degree assigned
to a vertex by a clique, w its vertex weight, and z their square-root product. -/
theorem weighted_degree_bound {V Q : Type*} [Fintype V] [Fintype Q]
    (k w z : V → Q → ℝ) (degree : V → ℝ) (W : ℝ)
    (hk : ∀ v i, 0 ≤ k v i) (hw : ∀ v i, 0 ≤ w v i)
    (hz : ∀ v i, (z v i)^2 ≤ k v i*w v i)
    (hd : ∀ v, ∑ i, k v i ≤ degree v) (hW : 0 ≤ W)
    (hp : Real.sqrt 18 * W ≤ ∑ v, ∑ i, z v i) :
    18*W^2 ≤ (Fintype.card V:ℝ) * ∑ v, degree v * ∑ i, w v i := by
  classical
  have vertex (v : V) : (∑ i, z v i)^2 ≤ degree v * ∑ i, w v i :=
    (sum_sq_le_sum_mul_sum_of_sq_le_mul univ (fun i _ => hk v i) (fun i _ => hw v i)
      (fun i _ => hz v i)).trans
      (mul_le_mul_of_nonneg_right (hd v) (sum_nonneg fun i _ => hw v i))
  have total := sum_sq_le_sum_mul_sum_of_sq_le_mul (r := fun v => ∑ i, z v i)
    (f := fun _ => (1:ℝ)) (g := fun v => degree v * ∑ i, w v i) univ
    (fun _ _ => zero_le_one)
    (fun v _ => mul_nonneg ((sum_nonneg fun i _ => hk v i).trans (hd v))
      (sum_nonneg fun i _ => hw v i)) (fun v _ => by simpa using vertex v)
  have h := (pow_le_pow_left₀ (mul_nonneg (Real.sqrt_nonneg 18) hW) hp 2).trans total
  simpa [mul_pow] using h

theorem schur_sorted {a b c : ℝ} (hc : 0 ≤ c) (hbc : c ≤ b) (hab : b ≤ a)
    (hs : a+b+c = 1) : 4*(a*b+b*c+c*a)-9*a*b*c ≤ 1 := by
  have hi : (a+b+c)^3+9*a*b*c-4*(a+b+c)*(a*b+b*c+c*a) =
      (a-b)^2*(a+b-c)+c*((a-c)*(b-c)) := by ring
  rw [hs] at hi
  nlinarith only [hi,mul_nonneg (sq_nonneg (a-b)) (by linarith : 0 ≤ a+b-c),
    mul_nonneg hc (mul_nonneg (sub_nonneg.mpr (hbc.trans hab)) (sub_nonneg.mpr hbc))]

/-- Finite error terms may be used for discarded edges and triangles. -/
theorem sharp_bound {γ δ τ u s ε η θ : ℝ} (active : u ≤ δ)
    (count : 3*τ ≤ u+2*s-18*s^2+ε) (charges : (7*γ-9*u)/6 ≤ 2*s+η)
    (triangles : (4*γ-1)/3-θ ≤ 3*τ) : γ-δ ≤ 2/9+(2/5)*(ε+η+θ) := by
  nlinarith only [active,count,charges,triangles,sq_nonneg (s-1/9)]

end
end FourCliqueBound
