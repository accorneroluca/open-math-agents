import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic

/-!
# A quantitative obstruction to prescribing four outer disk radii

In the wheel on four rim vertices, let three rim disks have radius one and
the fourth radius s. Every packing has s > 1/16. Ori Gurel-Gurevich
suggested the instance s = 1/100 in the discussion of MathOverflow 110141.

The proof uses only a subset of the required distances, so it holds for
balls in every real inner-product space. Coordinates are translated so that
the central ball has center zero. The radius-s ball at d is tangent to the
central ball and to the unit balls at a and c.

The final lemmas verify the discriminant of a Möbius image of a circle, the
opposite-curvature identity, and the parameter used to realize any admissible
quadruple of positive rim curvatures in the square model.
-/

namespace WheelObstruction

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Sum of the three squared side lengths, expressed using the centroid. -/
private theorem threeSides (a b c : E) :
    ‖a - b‖^2 + ‖a - c‖^2 + ‖b - c‖^2 + ‖a + b + c‖^2 =
      3 * (‖a‖^2 + ‖b‖^2 + ‖c‖^2) := by
  simp only [norm_sub_sq_real, norm_add_sq_real, inner_add_left]
  ring

private theorem midpointIdentity (a c z : E) :
    ‖(1 / 2 : ℝ) • (a + c) - z‖^2 + ‖a - c‖^2 / 4 =
      (‖a - z‖^2 + ‖c - z‖^2) / 2 := by
  have hmid : (1 / 2 : ℝ) • (a + c) - z = (1 / 2 : ℝ) • ((a - z) + (c - z)) := by
    module
  have hdiff : a - c = (a - z) - (c - z) := by abel
  rw [hmid, hdiff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]
  rw [mul_pow, norm_add_sq_real (a-z) (c-z), norm_sub_sq_real (a-z) (c-z)]
  ring

/-- Three disjoint unit balls tangent to a fourth force a lower bound on its radius. -/
private theorem hub_lower_bound (a b c : E) {R : ℝ} (hR : 0 ≤ R)
    (ha : ‖a‖ = R+1) (hb : ‖b‖ = R+1) (hc : ‖c‖ = R+1)
    (hab : 2 ≤ ‖a-b‖) (hac : 2 ≤ ‖a-c‖) (hbc : 2 ≤ ‖b-c‖) :
    2 / 13 < R := by
  have h := threeSides a b c
  rw [ha, hb, hc] at h
  have h12 : 12 ≤ 9 * (R+1)^2 := by
    nlinarith [sq_nonneg ‖a+b+c‖,
      pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2) hab 2,
      pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2) hac 2,
      pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2) hbc 2]
  by_contra! hsmall
  have hs : (R+1)^2 ≤ (2/13+1 : ℝ)^2 :=
    pow_le_pow_left₀ (by linarith) (by linarith) 2
  linarith

theorem rim_radius_gt_one_sixteenth (a b c d : E) {R s : ℝ}
    (hR : 0 ≤ R) (hs : 0 ≤ s)
    (ha : ‖a‖ = R+1) (hb : ‖b‖ = R+1) (hc : ‖c‖ = R+1)
    (hd : ‖d‖ = R+s)
    (hab : 2 ≤ ‖a-b‖) (hac : 2 ≤ ‖a-c‖) (hbc : 2 ≤ ‖b-c‖)
    (had : ‖a-d‖ = 1+s) (hcd : ‖c-d‖ = 1+s) :
    1 / 16 < s := by
  by_contra! hsmall
  have hhub := hub_lower_bound a b c hR ha hb hc hab hac hbc
  let m := (1/2 : ℝ) • (a+c)
  have horigin := midpointIdentity a c 0
  change ‖m - 0‖^2 + ‖a-c‖^2 / 4 = (‖a-0‖^2 + ‖c-0‖^2)/2 at horigin
  simp only [sub_zero, ha, hc] at horigin
  have htiny := midpointIdentity a c d
  change ‖m-d‖^2 + ‖a-c‖^2 / 4 = (‖a-d‖^2 + ‖c-d‖^2)/2 at htiny
  rw [had, hcd] at htiny
  have hmid : ‖m-d‖ ≤ 23 / 64 := by
    have hs2 : (1+s)^2 ≤ (1+1/16 : ℝ)^2 :=
      pow_le_pow_left₀ (by linarith) (by linarith) 2
    nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2) hac 2,
      sq_nonneg (‖m-d‖ - 23/64)]
  have hdist : ‖m‖ ≤ ‖m-d‖ + (R+s) := by
    simpa [hd] using norm_sub_le (m-d) (-d)
  have hsq := pow_le_pow_left₀ (norm_nonneg m) hdist 2
  have hdiff : R-s ≤ (R+s)*(s+‖m-d‖) := by nlinarith
  have hprod : (R+s)*(s+‖m-d‖) ≤ (R+s)*(27/64) :=
    mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  linarith

