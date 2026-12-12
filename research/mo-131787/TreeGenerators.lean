import Mathlib.Order.Atoms.Finite
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card

/-!
# Which sets of vertices generate a rooted tree under lowest common ancestor?

The order points from the root to its descendants. The finite meet-semilattice
statement also applies when the Hasse diagram has more than one parent.
-/

namespace TreeGenerators

variable {α : Type*} [SemilatticeInf α]

inductive Generated (s : Finset α) : α → Prop
  | original {x} : x ∈ s → Generated s x
  | meet {x y} : Generated s x → Generated s y → Generated s (x ⊓ y)

def Compulsory (x : α) : Prop := ∀ a b : α, a ⊓ b = x → a = x ∨ b = x

theorem compulsory_iff_at_most_one_child [Finite α] (x : α) :
    Compulsory x ↔ ∀ a b : α, x ⋖ a → x ⋖ b → a = b := by
  constructor
  · intro h a b ha hb
    rcases ha.wcovBy.eq_or_eq (le_inf ha.le hb.le) inf_le_left with he | he
    · rcases h a b he with hx | hx
      · exact (ha.ne hx.symm).elim
      · exact (hb.ne hx.symm).elim
    · have hle : a ≤ b := he ▸ inf_le_right
      exact (hb.wcovBy.eq_or_eq ha.le hle).resolve_left ha.ne.symm
  · intro h a b he
    by_contra hn
    push Not at hn
    have hxa : x < a := lt_of_le_of_ne (he ▸ inf_le_left) hn.1.symm
    have hxb : x < b := lt_of_le_of_ne (he ▸ inf_le_right) hn.2.symm
    obtain ⟨u,hu,hua⟩ := exists_covBy_le_of_lt hxa
    obtain ⟨v,hv,hvb⟩ := exists_covBy_le_of_lt hxb
    have huv := h u v hu hv
    have hux : u ≤ x := he ▸ le_inf hua (huv ▸ hvb)
    exact hu.lt.not_ge hux

theorem generates_iff_contains_compulsory [Finite α] (s : Finset α) :
    (∀ x, Generated s x) ↔ ∀ x, Compulsory x → x ∈ s := by
  constructor
  · intro all x
    induction all x with
    | original hx => exact fun _ => hx
    | @meet a b _ _ iha ihb =>
      intro hc
      rcases hc a b rfl with he | he
      · exact he ▸ iha (he ▸ hc)
      · exact he ▸ ihb (he ▸ hc)
  · intro hs x
    apply (wellFounded_gt : WellFounded ((· > ·) : α → α → Prop)).induction
      (C := fun y => Generated s y) x
    intro y ih
    by_cases hc : Compulsory y
    · exact Generated.original (hs y hc)
    · unfold Compulsory at hc
      push Not at hc
      obtain ⟨a,b,he,ha,hb⟩ := hc
      have hya : y < a := lt_of_le_of_ne (he ▸ inf_le_left) ha.symm
      have hyb : y < b := lt_of_le_of_ne (he ▸ inf_le_right) hb.symm
      exact he ▸ Generated.meet (ih a hya) (ih b hyb)

open Classical in
noncomputable def compulsoryVertices (α : Type*) [SemilatticeInf α] [Fintype α] : Finset α :=
  Finset.univ.filter Compulsory

theorem exact_generator_counts [Fintype α] (k : ℕ) :
    (∃ s : Finset α, s.card = k ∧ ∀ x, Generated s x) ↔
      (compulsoryVertices α).card ≤ k ∧ k ≤ Fintype.card α := by
  classical
  constructor
  · rintro ⟨s,rfl,hs⟩
    refine ⟨Finset.card_le_card ?_, Finset.card_le_univ _⟩
    intro x hx
    exact (generates_iff_contains_compulsory s).mp hs x (Finset.mem_filter.mp hx).2
  · rintro ⟨hl,hu⟩
    obtain ⟨s,hs,_,hsize⟩ := Finset.exists_subsuperset_card_eq
      (Finset.subset_univ (compulsoryVertices α)) hl (by simpa using hu)
    refine ⟨s,hsize,(generates_iff_contains_compulsory s).mpr ?_⟩
    exact fun x hx => hs (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hx⟩)

#print axioms exact_generator_counts
#print axioms compulsory_iff_at_most_one_child

end TreeGenerators
