import Mathlib

/-!
# Exact coordinate checks for the fundamental alcove of E₈

The standard roots have squared length two. Coordinates are doubled so that
the root/weight pairings can be checked over the integers. In Bourbaki order
the alcove vertices are zero and the fundamental weights divided by the
highest-root coefficients.
-/

namespace E8Alcove

abbrev Row := Fin 8 → ℤ

def twiceRoot : Fin 8 → Row :=
  ![![1, -1, -1, -1, -1, -1, -1, 1],
    ![2, 2, 0, 0, 0, 0, 0, 0],
    ![-2, 2, 0, 0, 0, 0, 0, 0],
    ![0, -2, 2, 0, 0, 0, 0, 0],
    ![0, 0, -2, 2, 0, 0, 0, 0],
    ![0, 0, 0, -2, 2, 0, 0, 0],
    ![0, 0, 0, 0, -2, 2, 0, 0],
    ![0, 0, 0, 0, 0, -2, 2, 0]]

def twiceWeight : Fin 8 → Row :=
  ![![0, 0, 0, 0, 0, 0, 0, 4],
    ![1, 1, 1, 1, 1, 1, 1, 5],
    ![-1, 1, 1, 1, 1, 1, 1, 7],
    ![0, 0, 2, 2, 2, 2, 2, 10],
    ![0, 0, 0, 2, 2, 2, 2, 8],
    ![0, 0, 0, 0, 2, 2, 2, 6],
    ![0, 0, 0, 0, 0, 2, 2, 4],
    ![0, 0, 0, 0, 0, 0, 2, 2]]

def marks : Row := ![2, 3, 4, 6, 5, 4, 3, 2]

def dot (v w : Row) : ℤ := (List.ofFn fun i => v i * w i).sum

def cartan (i j : Fin 8) : ℤ := dot (twiceRoot i) (twiceRoot j) / 4

def inverseCartan (i j : Fin 8) : ℤ := dot (twiceWeight i) (twiceWeight j) / 4

theorem root_weight_pairing : ∀ i j : Fin 8,
    dot (twiceRoot i) (twiceWeight j) = if i = j then 4 else 0 := by decide

theorem inverse_cartan_entries : ∀ i j : Fin 8,
    (List.ofFn fun k => cartan i k * inverseCartan k j).sum =
      if i = j then 1 else 0 := by decide

/-- In these coordinates the highest root is the sum of the last two unit vectors. -/
theorem highest_root_coordinates : ∀ j : Fin 8,
    (List.ofFn fun i => marks i * twiceRoot i j).sum = if 6 ≤ j then 2 else 0 := by
  decide

theorem scaled_vertex_norms : ∀ i : Fin 8,
    dot (twiceWeight i) (twiceWeight i) = 4 * (![4, 8, 14, 30, 20, 12, 6, 2] : Row) i := by
  decide

/-- The first nonzero vertex is the eighth coordinate vector. Permuting
coordinates gives the usual representative at the first coordinate vector. -/
theorem unit_vertex_coordinates : ∀ j : Fin 8,
    twiceWeight 0 j = if j = 7 then 2 * marks 0 else 0 := by decide

theorem unique_maximum_vertex : ∀ i : Fin 8,
    0 < marks i ∧
    dot (twiceWeight i) (twiceWeight i) ≤ (2 * marks i) ^ 2 ∧
    (dot (twiceWeight i) (twiceWeight i) = (2 * marks i) ^ 2 ↔ i = 0) := by
  decide

/-- Every closed-alcove vertex is stored as a numerator over a positive denominator. -/
def vertexNumerator : Fin 9 → Row := Fin.cases (fun _ => 0) twiceWeight

def denominator : Fin 9 → ℤ := Fin.cases 1 (fun i => 2 * marks i)

/-- Twice the coordinates of the seven sites e₈ + eⱼ and of zero. -/
def cheapSite (i : Fin 8) : Row := fun j =>
  if i < 7 ∧ (j = i ∨ j = 7) then 2 else 0

/-- The unit deficit multiplied by the square of the coordinate denominator. -/
def deficit (i : Fin 9) : ℤ :=
  denominator i ^ 2 - dot (vertexNumerator i) (vertexNumerator i)

/-- For a site with doubled coordinates b and a vertex v, this is
4d² (‖b/2‖² − 2⟨b/2, v⟩), where d is the denominator of v. -/
def extraCostAt (w : Row) (d : ℤ) (b : Row) : ℤ :=
  dot b b * d ^ 2 - 4 * d * dot b w

def scaledExtraCost (i : Fin 9) (b : Row) : ℤ :=
  extraCostAt (vertexNumerator i) (denominator i) b