/-- Signed image curvature of a unit circle under a Möbius map. Here c,d are
the denominator coefficients, and scale is the absolute value of the determinant. -/
noncomputable def imageCurvature (c d : ℂ) (scale : ℝ) (z : ℂ) : ℝ :=
  (Complex.normSq (c*z+d) - Complex.normSq c) / scale

open scoped ComplexConjugate in
/-- The discriminant of the image-circle equation obtained by substituting the
inverse map. Completing the square therefore gives radius |ad−bc|/A, where
A = |d+cz|²−|c|² is positive for a bounded image disk. -/
theorem image_circle_discriminant (a b c d z : ℂ) :
    Complex.normSq (conj (d+c*z) * (b+a*z) - conj c * a) -
      (Complex.normSq (d+c*z) - Complex.normSq c) *
        (Complex.normSq (b+a*z) - Complex.normSq a) = Complex.normSq (a*d-b*c) := by
  have h (u v : ℂ) :
      Complex.normSq (conj u*v - conj c*a) -
        (Complex.normSq u - Complex.normSq c) * (Complex.normSq v - Complex.normSq a) =
        Complex.normSq (u*a-c*v) := by
    simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re,
      Complex.mul_im, Complex.conj_re, Complex.conj_im]
    ring
  rw [h, show (d+c*z)*a-c*(b+a*z) = a*d-b*c by ring]

private theorem oppositeSum (c d : ℂ) (scale : ℝ) (z : ℂ) :
    imageCurvature c d scale z + imageCurvature c d scale (-z) =
      2 * (Complex.normSq c * Complex.normSq z + Complex.normSq d - Complex.normSq c)
        / scale := by
  simp only [imageCurvature, mul_neg, Complex.normSq_add, Complex.normSq_neg,
    map_mul, neg_mul, Complex.neg_re]
  ring

/-- In a Möbius image of the square model, the reciprocal radii of opposite
rim disks have equal sums. It suffices that the two antipodal center pairs
have equal norms. Reflection also preserves this condition. -/
theorem opposite_curvature_sums_eq (c d z w : ℂ) (scale : ℝ)
    (h : Complex.normSq z = Complex.normSq w) :
    imageCurvature c d scale z + imageCurvature c d scale (-z) =
    imageCurvature c d scale w + imageCurvature c d scale (-w) := by
  rw [oppositeSum, oppositeSum, h]

/-- For q = √2 K and L = √(x²+y²), choose the modulus t of the denominator
coefficient of the Möbius map realizing curvatures K+x, K+y, K−x, K−y. -/
theorem amplitude_parameter {q L : ℝ} (hL : 0 ≤ L) (hq : L < q) :
    ∃ t : ℝ, 0 ≤ t ∧ t < 1 ∧ 2*q*t = L*(1+t^2) := by
  let b := Real.sqrt (q^2 - L^2)
  have hb : 0 ≤ b := Real.sqrt_nonneg _
  have hsq : L^2 ≤ q^2 := pow_le_pow_left₀ hL hq.le 2
  have hb2 : b^2 = q^2 - L^2 := Real.sq_sqrt (sub_nonneg.mpr hsq)
  have hden : 0 < q+b := by linarith
  refine ⟨L/(q+b), div_nonneg hL hden.le, (div_lt_one hden).2 (by linarith), ?_⟩
  field_simp
  nlinarith [congrArg (fun x : ℝ => L*x) hb2]

end WheelObstruction
