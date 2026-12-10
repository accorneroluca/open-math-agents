import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# Characteristic polynomials of symmetric integral two-by-two matrices

MathOverflow 86662. Tom Goodwillie's trace-zero observation and the
discussion in Left to Solve issue 199059 suggest the question in degree two.
The general trace is allowed here. The proof constructs a realizing matrix
from an integral representation of the discriminant.
-/

open Polynomial Matrix

namespace SymmetricIntegerQuadratic

theorem realizable_iff (t d : ℤ) :
    (∃ A : Matrix (Fin 2) (Fin 2) ℤ, A.IsSymm ∧
      A.charpoly = X ^ 2 - C t * X + C d) ↔
    ∃ u b : ℤ, t ^ 2 - 4 * d = u ^ 2 + 4 * b ^ 2 := by
  constructor
  · rintro ⟨A, hs, hp⟩
    rw [Matrix.charpoly_fin_two] at hp
    have ht := congrArg (Polynomial.eval (1 : ℤ)) hp
    have hd := congrArg (Polynomial.eval (0 : ℤ)) hp
    simp only [eval_add, eval_sub, eval_pow, eval_X, eval_mul, eval_C,
      one_pow, mul_one] at ht
    simp only [eval_add, eval_sub, eval_pow, eval_X, eval_mul, eval_C,
      zero_pow (by decide : 2 ≠ 0), mul_zero, sub_zero, zero_add] at hd
    have htrace : A.trace = t := by omega
    simp [Matrix.trace, Fin.sum_univ_two] at htrace
    rw [Matrix.det_fin_two] at hd
    refine ⟨A 0 0 - A 1 1, A 0 1, ?_⟩
    have hsym : A 1 0 = A 0 1 := hs.apply 0 1
    rw [hsym] at hd
    rw [← htrace, ← hd]
    ring
  · rintro ⟨u, b, h⟩
    have he : Even (t ^ 2 - 4 * d) ↔ Even (u ^ 2 + 4 * b ^ 2) := h ▸ Iff.rfl
    have hfour : Even (4 : ℤ) := ⟨2, rfl⟩
    have ht : Even (t - u) := Int.even_sub.mpr (by
      simpa [Int.even_sub, Int.even_add, Int.even_pow, Int.even_mul, hfour] using he)
    obtain ⟨k, hk⟩ := ht
    let A : Matrix (Fin 2) (Fin 2) ℤ := !![k + u, b; b, k]
    refine ⟨A, ?_, ?_⟩
    · ext i j
      fin_cases i <;> fin_cases j <;> rfl
    · have htr : A.trace = t := by
        simp [A, Matrix.trace, Fin.sum_univ_two]
        omega
      have hdet : A.det = d := by
        simp [A, Matrix.det_fin_two]
        have hk' : t = u + 2 * k := by omega
        rw [hk'] at h
        nlinarith
      rw [Matrix.charpoly_fin_two, htr, hdet]

/-- In particular X² − 3 has two real roots and no symmetric integral realization. -/
theorem three_obstruction :
    ¬ ∃ A : Matrix (Fin 2) (Fin 2) ℤ, A.IsSymm ∧ A.charpoly = X ^ 2 - C 3 := by
  intro h
  obtain ⟨u, b, e⟩ := (realizable_iff 0 (-3)).mp (by simpa [sub_eq_add_neg] using h)
  have f : ∀ x y : ZMod 16, x ^ 2 + 4 * y ^ 2 ≠ 12 := by decide
  apply f u b
  have eqn : u ^ 2 + 4 * b ^ 2 = 12 := by linarith
  simpa using congrArg (Int.castRingHom (ZMod 16)) eqn

end SymmetricIntegerQuadratic
