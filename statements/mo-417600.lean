import Mathlib

/-!
# Which pentagon gives least packing density?

Source: https://mathoverflow.net/questions/417600
Credit: @accorneroluca, with Codex (gpt-6).

The primary question allows simple nonconvex pentagons and arbitrary congruent
copies. Its proposed answer is an unattained infimum of zero. The definition
`WorstConvexHexagon` separately states the identifying property requested in the
source's further question, for which the source proposes no particular shape.
Upper densities use expanding Euclidean disks. A side is a maximal nondegenerate
straight segment of the polygon boundary, so adding a vertex along a straight
side does not change the side count.
-/

namespace OMA.S_mo_417600

open Set MeasureTheory
open scoped ENNReal

abbrev Plane := EuclideanSpace ℝ (Fin 2)

def IsSide (P E : Set Plane) : Prop :=
  (∃ x y : Plane, x ≠ y ∧ E = segment ℝ x y) ∧ E ⊆ frontier P ∧
    ∀ x y : Plane, E ⊆ segment ℝ x y → segment ℝ x y ⊆ frontier P → segment ℝ x y ⊆ E

def SimplePolygon (n : ℕ) (P : Set Plane) : Prop :=
  IsCompact P ∧ (interior P).Nonempty ∧ closure (interior P) = P ∧
    Nonempty (P ≃ₜ Metric.closedBall (0 : Plane) 1) ∧
    ∃ edges : Fin n → Set Plane, Function.Injective edges ∧
      (∀ i, IsSide P (edges i)) ∧ frontier P = ⋃ i, edges i

def IsPacking (P : Set Plane) (tiles : Set (Set Plane)) : Prop :=
  (∀ T ∈ tiles, ∃ e : Plane ≃ᵢ Plane, e '' P = T) ∧
    ∀ T ∈ tiles, ∀ U ∈ tiles, T ≠ U → Disjoint (interior T) (interior U)

noncomputable def upperDensity (tiles : Set (Set Plane)) : ℝ≥0∞ :=
  Filter.limsup (fun r : ℝ =>
    volume ((⋃₀ tiles) ∩ Metric.ball (0 : Plane) r) /
      volume (Metric.ball (0 : Plane) r)) Filter.atTop

noncomputable def packingDensity (P : Set Plane) : ℝ≥0∞ :=
  sSup {d | ∃ tiles : Set (Set Plane), IsPacking P tiles ∧ upperDensity tiles = d}

/-- Candidate-answer predicate for the further question about convex hexagons. -/
def WorstConvexHexagon (H : Set Plane) : Prop :=
  SimplePolygon 6 H ∧ Convex ℝ H ∧
    ∀ Q : Set Plane, SimplePolygon 6 Q → Convex ℝ Q → packingDensity H ≤ packingDensity Q

theorem main :
    (∀ P : Set Plane, SimplePolygon 5 P → 0 < packingDensity P) ∧
    (∀ ε : ℝ≥0∞, 0 < ε → ∃ P : Set Plane, SimplePolygon 5 P ∧ packingDensity P < ε) := by
  sorry

end OMA.S_mo_417600
