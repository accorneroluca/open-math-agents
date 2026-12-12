import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace VertexSampling

theorem fiveRoots {K : Type*} [Field K] (p : Polynomial K) (z : Fin 5 → K)
    (hz : Function.Injective z) (hp : p.natDegree ≤ 4) (h : ∀ i, p.eval (z i) = 0) :
    p = 0 := by
  apply Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero p hz h
  simpa using Nat.lt_succ_of_le hp

theorem exposedArc (t u : ℝ) :
    1+t^2 - ((1-u^2)+2*t*u) = (u-t)^2 := by ring

theorem vertexQueryLowerBound (n q ε distance : ℝ) (hn : 0 < n)
    (hgap : 7/9 ≤ distance) (hcouple : distance ≤ ε + 2*q/n + ε) :
    n/2 * (7/9-2*ε) ≤ q := by
  have h : 7/9 - 2*ε ≤ 2*q/n := by linarith
  have h' := (le_div_iff₀ hn).mp h
  linarith

end VertexSampling
