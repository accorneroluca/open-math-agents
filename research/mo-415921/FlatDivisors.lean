import Mathlib

/-! Exact dense integer coefficient certificates for two flat-polynomial divisors. -/
namespace FlatDivisors
open Polynomial

def addLists : List ℤ → List ℤ → List ℤ
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::addLists as bs

def convolve : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | a::as, b => addLists (b.map (a*·)) (0::convolve as b)

noncomputable def poly : List ℤ → Polynomial ℤ
  | [] => 0
  | a::as => C a + X * poly as

theorem poly_add (a b : List ℤ) : poly (addLists a b) = poly a + poly b := by
  induction a generalizing b with
  | nil => simp [addLists, poly]
  | cons a as ih =>
    cases b with
    | nil => simp [addLists, poly]
    | cons b bs => simp [addLists, poly, ih]; ring

theorem poly_scale (a : ℤ) (b : List ℤ) : poly (b.map (a*·)) = C a * poly b := by
  induction b with
  | nil => simp [poly]
  | cons b bs ih => simp [poly, ih]; ring

theorem poly_product (a b : List ℤ) : poly (convolve a b) = poly a * poly b := by
  induction a with
  | nil => simp [convolve, poly]
  | cons a as ih => simp [convolve, poly_add, poly_scale, poly, ih]; ring

theorem coefficient (a : List ℤ) (i : ℕ) : (poly a).coeff i = a[i]?.getD 0 := by
  induction a generalizing i with
  | nil => simp [poly]
  | cons a as ih =>
    cases i with
    | zero => simp [poly]
    | succ i =>
      change (C a + X * poly as).coeff (i+1) = as[i]?.getD 0
      rw [coeff_add, coeff_C_succ, coeff_X_mul, zero_add, ih]

set_option maxRecDepth 10000
set_option maxHeartbeats 1500000

private def p31 : List ℤ := [1, 0, -1, -1, -1, 0, 1, 1, 1, 1, -1, 0, 0, 0, 0, -1, -1, 0, 0, 0, 0, -1, 1, 1, 1, 1, 0, -1, -1, -1, 0, 1]

private def q31 : List ℤ := [1, 7, 26, 69, 147, 266, 422, 599, 771, 908, 984, 984, 908, 771, 599, 422, 266, 147, 69, 26, 7, 1]

private def t31 : List ℤ := [1, -7, 22, -42, 57, -62, 57, -42, 22, -7, 1]

theorem witness31 :
    (poly q31 ∣ poly p31) ∧ p31.length = 32 ∧ p31[31]?.getD 0 ≠ 0 ∧
    (∀ a ∈ p31, a.natAbs ≤ 1) ∧ (poly q31).coeff 10 = 984 := by
  refine ⟨⟨poly t31, ?_⟩, by decide, by decide, by decide, ?_⟩
  · rw [← poly_product]
    exact congrArg poly (by decide : p31 = convolve q31 t31)
  · rw [coefficient]
    decide

private def p112 : List ℤ := [-1, 1, 1, 0, -1, 0, 1, -1, -1, 0, 0, 1, -1, 0, 0, 1, 1, 0, 1, 0, -1, 0, 0, -1, -1, 0, 1, -1, -1, 0, 1, 1, 0, 0, 1, -1, 0, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, -1, -1, -1, 0, -1, 0, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, -1, 1, 0, 1, -1, 0, 0, -1, -1, 0, 1, 1, -1, 0, 1, 1, 0, 0, 1, 0, -1, 0, -1, -1, 0, 0, 1, -1, 0, 0, 1, 1, -1, 0, 1, 0, -1, -1, 1]

private def q112 : List ℤ := [1, 13, 89, 427, 1613, 5112, 14145, 35112, 79728, 168025, 332333, 622284, 1110785, 1900783, 3132506, 4990723, 7711440, 11587355, 16971347, 24277281, 33977477, 46596316, 62699636, 82879797, 107736552, 137854134, 173775239, 215972834, 264820930, 320565619, 383297772, 452928828, 529171071, 611523693, 699265776, 791457096, 886947361, 984394152, 1082289455, 1178994270, 1272780378, 1361877958, 1444527394, 1519033320, 1583818742, 1637476970, 1678819104, 1706914952, 1721125512, 1721125512, 1706914952, 1678819104, 1637476970, 1583818742, 1519033320, 1444527394, 1361877958, 1272780378, 1178994270, 1082289455, 984394152, 886947361, 791457096, 699265776, 611523693, 529171071, 452928828, 383297772, 320565619, 264820930, 215972834, 173775239, 137854134, 107736552, 82879797, 62699636, 46596316, 33977477, 24277281, 16971347, 11587355, 7711440, 4990723, 3132506, 1900783, 1110785, 622284, 332333, 168025, 79728, 35112, 14145, 5112, 1613, 427, 89, 13, 1]

private def t112 : List ℤ := [-1, 14, -92, 377, -1079, 2288, -3718, 4719, -4719, 3718, -2288, 1079, -377, 92, -14, 1]

theorem witness112 :
    (poly q112 ∣ poly p112) ∧ p112.length = 113 ∧ p112[112]?.getD 0 ≠ 0 ∧
    (∀ a ∈ p112, a.natAbs ≤ 1) ∧ (poly q112).coeff 48 = 1721125512 := by
  refine ⟨⟨poly t112, ?_⟩, by decide, by decide, by decide, ?_⟩
  · rw [← poly_product]
    exact congrArg poly (by decide : p112 = convolve q112 t112)
  · rw [coefficient]
    decide

end FlatDivisors

