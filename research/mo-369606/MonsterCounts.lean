import Mathlib

/-!
# Counting antichains in a two-level poset

The missing comparabilities are specified by a symmetric neighborhood
function. Lower and upper selections form an antichain precisely when their
cross product lies in that relation.
-/

open Finset

namespace MonsterCounts

variable {V : Type*} [Fintype V] [DecidableEq V]

def Compatible (N : V → Finset V) (S T : Finset V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ T, y ∈ N x

def common (N : V → Finset V) (S : Finset V) : Finset V :=
  univ.filter fun y => ∀ x ∈ S, y ∈ N x

theorem compatible_iff (N : V → Finset V) (S T : Finset V) :
    Compatible N S T ↔ T ∈ (common N S).powerset := by
  simp [Compatible, common, Finset.subset_iff]
  aesop

private def selectionsEquiv (N : V → Finset V) :
    {p : Finset V × Finset V // Compatible N p.1 p.2} ≃
      Σ S : Finset V, {T : Finset V // T ∈ (common N S).powerset} where
  toFun p := ⟨p.val.1,p.val.2,(compatible_iff ..).mp p.property⟩
  invFun p := ⟨(p.1,p.2.val),(compatible_iff ..).mpr p.2.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem antichain_count (N : V → Finset V) :
    Nat.card {p : Finset V × Finset V // Compatible N p.1 p.2} =
      ∑ S : Finset V, 2 ^ (common N S).card := by
  classical
  rw [Nat.card_congr (selectionsEquiv N), Nat.card_eq_fintype_card, Fintype.card_sigma]
  simp only [Fintype.card_coe, Finset.card_powerset]

noncomputable def mixed (N : V → Finset V) : Finset (Finset V × Finset V) := by
  classical
  exact univ.filter fun p => Compatible N p.1 p.2 ∧ p.1.Nonempty ∧ p.2.Nonempty

theorem mixed_bound (N : V → Finset V) (symm : ∀ x y, y ∈ N x ↔ x ∈ N y)
    {d : ℕ} (degree : ∀ x, (N x).card = d) :
    (mixed N).card ≤ Fintype.card V * d * (2^d * 2^d) := by
  classical
  let C (x y : V) := (N y).powerset ×ˢ (N x).powerset
  have sub : mixed N ⊆ univ.biUnion (fun x => (N x).biUnion (C x)) := by
    rintro ⟨S,T⟩ h
    rcases (mem_filter.mp h).2 with ⟨comp,⟨x,hx⟩,⟨y,hy⟩⟩
    apply mem_biUnion.mpr
    refine ⟨x,mem_univ _,mem_biUnion.mpr ⟨y,comp x hx y hy,?_⟩⟩
    apply mem_product.mpr
    exact ⟨mem_powerset.mpr (fun z hz => (symm z y).mp (comp z hz y hy)),
      mem_powerset.mpr (fun z hz => comp x hx z hz)⟩
  calc
    (mixed N).card ≤ _ := card_le_card sub
    _ ≤ ∑ x : V, ((N x).biUnion (C x)).card := card_biUnion_le
    _ ≤ ∑ x : V, ∑ y ∈ N x, (C x y).card :=
      sum_le_sum fun _ _ => card_biUnion_le
    _ = _ := by simp [C,degree, Nat.mul_assoc]

/-- Every orbit of order automorphisms of a finite poset is an antichain. -/
theorem incomparable_images {P : Type*} [PartialOrder P] [Fintype P]
    (g : P ≃o P) (x : P) (hne : g x ≠ x) : ¬ x ≤ g x ∧ ¬ g x ≤ x := by
  classical
  let D (z : P) := univ.filter (fun t => t ≤ z)
  have move : (D x).image g = D (g x) := by
    ext t
    constructor
    · intro h
      obtain ⟨y,hy,rfl⟩ := mem_image.mp h
      exact mem_filter.mpr ⟨mem_univ _,g.monotone (mem_filter.mp hy).2⟩
    · intro h
      refine mem_image.mpr ⟨g.symm t,mem_filter.mpr ⟨mem_univ _,?_⟩,g.apply_symm_apply t⟩
      simpa using g.symm.monotone (mem_filter.mp h).2
  have same : (D x).card = (D (g x)).card := by
    rw [← move, card_image_of_injective _ g.injective]
  have strict {u v : P} (hu : u < v) : (D u).card < (D v).card := by
    apply card_lt_card
    refine Finset.ssubset_iff_subset_ne.mpr ⟨?_,?_⟩
    · exact fun t ht => mem_filter.mpr ⟨mem_univ _,(mem_filter.mp ht).2.trans hu.le⟩
    · intro eq
      have hv : v ∈ D v := mem_filter.mpr ⟨mem_univ _,le_rfl⟩
      rw [← eq] at hv
      exact hu.not_ge (mem_filter.mp hv).2
  exact ⟨fun h => (Nat.ne_of_lt (strict (lt_of_le_of_ne h hne.symm))) same,
    fun h => (Nat.ne_of_lt (strict (lt_of_le_of_ne h hne))) same.symm⟩

def degree : ℕ := 27143910000
def nextDegree : ℕ := 11707448673375
def orbitSize : ℕ := 97239461142009186000

def eigenvalues : List ℤ := [27143910000, 2887650000, 468855000, 236547000,
  41967000, 13224600, 2693304, 70200, -81000]

theorem spectral_check : (eigenvalues.map (fun x => x^2)).Nodup ∧ 0 ∉ eigenvalues := by decide

theorem exponent_gaps :
    orbitSize < 2^67 ∧ degree < 2^35 ∧
    2*degree+104 < nextDegree ∧ nextDegree < orbitSize := by decide

theorem mixed_error_gap {n d D : ℕ} (hn : n < 2^67) (hd : d < 2^35)
    (hgap : 2*d+104 < D) : n * d * (2^d * 2^d) < 2^D - 1 := by
  have hnd : n * d < 2^67 * 2^35 :=
    lt_of_le_of_lt (Nat.mul_le_mul_left _ hd.le)
      (Nat.mul_lt_mul_of_pos_right hn (by positivity))
  calc
    n * d * (2^d * 2^d)
        < (2^67 * 2^35) * (2^d * 2^d) :=
          Nat.mul_lt_mul_of_pos_right hnd (by positivity)
    _ = 2^(2*d+102) := by
      rw [← pow_add, ← pow_add, ← pow_add]
      congr 1
      omega
    _ < 2^(2*d+103) := Nat.pow_lt_pow_right (by decide) (by omega)
    _ ≤ 2^D - 1 :=
      Nat.le_sub_one_of_lt (Nat.pow_lt_pow_right (by decide) (by omega))

end MonsterCounts
