import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Uniform nested partitions force divisibility

Apply this to the sets of column vertices of the complete bipartite components
of two optimal Latin rectangles. Connectivity ensures that each smaller
component lies within a larger component.
-/

namespace LatinGreedy

theorem nested_uniform {α : Type*} [DecidableEq α] (small large : Finset (Finset α))
    (same : small.biUnion id = large.biUnion id)
    (ds : (small : Set (Finset α)).PairwiseDisjoint id)
    (dl : (large : Set (Finset α)).PairwiseDisjoint id)
    (refines : ∀ s ∈ small, ∃ t ∈ large, s ⊆ t) {h : ℕ}
    (uniform : ∀ s ∈ small, s.card = h) {t : Finset α} (ht : t ∈ large) :
    h ∣ t.card := by
  classical
  let fiber := small.filter (fun s ↦ s ⊆ t)
  have covered : fiber.biUnion id = t := by
    ext x
    constructor
    · intro hx
      obtain ⟨s,hs,hxs⟩ := Finset.mem_biUnion.mp hx
      exact (Finset.mem_filter.mp hs).2 hxs
    · intro hx
      have hu : x ∈ large.biUnion id := Finset.mem_biUnion.mpr ⟨t,ht,hx⟩
      rw [← same] at hu
      obtain ⟨s,hs,hxs⟩ := Finset.mem_biUnion.mp hu
      obtain ⟨u,hu,hsu⟩ := refines s hs
      have eq : u = t := by
        by_contra hne
        exact Finset.disjoint_left.mp (dl hu ht hne) (hsu hxs) hx
      subst u
      exact Finset.mem_biUnion.mpr ⟨s,Finset.mem_filter.mpr ⟨hs,hsu⟩,hxs⟩
  have disjoint : (fiber : Set (Finset α)).PairwiseDisjoint id := by
    intro p hp q hq hne
    exact ds (Finset.mem_filter.mp hp).1 (Finset.mem_filter.mp hq).1 hne
  refine ⟨fiber.card, ?_⟩
  calc t.card = ∑ s ∈ fiber, s.card := by rw [← covered, Finset.card_biUnion disjoint]; rfl
       _ = ∑ _s ∈ fiber, h := Finset.sum_congr rfl (fun s hs ↦ uniform s (Finset.mem_filter.mp hs).1)
       _ = h * fiber.card := by simp [Nat.mul_comm]

end LatinGreedy
