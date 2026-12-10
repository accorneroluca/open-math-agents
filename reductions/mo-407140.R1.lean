import OMAStatements.S_mo_407140

/-!
# Extending four-colorings across a degree-five vertex

For any vertex of any finite simple graph, a coloring is precisely a coloring
of the punctured graph together with a color missing from the neighborhood.
If another vertex sees every neighbor of the removed vertex, its own color
is always available. Thus in this case deleting the vertex does not even
increase the count. One example is either apex of a pentagonal bipyramid.

Otherwise we reduce to a bound on colorings of the punctured graph alone:
at most three blocked colorings per extendible coloring. The two remaining
cases are distinguished by a triangle in the neighborhood. In a plane
triangulation the five cyclic neighbors form a pentagon, so this means it
has a chord. Whenever the neighborhood contains a five-cycle, every
extendible coloring has exactly one extension, so the boundary bound is
equivalent to the proposed inequality. The counting lemmas require no
planar embedding.

The boundary-color distinction is due to the work of Z. Dvořák and B. Lidický
on coloring count cones (https://doi.org/10.1002/jgt.22767) and its application
to this question by @jdnsjxhbsjdhj in desk note 1440811; note 1440823
also gives an exact defect formula for the chorded case. Their cone
conjecture and the general coloring inequality remain open.
Source: https://mathoverflow.net/questions/407140
-/

namespace OMA.R_mo_407140_R1

/-- A proper pentagon cannot omit two different colors of a four-color palette. -/
private theorem pentagon_palette :
    ∀ a b c d t i j : Fin 4,
      a ≠ b → b ≠ c → c ≠ d → d ≠ t → t ≠ a →
      (a ≠ i ∧ b ≠ i ∧ c ≠ i ∧ d ≠ i ∧ t ≠ i) →
      (a ≠ j ∧ b ≠ j ∧ c ≠ j ∧ d ≠ j ∧ t ≠ j) → i = j := by
  intro a b c d t i j ab bc cd dt ta hi hj
  by_contra ij
  have remaining (x : Fin 4) (xi : x ≠ i) (xj : x ≠ j) : x = a ∨ x = b := by
    by_contra! distinct
    have size := Finset.card_le_univ ({x, a, b, i, j} : Finset (Fin 4))
    simp [Finset.card_insert_of_notMem, distinct.1, distinct.2, xi, xj,
      ab, hi.1, hj.1, hi.2.1, hj.2.1, ij] at size
  have ca := (remaining c hi.2.2.1 hj.2.2.1).resolve_right bc.symm
  have db := (remaining d hi.2.2.2.1 hj.2.2.2.1).resolve_left (ca ▸ cd.symm)
  exact ta ((remaining t hi.2.2.2.2 hj.2.2.2.2).resolve_right (db ▸ dt.symm))

open OMA.S_mo_407140 SimpleGraph Classical

variable {V : Type} [Fintype V]

/-- Convert the original filtered count to Mathlib colorings. -/
theorem count_colorings (G : SimpleGraph V) :
    numColorings4 G = Fintype.card (G.Coloring (Fin 4)) := by
  classical
  let e : {f : V → Fin 4 // ∀ a b, G.Adj a b → f a ≠ f b} ≃ G.Coloring (Fin 4) :=
    { toFun := fun f => Coloring.mk f.val (fun {a b} h => f.property a b h)
      invFun := fun c => ⟨fun x => c x, fun _ _ h => c.valid h⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [← Fintype.card_congr e, Fintype.card_subtype]
  rfl

omit [Fintype V] in
/-- Give the exact fiber of the restriction map, including the case of zero extensions. -/
theorem extension_equiv (G : SimpleGraph V) (v : V) :
    Nonempty (G.Coloring (Fin 4) ≃
      Σ c : (G.induce {w : V | w ≠ v}).Coloring (Fin 4),
        {k : Fin 4 // ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k}) := by
  classical
  let D := G.induce {w : V | w ≠ v}
  let restrict (c : G.Coloring (Fin 4)) : D.Coloring (Fin 4) :=
    Coloring.mk (fun w => c w.val) (fun h => c.valid h)
  let fill (c : D.Coloring (Fin 4)) (k : Fin 4) (x : V) : Fin 4 :=
    if h : x = v then k else c ⟨x, h⟩
  have proper (c : D.Coloring (Fin 4)) (k : Fin 4)
      (hk : ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k) :
      ∀ {x y : V}, G.Adj x y → fill c k x ≠ fill c k y := by
    intro x y h
    by_cases hx : x = v
    · subst x
      have hy : y ≠ v := h.ne.symm
      simpa [fill, hy] using (hk ⟨y, hy⟩ h).symm
    · by_cases hy : y = v
      · subst y
        simpa [fill, hx] using hk ⟨x, hx⟩ h.symm
      · simpa [fill, hx, hy] using
          c.valid (show D.Adj ⟨x, hx⟩ ⟨y, hy⟩ from h)
  refine ⟨{
    toFun := fun c => ⟨restrict c, c v, fun _ h => (c.valid h).symm⟩
    invFun := fun p => Coloring.mk (fill p.1 p.2.val) (proper _ _ p.2.property)
    left_inv := ?_
    right_inv := ?_ }⟩
  · intro c
    apply RelHom.ext
    intro x
    change fill (restrict c) (c v) x = c x
    by_cases hx : x = v <;> simp [fill, restrict, hx, Coloring.mk]
  · rintro ⟨c, k, hk⟩
    let expanded : G.Coloring (Fin 4) := Coloring.mk (fill c k) (proper _ _ hk)
    have hc : restrict expanded = c := by
      apply RelHom.ext
      intro w
      change fill c k w.val = c w
      have hw : w.val ≠ v := w.property
      simp [fill, hw]
    apply Sigma.ext hc
    apply (Subtype.heq_iff_coe_eq (fun i => ?_)).2
    · change fill c k v = k
      simp [fill]
    · change (∀ w : {w : V // w ≠ v}, G.Adj v w → restrict expanded w ≠ i) ↔ _
      rw [hc]

/-- Every extendible punctured coloring contributes at least once on the full graph. -/
theorem extendible_le (G : SimpleGraph V) (v : V) :
    let D := G.induce {w : V | w ≠ v}
    let good := fun c : D.Coloring (Fin 4) =>
      ∃ k : Fin 4, ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k
    Fintype.card {c // good c} ≤ numColorings4 G := by
  classical
  dsimp only
  obtain ⟨e⟩ := extension_equiv G v
  rw [count_colorings, Fintype.card_congr e]
  apply Fintype.card_le_of_injective
    (fun c => ⟨c.val, c.property.choose, c.property.choose_spec⟩)
  intro c d h
  exact Subtype.ext (congrArg Sigma.fst h)

/-- On a neighbor pentagon each extendible coloring has exactly one extension. -/
theorem count_of_pentagon (G : SimpleGraph V) (v : V)
    (ring : Fin 5 → {w : V // w ≠ v}) (spokes : ∀ i, G.Adj v (ring i))
    (edges : ∀ i, G.Adj (ring i) (ring (i + 1))) :
    let D := G.induce {w : V | w ≠ v}
    let good := fun c : D.Coloring (Fin 4) =>
      ∃ k : Fin 4, ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k
    numColorings4 G = Fintype.card {c // good c} := by
  classical
  apply Nat.le_antisymm _ (extendible_le G v)
  let D := G.induce {w : V | w ≠ v}
  let omitted := fun (c : D.Coloring (Fin 4)) (k : Fin 4) =>
    ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k
  have unique (c : D.Coloring (Fin 4)) {i j : Fin 4}
      (hi : omitted c i) (hj : omitted c j) : i = j := by
    have ne (s : Fin 5) : c (ring s) ≠ c (ring (s + 1)) := c.valid (edges s)
    have miss {k : Fin 4} (hk : omitted c k) (s : Fin 5) := hk (ring s) (spokes s)
    exact pentagon_palette _ _ _ _ _ i j (ne 0) (ne 1) (ne 2) (ne 3) (ne 4)
      ⟨miss hi 0, miss hi 1, miss hi 2, miss hi 3, miss hi 4⟩
      ⟨miss hj 0, miss hj 1, miss hj 2, miss hj 3, miss hj 4⟩
  obtain ⟨e⟩ := extension_equiv G v
  rw [count_colorings, Fintype.card_congr e]
  apply Fintype.card_le_of_injective (fun p => ⟨p.1, p.2.val, p.2.property⟩)
  rintro ⟨c, i, hi⟩ ⟨d, j, hj⟩ h
  have hcd : c = d := congrArg Subtype.val h
  subst d
  obtain rfl := unique c hi hj
  rfl

/-- A vertex that sees every neighbor of `v` provides a missing color. -/
theorem dominated (G : SimpleGraph V) (v u : V) (hu : u ≠ v)
    (h : G.neighborSet v ⊆ G.neighborSet u) :
    numColorings4 (G.induce {w : V | w ≠ v}) ≤ numColorings4 G := by
  classical
  let D := G.induce {w : V | w ≠ v}
  let good := fun c : D.Coloring (Fin 4) =>
    ∃ k : Fin 4, ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k
  have allGood (c : D.Coloring (Fin 4)) : good c :=
    ⟨c ⟨u, hu⟩, fun w hw => (c.valid (show D.Adj ⟨u, hu⟩ w from h hw)).symm⟩
  rw [count_colorings]
  exact (Fintype.card_le_of_injective (fun c => (⟨c, allGood c⟩ : {c // good c}))
    (fun _ _ hcd => congrArg Subtype.val hcd)).trans (extendible_le G v)

/-- The boundary estimate when three of the five neighbors form a triangle. -/
def H1 : Prop := ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (v : V),
  IsMaximalPlanar G → G.degree v = 5 →
  (¬ ∃ u : V, u ≠ v ∧ G.neighborSet v ⊆ G.neighborSet u) →
  (∃ x y z : G.neighborSet v, G.Adj x y ∧ G.Adj y z ∧ G.Adj z x) →
  let D := G.induce {w : V | w ≠ v}
  let good := fun c : D.Coloring (Fin 4) =>
    ∃ k : Fin 4, ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k
  Fintype.card {c // ¬good c} ≤ 3 * Fintype.card {c // good c}

/-- The boundary estimate when the graph on the five neighbors is triangle-free. -/
def H2 : Prop := ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (v : V),
  IsMaximalPlanar G → G.degree v = 5 →
  (¬ ∃ u : V, u ≠ v ∧ G.neighborSet v ⊆ G.neighborSet u) →
  (¬ ∃ x y z : G.neighborSet v, G.Adj x y ∧ G.Adj y z ∧ G.Adj z x) →
  let D := G.induce {w : V | w ≠ v}
  let good := fun c : D.Coloring (Fin 4) =>
    ∃ k : Fin 4, ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k
  Fintype.card {c // ¬good c} ≤ 3 * Fintype.card {c // good c}

theorem main : H1 → H2 → type_of% @OMA.S_mo_407140.main := by
  classical
  intro chorded chordless V _ G v planar degree
  by_cases dom : ∃ u : V, u ≠ v ∧ G.neighborSet v ⊆ G.neighborSet u
  · obtain ⟨u, hu, h⟩ := dom
    have := dominated G v u hu h
    omega
  let D := G.induce {w : V | w ≠ v}
  let good := fun c : D.Coloring (Fin 4) =>
    ∃ k : Fin 4, ∀ w : {w : V // w ≠ v}, G.Adj v w → c w ≠ k
  have bound : Fintype.card {c // ¬good c} ≤ 3 * Fintype.card {c // good c} := by
    by_cases tri : ∃ x y z : G.neighborSet v, G.Adj x y ∧ G.Adj y z ∧ G.Adj z x
    · exact chorded V G v planar degree dom tri
    · exact chordless V G v planar degree dom tri
  have extend : Fintype.card {c // good c} ≤ numColorings4 G := extendible_le G v
  rw [Fintype.card_subtype_compl] at bound
  rw [count_colorings]
  change Fintype.card (D.Coloring (Fin 4)) ≤ 4 * _
  omega

end OMA.R_mo_407140_R1
