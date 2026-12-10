import Mathlib

/-!
# Congruence obstructions to the binary walk in OEIS A163511

The modular lifting theorem and its affine-commutator argument also appear in
NOELOO6/lean-conjecture-proofs PR 33, Research/BinaryPowers/ModularCompleteness.lean.
Here it is applied to exponent thirteen and the residue of 237^13.

The walk appends a one bit or a block of p zero bits. For positive p, some
positive modulus separates the walk from all positive p-th powers if and only
if the single modulus 2^p - 1 does. In particular no positive modulus works
for p = 13, even though deciding actual reachability remains open.
-/

namespace A163511Modular

abbrev Reach (p x : ℕ) : Prop :=
  Relation.ReflTransGen (fun u v : ℕ => v = 2*u+1 ∨ v = 2^p*u) (2^(p-1)) x

private theorem appendOne {p x : ℕ} (h : Reach p x) : Reach p (2*x+1) :=
  h.tail (Or.inl rfl)

private theorem appendZeros {p x : ℕ} (h : Reach p x) : Reach p (2^p*x) :=
  h.tail (Or.inr rfl)

private def Hits (p m : ℕ) (z : ZMod m) : Prop := ∃ x : ℕ, Reach p x ∧ (x : ZMod m) = z

private theorem addPeriod {p m : ℕ} [NeZero m] (odd : Odd m) {z : ZMod m}
    (hz : Hits p m z) : Hits p m (z + ((2 : ZMod m)^p-1)) := by
  let F (t : ZMod m) := (2 : ZMod m)^(p+1)*t+1
  have forward {t : ZMod m} (ht : Hits p m t) : Hits p m (F t) := by
    obtain ⟨x, hx, rfl⟩ := ht
    refine ⟨_, appendOne (appendZeros hx), ?_⟩
    push_cast
    dsimp [F]
    ring
  let f (z : {t : ZMod m // Hits p m t}) : {t : ZMod m // Hits p m t} :=
    ⟨F z.val, forward z.property⟩
  have hu : IsUnit (2 : ZMod m) :=
    (ZMod.isUnit_iff_coprime 2 m).mpr odd.coprime_two_left
  have hinj : Function.Injective f := by
    intro a b eq
    apply Subtype.ext
    apply (hu.pow (p+1)).mul_left_cancel
    apply add_right_cancel (b := (1 : ZMod m))
    exact congrArg Subtype.val eq
  obtain ⟨u, h⟩ := Finite.surjective_of_injective hinj ⟨z, hz⟩
  have hval : F u.val = z := congrArg Subtype.val h
  obtain ⟨x, hx, he⟩ := u.property
  refine ⟨_, appendZeros (appendOne hx), ?_⟩
  rw [← hval]
  dsimp [F]
  push_cast
  rw [he]
  ring

/-- Every residue class differing from an attained class by an integer multiple
of 2^p-1 is attained modulo any odd modulus. -/
theorem oddModulusLift {p m x y : ℕ} (odd : Odd m) (hx : Reach p x)
    (eq : x ≡ y [MOD 2^p-1]) :
    ∃ z, Reach p z ∧ z ≡ y [MOD m] := by
  have : NeZero m := ⟨by obtain ⟨a, ha⟩ := odd; omega⟩
  obtain ⟨k, hk⟩ := eq.dvd
  have hcast : (y : ZMod m) - x = ((2 : ZMod m)^p-1)*(k : ZMod m) := by
    have h := congrArg (Int.castRingHom (ZMod m)) hk
    have hpos : 1 ≤ (2 : ℕ)^p := Nat.one_le_pow _ _ (by decide)
    simpa [Nat.cast_sub hpos] using h
  have hiter (j : ℕ) : Hits p m ((x : ZMod m) + j*((2 : ZMod m)^p-1)) := by
    induction j with
    | zero => exact ⟨x, hx, by simp⟩
    | succ j ih =>
      have h := addPeriod odd ih
      convert h using 1
      push_cast
      ring
  have h := hiter (k : ZMod m).val
  rw [ZMod.natCast_zmod_val] at h
  rw [show (x : ZMod m) + (k : ZMod m)*((2 : ZMod m)^p-1) = y by
    linear_combination -hcast] at h
  obtain ⟨z, hz, he⟩ := h
  exact ⟨z, hz, (ZMod.natCast_eq_natCast_iff z y m).mp he⟩

private theorem shift {p x : ℕ} (hx : Reach p x) (k : ℕ) :
    Reach p ((2^p)^k*x) := by
  induction k with
  | zero => simpa using hx
  | succ k ih => simpa only [pow_succ', mul_assoc] using appendZeros ih

def Collision (p m : ℕ) : Prop :=
  ∃ x b : ℕ, Reach p x ∧ 0 < b ∧ x ≡ b^p [MOD m]

/-- A single positive-power residue at the Mersenne modulus produces a
positive-power residue at every positive modulus, including all even ones. -/
theorem universalCollision {p : ℕ} (hp : 0 < p) :
    Collision p (2^p-1) ↔ ∀ m : ℕ, 0 < m → Collision p m := by
  constructor
  · rintro ⟨x,b,hx,hb,eq⟩ m hm
    obtain ⟨k,s,hs,rfl⟩ := Nat.exists_eq_two_pow_mul_odd hm.ne'
    obtain ⟨y,hy,he⟩ := oddModulusLift hs hx eq
    refine ⟨(2^p)^k*y, 2^k*b, shift hy k, by positivity, ?_⟩
    rw [mul_pow, show (2^k)^p = (2^p)^k by rw [← pow_mul, ← pow_mul, Nat.mul_comm k p]]
    apply (he.mul_left' ((2^p)^k)).of_dvd
    apply Nat.mul_dvd_mul_right
    rw [← pow_mul]
    exact pow_dvd_pow _ (by nlinarith : k ≤ p*k)
  · intro h
    exact h _ (by have := Nat.one_lt_pow hp.ne' (by decide : 1 < 2); omega)

/-- Thirteen survives every modulus: after nine appended ones, the walk is
congruent to 237^13 modulo 8191. -/
theorem thirteenEveryModulus (m : ℕ) (hm : 0 < m) : Collision 13 m := by
  apply (universalCollision (p := 13) (by decide)).mp _ m hm
  have h : Reach 13 (2^(13-1)) := .refl
  iterate 9 replace h := appendOne h
  exact ⟨_, 237, h, by decide, by decide⟩

end A163511Modular
