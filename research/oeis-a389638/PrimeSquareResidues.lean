import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic

/-!
# Congruence certificates for the density of OEIS A389638

Good k means that 2k is a sum of four prime squares. Off nine residue classes
modulo 60, a representation has at least two prime summands from {2,3,5}.
On the nine classes we can fix one prime and obtain an admissible integer
for the almost-all theorem for three prime squares.
-/

namespace PrimeSquareResidues

def Good (k : ℕ) : Prop :=
  ∃ p q r s : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ s.Prime ∧
    2*k = p^2 + q^2 + r^2 + s^2

def DenseClass (k : ℕ) : Prop :=
  k % 12 = 2 ∨ (k % 12 = 6 ∧ k % 5 ≠ 2)

instance (k : ℕ) : Decidable (DenseClass k) := by unfold DenseClass; infer_instance

def TernaryAdmissible (n : ℕ) : Prop := n % 24 = 3 ∧ n % 5 ≠ 0

private def residue : Fin 5 → ℕ
  | 0 => 4
  | 1 => 9
  | 2 => 25
  | 3 => 1
  | _ => 49

private theorem units_table : ∀ u : Fin 120,
    u.val % 2 ≠ 0 → u.val % 3 ≠ 0 → u.val % 5 ≠ 0 →
    u.val^2 % 120 = 1 ∨ u.val^2 % 120 = 49 := by decide

private theorem classify {p : ℕ} (hp : p.Prime) :
    ∃ i : Fin 5, p^2 ≡ residue i [MOD 120] ∧ (i.val < 3 ↔ p ≤ 5) := by
  by_cases h2 : p = 2
  · subst p; exact ⟨0, by decide, by decide⟩
  by_cases h3 : p = 3
  · subst p; exact ⟨1, by decide, by decide⟩
  by_cases h5 : p = 5
  · subst p; exact ⟨2, by decide, by decide⟩
  have m2 : p % 2 ≠ 0 := fun h =>
    h2 ((hp.dvd_iff_eq (by decide : 2 ≠ 1)).mp (Nat.dvd_of_mod_eq_zero h))
  have m3 : p % 3 ≠ 0 := fun h =>
    h3 ((hp.dvd_iff_eq (by decide : 3 ≠ 1)).mp (Nat.dvd_of_mod_eq_zero h))
  have m5 : p % 5 ≠ 0 := fun h =>
    h5 ((hp.dvd_iff_eq (by decide : 5 ≠ 1)).mp (Nat.dvd_of_mod_eq_zero h))
  have hlarge : 5 < p := by have := hp.two_le; omega
  obtain h | h := units_table ⟨p % 120, Nat.mod_lt _ (by decide)⟩
    (by change p % 120 % 2 ≠ 0; omega)
    (by change p % 120 % 3 ≠ 0; omega)
    (by change p % 120 % 5 ≠ 0; omega)
  · refine ⟨3, ?_, by change 3 < 3 ↔ p ≤ 5; omega⟩
    change p^2 % 120 = 1
    exact (Nat.pow_mod p 2 120).trans h
  · refine ⟨4, ?_, by change 4 < 3 ↔ p ≤ 5; omega⟩
    change p^2 % 120 = 49
    exact (Nat.pow_mod p 2 120).trans h

private def twoSmall (i j l m : Fin 5) : Prop :=
  (i.val < 3 ∧ j.val < 3) ∨ (i.val < 3 ∧ l.val < 3) ∨ (i.val < 3 ∧ m.val < 3) ∨
  (j.val < 3 ∧ l.val < 3) ∨ (j.val < 3 ∧ m.val < 3) ∨ (l.val < 3 ∧ m.val < 3)

private instance (i j l m : Fin 5) : Decidable (twoSmall i j l m) := by
  unfold twoSmall; infer_instance

private theorem sum_table : ∀ i j l m : Fin 5,
    let a := residue i + residue j + residue l + residue m
    a % 2 = 0 → DenseClass (a % 120 / 2) ∨ twoSmall i j l m := by decide

/-- Every represented integer outside the dense classes is a translate of
a sum of just two unfixed prime squares. -/
theorem dense_or_two_small {k : ℕ} (hk : Good k) : DenseClass k ∨
    ∃ a b p q : ℕ, a.Prime ∧ b.Prime ∧ a ≤ 5 ∧ b ≤ 5 ∧ p.Prime ∧ q.Prime ∧
      2*k = a^2 + b^2 + p^2 + q^2 := by
  obtain ⟨p,q,r,s,hp,hq,hr,hs,eqn⟩ := hk
  obtain ⟨i,hi,si⟩ := classify hp
  obtain ⟨j,hj,sj⟩ := classify hq
  obtain ⟨l,hl,sl⟩ := classify hr
  obtain ⟨m,hm,sm⟩ := classify hs
  have key := ((hi.add hj).add hl).add hm
  change (p^2+q^2+r^2+s^2)%120 = _ at key
  rw [← eqn] at key
  rcases sum_table i j l m (by omega) with dense | small
  · left
    unfold DenseClass at dense ⊢
    omega
  · right
    rcases small with h | h | h | h | h | h
    · exact ⟨p,q,r,s,hp,hq,si.mp h.1,sj.mp h.2,hr,hs,eqn⟩
    · exact ⟨p,r,q,s,hp,hr,si.mp h.1,sl.mp h.2,hq,hs,by omega⟩
    · exact ⟨p,s,q,r,hp,hs,si.mp h.1,sm.mp h.2,hq,hr,by omega⟩
    · exact ⟨q,r,p,s,hq,hr,sj.mp h.1,sl.mp h.2,hp,hs,by omega⟩
    · exact ⟨q,s,p,r,hq,hs,sj.mp h.1,sm.mp h.2,hp,hr,by omega⟩
    · exact ⟨r,s,p,q,hr,hs,sl.mp h.1,sm.mp h.2,hp,hq,by omega⟩

