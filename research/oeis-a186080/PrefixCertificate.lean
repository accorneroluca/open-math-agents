import Mathlib.Data.Nat.Digits.Defs

/-!
# Exhaustion of the three extra-length prefix trees for decimal fourth powers

The accompanying argument derives the overlap test. This certificate checks
its complete finite search with the Lean kernel.
-/

namespace PalindromicFourth

private def safeRoot (e place w r : Nat) : Bool :=
  if w != r then true else
    let p := w ^ 4
    let lower := 10 ^ e * place ^ 4
    p < lower || 10 * lower ≤ p || (Nat.digits 10 p != (Nat.digits 10 p).reverse)

private def check (e : Nat) : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, _, _, _ => false
  | fuel + 1, place, pref, reversed, leading =>
    (List.range 10).all fun digit =>
      let w := 10 * pref + digit
      let r := reversed + digit * place
      let v := 10 * leading + r ^ 4 / place % 10
      let scale := place ^ 3 * 10 ^ e
      if w < place || v < place || (v + 1) * scale ≤ w ^ 4 || (w + 1) ^ 4 ≤ v * scale
      then true
      else safeRoot e place w r && check e fuel (10 * place) w r v

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem extra_length_one : check 1 7 1 0 0 0 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem extra_length_three : check 3 2 1 0 0 0 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem extra_length_two : check 2 94 1 0 0 0 = true := by decide +kernel

#print axioms extra_length_one
#print axioms extra_length_two
#print axioms extra_length_three

end PalindromicFourth