theorem cheap_site_cost : ∀ i : Fin 9, ∀ j : Fin 8,
    scaledExtraCost i (cheapSite j) ≤ 16 * deficit i := by decide

theorem enlarged_site_cost : ∀ i : Fin 9,
    (∀ j : Fin 8, scaledExtraCost i (cheapSite j) ≤ 4 * (denominator i ^ 2 + deficit i)) ∧
    scaledExtraCost i (fun _ => 1) ≤ 4 * (denominator i ^ 2 + deficit i) := by decide

/-- Maximum extra cost on the support of rank six, multiplied by 4d².
The six generators use sites e₈ + e₂ through e₈ + e₇, and zero is included. -/
def rankSixCost (i : Fin 9) : ℤ :=
  (List.ofFn fun j : Fin 6 => scaledExtraCost i (cheapSite j.succ.castSucc)).foldl max 0

def rankSevenCost (i : Fin 9) : ℤ :=
  max (rankSixCost i) (scaledExtraCost i (cheapSite 0))

def rankEightCost (i : Fin 9) : ℤ :=
  max (rankSevenCost i) (scaledExtraCost i (fun _ => 1))

theorem six_site_cost : ∀ i : Fin 9, rankSixCost i ≤ 8 * deficit i := by decide

/-- A random assignment of six rank-six, one rank-seven and one rank-eight
support charges each block one nth of the expression on the left. -/
theorem joint_site_cost : ∀ i : Fin 9,
    6 * rankSixCost i + rankSevenCost i + rankEightCost i ≤
      4 * (denominator i ^ 2 + 15 * deficit i) := by decide

/-- Only the origin and the deep vertex attain equality in the joint envelope. -/
theorem joint_site_cost_equality : ∀ i : Fin 9,
    (6 * rankSixCost i + rankSevenCost i + rankEightCost i =
      4 * (denominator i ^ 2 + 15 * deficit i)) ↔ i = 0 ∨ i = 1 := by decide

/-- In the alcove, the nonnegative costs of the seven sites e₈ + eⱼ decrease with j.
Hence consecutive terminal segments of these generators give supports of ranks
one through seven, with a different one of the seven sites as the most expensive. -/
theorem ordered_site_costs : ∀ i : Fin 9, ∀ j k : Fin 7, j ≤ k →
    0 ≤ scaledExtraCost i (cheapSite k.castSucc) ∧
    scaledExtraCost i (cheapSite k.castSucc) ≤ scaledExtraCost i (cheapSite j.castSucc) := by
  decide

def nestedCharge (w : Row) (d : ℤ) : ℤ :=
  (List.ofFn fun j : Fin 7 => extraCostAt w d (cheapSite j.castSucc)).sum +
    max (extraCostAt w d (cheapSite 0)) (extraCostAt w d (fun _ => 1))

/-- Clip the alcove at eighth coordinate 1/2. Its upper part has the eight
original nonzero vertices together with the intersections of the eight rays
from zero to those vertices with the clipping plane. -/
def cutDenominator (i : Fin 8) : ℤ := 2 * twiceWeight i 7

def chargeBound (w : Row) (d : ℤ) : ℤ := 4 * (d ^ 2 + 12 * (d ^ 2 - dot w w))

theorem upper_vertices : ∀ i : Fin 8,
    let w := twiceWeight i
    let d := 2 * marks i
    0 < d ∧ d ≤ cutDenominator i ∧ nestedCharge w d ≤ chargeBound w d ∧
      (nestedCharge w d = chargeBound w d ↔ i = 0 ∨ i = 7) := by decide

theorem cut_vertices : ∀ i : Fin 8,
    let w := twiceWeight i
    let d := cutDenominator i
    nestedCharge w d ≤ chargeBound w d ∧
      (nestedCharge w d = chargeBound w d ↔ i = 7) ∧
    2 * dot w w ≤ d ^ 2 ∧ (2 * dot w w = d ^ 2 ↔ i = 7) := by decide

/-- Integral coordinates of the sum of the generators e₈ + eⱼ whose bits are set. -/
def subsetSum (mask : Fin 128) : Row := fun j =>
  if j = 7 then
    (List.ofFn fun k : Fin 7 => if mask.val.testBit k.val then (1 : ℤ) else 0).sum
  else if mask.val.testBit j.val then 1 else 0

/-- Every nonempty generator sum violates a necessary coordinate condition for 2E₈. -/
theorem independent_residues : ∀ mask : Fin 128, mask ≠ 0 →
    (∃ j : Fin 8, subsetSum mask j % 2 ≠ subsetSum mask 0 % 2) ∨
    (List.ofFn (subsetSum mask)).sum % 4 ≠ 0 := by decide

end E8Alcove