/-- On each dense class, use a fixed square 9, 25, or 49 and the ternary theorem. -/
theorem fixed_square {k : ℕ} (hk : 25 ≤ k) (h : DenseClass k) :
    ∃ p : ℕ, (p = 3 ∨ p = 5 ∨ p = 7) ∧ TernaryAdmissible (2*k - p^2) := by
  rcases h with h | ⟨h,h5⟩
  · by_cases h5 : k % 5 = 0
    · refine ⟨7, by decide, ?_⟩
      unfold TernaryAdmissible; norm_num; omega
    · refine ⟨5, by decide, ?_⟩
      unfold TernaryAdmissible; norm_num; omega
  · refine ⟨3, by decide, ?_⟩
    unfold TernaryAdmissible; norm_num; omega

theorem dense_residues :
    (Finset.range 60).filter DenseClass = {2,6,14,18,26,30,38,50,54} := by decide

/-- The three disjoint families with exactly two small primes outside the
dense classes. Here u and v are the sums of the small and large squares. -/
def SparsePairFamily (u v k : ℕ) : Prop :=
  (u = 8 ∧ k % 12 = 5) ∨ (u = 18 ∧ k % 12 = 10) ∨
  (u = 34 ∧ v % 5 = 0 ∧ k % 12 = 6 ∧ k % 5 = 2)

private instance (u v k : ℕ) : Decidable (SparsePairFamily u v k) := by
  unfold SparsePairFamily; infer_instance

private theorem pair_table : ∀ i j l m : Fin 5,
    let u := residue i + residue j
    let v := residue l + residue m
    let k := (u+v) % 120 / 2
    i.val < 3 → j.val < 3 → 3 ≤ l.val → 3 ≤ m.val → (u+v) % 2 = 0 →
    (¬ DenseClass k ↔ SparsePairFamily u v k) := by decide

private theorem small_square {p : ℕ} (h : p ≤ 5) {i : Fin 5}
    (hi : p^2 ≡ residue i [MOD 120]) : p^2 = residue i := by
  have hbound : p^2 < 120 := by nlinarith [Nat.mul_self_le_mul_self h]
  have rbound : ∀ a : Fin 5, residue a < 120 := by decide
  change p^2 % 120 = residue i % 120 at hi
  rwa [Nat.mod_eq_of_lt hbound, Nat.mod_eq_of_lt (rbound i)] at hi

theorem sparse_pair_iff {k a b p q : ℕ} (ha : a.Prime) (hb : b.Prime)
    (hp : p.Prime) (hq : q.Prime) (a5 : a ≤ 5) (b5 : b ≤ 5)
    (p5 : 5 < p) (q5 : 5 < q) (eqn : 2*k = a^2+b^2+p^2+q^2) :
    ¬ DenseClass k ↔ SparsePairFamily (a^2+b^2) (p^2+q^2) k := by
  obtain ⟨i,hi,si⟩ := classify ha
  obtain ⟨j,hj,sj⟩ := classify hb
  obtain ⟨l,hl,sl⟩ := classify hp
  obtain ⟨m,hm,sm⟩ := classify hq
  have su := small_square a5 hi
  have sv := small_square b5 hj
  have big := hl.add hm
  change (p^2+q^2)%120 = (residue l + residue m)%120 at big
  have sum := (hi.add hj).add (hl.add hm)
  change (a^2+b^2+(p^2+q^2))%120 = _ at sum
  have eqn' : a^2+b^2+(p^2+q^2) = 2*k := by omega
  rw [eqn'] at sum
  have ltL : 3 ≤ l.val := by by_contra! h; exact (by omega : ¬ p ≤ 5) (sl.mp h)
  have ltM : 3 ≤ m.val := by by_contra! h; exact (by omega : ¬ q ≤ 5) (sm.mp h)
  have table := pair_table i j l m (si.mpr a5) (sj.mpr b5) ltL ltM (by omega)
  let w := (residue i + residue j + (residue l + residue m)) % 120 / 2
  have r12 : w % 12 = k % 12 := by dsimp [w]; omega
  have r5 : w % 5 = k % 5 := by dsimp [w]; omega
  have big5 : (residue l + residue m) % 5 = (p^2+q^2) % 5 := by omega
  unfold DenseClass SparsePairFamily at table ⊢
  rwa [r12, r5, big5, ← su, ← sv] at table

end PrimeSquareResidues
