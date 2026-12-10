import Mathlib.Analysis.Calculus.ContDiff.Defs
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
# Boundary length of Riemannian cylinders collapsing to a segment

Source: https://mathoverflow.net/questions/479897 (asv).
Formalization: accorneroluca, with Codex (gpt-6).

Use coordinates `(s, θ)` on the covering strip of `[0,1] × (ℝ/ℤ)`.
Smooth metric coefficients up to its two boundary circles can be extended
smoothly and periodically to the full plane, by extending across collars
and using a cutoff. Positive definiteness is imposed only on the strip.
-/

namespace OMA.S_mo_479897

open Set Filter
open scoped BigOperators Interval ContDiff

abbrev Point := ℝ × ℝ
abbrev Index := Fin 2

/-- Matrix entries in the radial and angular coordinates, in that order. -/
structure CylinderMetric where
  g : Index → Index → Point → ℝ
  smooth : ∀ i j, ContDiff ℝ ∞ (g i j)
  periodic : ∀ i j s θ, g i j (s, θ + 1) = g i j (s, θ)
  symmetric : ∀ i j p, g i j p = g j i p
  positive : ∀ p : Point, p.1 ∈ Icc 0 1 → 0 < g 0 0 p ∧
    0 < g 0 0 p * g 1 1 p - (g 0 1 p) ^ 2

noncomputable section

def det (m : CylinderMetric) (p : Point) : ℝ :=
  m.g 0 0 p * m.g 1 1 p - (m.g 0 1 p) ^ 2

def inverseEntry (m : CylinderMetric) (i j : Index) (p : Point) : ℝ :=
  (if i = j then (if i = 0 then m.g 1 1 p else m.g 0 0 p)
   else -(m.g 0 1 p)) / det m p

def coordinateDeriv (i : Index) (f : Point → ℝ) (p : Point) : ℝ :=
  if i = 0 then deriv (fun s => f (s, p.2)) p.1
  else deriv (fun θ => f (p.1, θ)) p.2

/-- `christoffel m k i j` is the coefficient Γᵏᵢⱼ of the metric connection. -/
def christoffel (m : CylinderMetric) (k i j : Index) (p : Point) : ℝ :=
  (∑ l : Index, inverseEntry m k l p *
    (coordinateDeriv i (m.g j l) p + coordinateDeriv j (m.g i l) p -
      coordinateDeriv l (m.g i j) p)) / 2

/-- The sectional curvature `⟨R(∂₀,∂₁)∂₁,∂₀⟩ / det g`. -/
def gaussCurvature (m : CylinderMetric) (p : Point) : ℝ :=
  (∑ k : Index, m.g 0 k p *
    (coordinateDeriv 0 (christoffel m k 1 1) p -
     coordinateDeriv 1 (christoffel m k 0 1) p +
     ∑ l : Index, (christoffel m l 1 1 p * christoffel m k 0 l p -
       christoffel m l 0 1 p * christoffel m k 1 l p))) / det m p

/-- For the tangent ∂θ, the radial component of its covariant acceleration
is Γ⁰₁₁. The inward side is increasing s at 0 and decreasing s at 1. -/
def convexBoundary (m : CylinderMetric) : Prop :=
  ∀ θ : ℝ, 0 ≤ christoffel m 0 1 1 (0, θ) ∧ christoffel m 0 1 1 (1, θ) ≤ 0

def pathSpeed (m : CylinderMetric) (c : ℝ → Point) (t : ℝ) : ℝ :=
  let u := deriv (fun r => (c r).1) t
  let v := deriv (fun r => (c r).2) t
  Real.sqrt (m.g 0 0 (c t) * u ^ 2 + 2 * m.g 0 1 (c t) * u * v +
    m.g 1 1 (c t) * v ^ 2)

/-- A unique representative of each point of the quotient cylinder. -/
abbrev CylinderPoint := {p : Point // p.1 ∈ Icc 0 1 ∧ p.2 ∈ Ico 0 1}

/-- Intrinsic path distance. Lifts stay in the strip and can wind any
integer number of times. C¹ curves suffice: a piecewise smooth curve can
be reparametrized to have zero velocity at each join and at its endpoints. -/
def intrinsicDist (m : CylinderMetric) (p q : CylinderPoint) : ℝ :=
  sInf {len : ℝ | ∃ c : ℝ → Point, ContDiff ℝ 1 c ∧
    (∀ t ∈ Icc (0 : ℝ) 1, (c t).1 ∈ Icc 0 1) ∧ c 0 = p.val ∧
    (∃ k : ℤ, c 1 = (q.val.1, q.val.2 + k)) ∧
    len = ∫ t in (0 : ℝ)..1, pathSpeed m c t}

/-- The perimeter is the sum of the lengths of the two boundary circles. -/
def boundaryLength (m : CylinderMetric) : ℝ :=
  (∫ θ in (0 : ℝ)..1, Real.sqrt (m.g 1 1 (0, θ))) +
  (∫ θ in (0 : ℝ)..1, Real.sqrt (m.g 1 1 (1, θ)))

/-- Vanishing-distortion approximations with increasingly dense image
characterize Gromov–Hausdorff convergence of compact metric spaces. -/
def convergesToSegment (m : ℕ → CylinderMetric) (L : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∃ f : CylinderPoint → Icc (0 : ℝ) L,
    (∀ p q, abs (intrinsicDist (m n) p q - abs ((f p : ℝ) - (f q : ℝ))) ≤ ε) ∧
    ∀ x : Icc (0 : ℝ) L, ∃ p, abs ((f p : ℝ) - (x : ℝ)) ≤ ε

/-- The limiting segment has positive length. -/
theorem main : ∀ m : ℕ → CylinderMetric,
    (∀ n (p : Point), p.1 ∈ Icc 0 1 → -1 ≤ gaussCurvature (m n) p) →
    (∀ n, convexBoundary (m n)) → ∀ L : ℝ, 0 < L → convergesToSegment m L →
    Tendsto (fun n => boundaryLength (m n)) atTop (nhds 0) := by
  sorry

end

end OMA.S_mo_479897
