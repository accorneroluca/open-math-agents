import Mathlib

/-! Centralizer and conjugacy tests for the deck transformations of the
mapping torus of negation on a torus of any rank. -/

namespace Glide

abbrev Vec (r : ℕ) := Fin r → ℤ
abbrev Elt (r : ℕ) := Vec r × ℤ

def product {r : ℕ} (a b : Elt r) : Elt r :=
  ((fun i => a.1 i + if a.2 % 2 = 0 then b.1 i else -b.1 i), a.2 + b.2)

theorem commutes_iff {r : ℕ} (a c : Vec r) (b d : ℤ) :
    product (a,b) (c,d) = product (c,d) (a,b) ↔
      if b % 2 = 0 then d % 2 = 0 ∨ a = 0
      else if d % 2 = 0 then c = 0 else c = a := by
  by_cases hb : b % 2 = 0 <;> by_cases hd : d % 2 = 0 <;>
    simp [product, hb, hd, funext_iff, add_comm]
  all_goals constructor <;> intro h i <;> have hi := h i <;> omega

/-- Intertwining before and after conjugation gives the translation formula
and shows that the glide exponent is unchanged. -/
theorem conjugator_iff {r : ℕ} (a a' u : Vec r) (b b' d : ℤ) :
    product (u,d) (a,b) = product (a',b') (u,d) ↔
      b' = b ∧ ∀ i, a' i =
        (if d % 2 = 0 then a i else -a i) +
        (if b % 2 = 0 then 0 else 2 * u i) := by
  constructor
  · intro h
    have hb := congrArg Prod.snd h
    change d+b = b'+d at hb
    have e : b' = b := by omega
    subst b'
    refine ⟨rfl, fun i => ?_⟩
    have hi := congrFun (congrArg Prod.fst h) i
    change u i + _ = a' i + _ at hi
    by_cases h₁ : d % 2 = 0 <;> by_cases h₂ : b % 2 = 0 <;>
      simp [h₁, h₂] at hi ⊢ <;> omega
  · rintro ⟨rfl, h⟩
    apply Prod.ext
    · funext i
      have hi := h i
      by_cases h₁ : d % 2 = 0 <;> by_cases h₂ : b' % 2 = 0 <;>
        simp [product, h₁, h₂] at hi ⊢ <;> omega
    · simp [product, add_comm]

end Glide
