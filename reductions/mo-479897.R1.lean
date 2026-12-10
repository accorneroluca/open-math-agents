import OMAStatements.S_mo_479897

/-!
# Boundary components of cylinders collapsing to an interval

`H1` estimates the length of one boundary circle from its diameter measured
in the cylinder. Fujioka's Theorem 6.5 bounds the one-dimensional Hausdorff
measure of an extremal subset in a fixed-radius ambient ball. Apply it to the
whole boundary after scaling distances by `1 / δ`, with `0 < δ ≤ 1`.
A circle of diameter at most `δ` then lies in a radius-two ball, and rescaling
back gives a bound proportional to `δ` for its length.
https://doi.org/10.1007/s12220-024-01864-7

`H2` concerns the ambient diameters alone. Perelman's doubling theorem gives
Alexandrov tori with the same lower curvature bound. A subsequential limit of
the doubles is covered by two isometric copies of the limiting segment.
Richard's Theorem A.1 on smoothing closed Alexandrov surfaces and Katz's
Theorem 4.1 on tori exclude a segment as this limit. On the resulting circle
the doubling involution is a reflection: its quotient is the segment. Each
connected boundary component has a connected limit in its two-point fixed set.
https://arxiv.org/abs/1204.5461 and https://arxiv.org/abs/2002.07523

The geometric hypotheses below remain to be formalized. The implication proved
here combines their uniform estimates for the two circles to obtain convergence
of the perimeter in https://mathoverflow.net/questions/479897.
-/

namespace OMA.R_mo_479897_R1

open OMA.S_mo_479897 Set Filter
open scoped Interval

/-- Uniform local length estimate for either boundary circle of one cylinder. -/
def H1 : Prop := ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
  ∀ m : CylinderMetric,
    (∀ p : Point, p.1 ∈ Icc 0 1 → -1 ≤ gaussCurvature m p) → convexBoundary m →
    ∀ r : ℝ, r = 0 ∨ r = 1 →
    (∀ p q : CylinderPoint, p.val.1 = r → q.val.1 = r → intrinsicDist m p q ≤ δ) →
    abs (∫ θ in (0 : ℝ)..1, Real.sqrt (m.g 1 1 (r, θ))) < ε

/-- Collapse to a positive segment forces every same-component pair of boundary
points to be close in the ambient distance, uniformly in the chosen pair. -/
def H2 : Prop := ∀ m : ℕ → CylinderMetric,
  (∀ n (p : Point), p.1 ∈ Icc 0 1 → -1 ≤ gaussCurvature (m n) p) →
  (∀ n, convexBoundary (m n)) → ∀ L : ℝ, 0 < L → convergesToSegment m L →
  ∀ δ : ℝ, 0 < δ → ∃ N : ℕ, ∀ n ≥ N, ∀ r : ℝ, r = 0 ∨ r = 1 →
    ∀ p q : CylinderPoint, p.val.1 = r → q.val.1 = r → intrinsicDist (m n) p q ≤ δ

theorem main : H1 → H2 → type_of% @OMA.S_mo_479897.main := by
  intro lengths diameters m curvature convex L hL collapse
  apply Metric.tendsto_atTop.2
  intro ε hε
  obtain ⟨δ, hδ, lengthBound⟩ := lengths (ε / 2) (half_pos hε)
  obtain ⟨N, small⟩ := diameters m curvature convex L hL collapse δ hδ
  refine ⟨N, fun n hn => ?_⟩
  have side (r : ℝ) (hr : r = 0 ∨ r = 1) :=
    lengthBound (m n) (curvature n) (convex n) r hr (small n hn r hr)
  rw [Real.dist_eq, sub_zero, boundaryLength]
  exact (abs_add_le ..).trans_lt ((add_lt_add (side 0 (Or.inl rfl))
    (side 1 (Or.inr rfl))).trans_eq (add_halves ε))

end OMA.R_mo_479897_R1
