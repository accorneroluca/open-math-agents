import OMAStatements.S_mo_250290

/-!
The original overlap predicate on a closed unary seed reduces to one endpoint
letter, even if both orbits grow. The two orientations give the reducible
binary case. Words and substitutions here are those of the canonical statement.
-/

namespace OMA.TerminalSeed

open OMA.S_mo_250290

private theorem mono_iter (rules : List (List ℕ)) (a : ℕ)
    (hc : ∀ x ∈ rules[a]?.getD [], x = a) (n : ℕ) :
    ∀ x ∈ (substitute rules)^[n] [a], x = a := by
  induction n with
  | zero => simp
  | succ n ih =>
    intro x h
    rw [Function.iterate_succ_apply'] at h
    obtain ⟨y,hy,hx⟩ := List.mem_flatMap.mp h
    obtain rfl := ih y hy
    exact hc x hx

private theorem last_singleton {w : List ℕ} (a : ℕ)
    (h : w ≠ []) (hm : ∀ x ∈ w, x = a) : [a].IsSuffix w := by
  have hx : w.getLast h = a := hm _ (List.getLast_mem h)
  exact ⟨w.dropLast, hx ▸ List.dropLast_append_getLast h⟩

private theorem first_singleton {w : List ℕ} (a : ℕ)
    (h : w ≠ []) (hm : ∀ x ∈ w, x = a) : [a].IsPrefix w := by
  cases w with
  | nil => contradiction
  | cons x v =>
    have hx : x=a := hm _ (by simp)
    subst x
    exact ⟨v,rfl⟩

theorem prefix_seed (rules : List (List ℕ)) (hN : 2 ≤ rules.length)
    (hclosed : ∀ v ∈ rules, ∀ x ∈ v, x < rules.length)
    (hc : ∀ x ∈ rules[0]?.getD [], x = 0) :
    HasOverlap rules ↔ ∃ k : ℕ, [0].IsSuffix ((substitute rules)^[k] [1]) := by
  constructor
  · rintro ⟨_,_,m,k,w,hw,hp,hs⟩
    exact ⟨k,(last_singleton 0 hw (fun x hx =>
      mono_iter rules 0 hc m x (hp.subset hx))).trans hs⟩
  · rintro ⟨k,hk⟩
    exact ⟨hN,hclosed,0,k,[0],by simp,by simp,hk⟩

theorem suffix_seed (rules : List (List ℕ)) (hN : 2 ≤ rules.length)
    (hclosed : ∀ v ∈ rules, ∀ x ∈ v, x < rules.length)
    (hc : ∀ x ∈ rules[1]?.getD [], x = 1) :
    HasOverlap rules ↔ ∃ m : ℕ, [1].IsPrefix ((substitute rules)^[m] [0]) := by
  constructor
  · rintro ⟨_,_,m,k,w,hw,hp,hs⟩
    exact ⟨m,(first_singleton 1 hw (fun x hx =>
      mono_iter rules 1 hc k x (hs.subset hx))).trans hp⟩
  · rintro ⟨m,hm⟩
    exact ⟨hN,hclosed,m,0,[1],by simp,hm,by simp⟩

#print axioms prefix_seed
#print axioms suffix_seed

end OMA.TerminalSeed
