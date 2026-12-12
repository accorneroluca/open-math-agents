import Mathlib.Data.List.Palindrome
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Tactic

/-!
# Uniqueness of a palindromic coefficient list of unchanged length

Only the second list is assumed to have genuine base-b digits.
-/

namespace PalindromicFourth

theorem palindromic_coefficients_eq {b : ℕ} (hb : 1 < b) {A B : List ℕ}
    (palA : A.Palindrome) (palB : B.Palindrome) (len : A.length = B.length)
    (digits : ∀ a ∈ B, a < b) (value : Nat.ofDigits b A = Nat.ofDigits b B) : A = B := by
  induction palA generalizing B with
  | nil => exact (List.length_eq_zero_iff.mp len.symm).symm
  | singleton a =>
    cases palB with
    | nil => simp at len
    | singleton d => simpa [Nat.ofDigits_singleton] using value
    | cons_concat d hm => simp at len
  | @cons_concat a A _ ih =>
    cases palB with
    | nil => simp at len
    | singleton d => simp at len
    | @cons_concat d B hm =>
      have len_mid : A.length = B.length := by simpa using len
      have hd : d < b := digits d (by simp)
      have inner_digits : ∀ x ∈ B, x < b := fun x hx => digits x (by simp [hx])
      have low : Nat.ofDigits b (d :: B) < b ^ (B.length + 1) :=
        Nat.ofDigits_lt_base_pow_length hb (by
          intro x hx
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hd
          · exact inner_digits x hx)
      have expand (c : ℕ) (L : List ℕ) :
          Nat.ofDigits b (c :: (L ++ [c])) =
            Nat.ofDigits b (c :: L) + b ^ (L.length + 1) * c := by
        change Nat.ofDigits b ((c :: L) ++ [c]) = _
        rw [Nat.ofDigits_append, Nat.ofDigits_singleton, List.length_cons]
      have high := value
      rw [expand, expand, len_mid] at high
      have le : a ≤ d := by
        by_contra! h
        have hmul := Nat.mul_le_mul_left (b ^ (B.length + 1)) h
        rw [Nat.mul_succ] at hmul
        omega
      have ha : a < b := lt_of_le_of_lt le hd
      have same := congrArg (· % b) value
      simp [Nat.ofDigits_cons, Nat.add_mod, Nat.mod_eq_of_lt ha,
        Nat.mod_eq_of_lt hd] at same
      subst d
      have mid : Nat.ofDigits b A = Nat.ofDigits b B := by
        have hmid := Nat.add_right_cancel high
        simp only [Nat.ofDigits_cons, Nat.add_left_cancel_iff] at hmid
        exact Nat.eq_of_mul_eq_mul_left (by omega : 0 < b) hmid
      rw [ih hm len_mid inner_digits mid]

#print axioms palindromic_coefficients_eq

end PalindromicFourth
