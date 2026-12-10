import Mathlib

/-!
# Least size of a finite distributive lattice realizing the Monster

Source: https://mathoverflow.net/questions/369606.
Formalization: accorneroluca, with Codex (gpt-6).

A finite simple group of the displayed order is the Monster by the
finite-simple-group order classification. Its 2A class is selected by its
class size. The proposed answer counts the antichains of the following
two-level poset: a lower 2A involution x is below an upper 2A involution y
exactly when their product is outside 2A. Empty selections are included.
-/

namespace OMA.S_mo_369606

def monsterOrder : ℕ := 808017424794512875886459904961710757005754368000000000

def isTwoA {G : Type} [Group G] (x : G) : Prop :=
  x ≠ 1 ∧ x^2 = 1 ∧ Nat.card {y : G // IsConj x y} = 97239461142009186000

abbrev Axis (G : Type) [Group G] := {x : G // isTwoA x}

noncomputable def proposedOrder (G : Type) [Group G] : ℕ :=
  Nat.card {p : Finset (Axis G) × Finset (Axis G) //
    ∀ x ∈ p.1, ∀ y ∈ p.2, isTwoA (x.val * y.val)}

def relationAut {X : Type} (r : X → X → Prop) : Subgroup (Equiv.Perm X) where
  carrier := {e | ∀ x y, r x y ↔ r (e x) (e y)}
  one_mem' := fun _ _ => Iff.rfl
  mul_mem' := fun {e f} he hf x y => (hf x y).trans (he (f x) (f y))
  inv_mem' := fun {e} he x y => by simpa using (he (e.symm x) (e.symm y)).symm

def realizes (G : Type) [Group G] (n : ℕ) : Prop :=
  ∃ L : DistribLattice (Fin n), Nonempty (relationAut L.le ≃* G)

theorem main : ∀ (G : Type) [Group G] [Fintype G] [IsSimpleGroup G],
    Fintype.card G = monsterOrder →
    IsLeast {n : ℕ | realizes G n} (proposedOrder G) := by
  sorry

end OMA.S_mo_369606
