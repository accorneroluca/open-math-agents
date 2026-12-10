import Mathlib.Data.Int.Basic

/-!
# A finite obstruction to the probability-normalized hypergraph expansion bound

The vertices are the residues modulo 51. The edge starting at i consists of i,
i + 1 and i + 2. The test function takes the value 16 at 0, 1 and 2, and −1
elsewhere. All sums below use integer arithmetic.
-/

namespace CyclicHypergraph

private def vertices : List Nat := List.range 51

private def edge (i : Nat) : List Nat := [i % 51, (i + 1) % 51, (i + 2) % 51]

private def weight (i : Nat) : Int := if i % 51 < 3 then 16 else -1

private def edgeSum : Int :=
  (vertices.map fun i => ((edge i).map weight).prod).sum

set_option maxRecDepth 12000
set_option maxHeartbeats 800000

theorem uniform : vertices.all (fun i => (edge i).eraseDups.length == 3) = true := by
  decide

theorem regular : vertices.all (fun v =>
    vertices.countP (fun i => (edge i).contains v) == 3) = true := by
  decide

theorem mean_zero : (vertices.map weight).sum = 0 := by decide

theorem squared_norm : (vertices.map fun i => weight i * weight i).sum = 51 * 4^2 := by
  decide

theorem edge_sum : edgeSum = 3570 := by decide

/-- For degree and edge size both 3, the proposed bound at ε = 0 is 51 · 4³. -/
theorem violates_bound : edgeSum > 51 * 4^3 := by decide

end CyclicHypergraph
