import Prior

/-!
# A Latin-square amplification of Halldon's four-partite construction

The import is Halldon's proof for mo-58128 at commit
98fcf398fa94b363b5d8a98913e4147289f8d260. The index group can be
ℤ/hℤ for every positive integer h.
-/

open Finset KFour

namespace FourCliqueLift
noncomputable section

variable {X C L : Type} [AddCommGroup L] [Fintype L]

def forget (t : Triple (X × L)) : Triple X := (t.1.1,t.2.1.1,t.2.2.1)

def embed : Triple X × (L × L) ↪ Triple (X × L) where
  toFun p := ((p.1.1,p.2.1),(p.1.2.1,p.2.2),(p.1.2.2,-p.2.1-p.2.2))
  inj' := by
    rintro ⟨⟨x,y,z⟩,i,j⟩ ⟨⟨x',y',z'⟩,i',j'⟩ he
    simp only [Prod.mk.injEq] at he ⊢
    tauto

def lifted (T : Finset (Triple X)) : Finset (Triple (X × L)) :=
  (T ×ˢ (univ : Finset (L×L))).map embed

theorem lifted_card (T : Finset (Triple X)) :
    (lifted (L := L) T).card = T.card*(Fintype.card L)^2 := by
  simp [lifted,pow_two]

theorem mem_lifted (T : Finset (Triple X)) (t : Triple (X × L)) :
    t ∈ lifted T ↔ forget t ∈ T ∧ t.2.2.2 = -t.1.2-t.2.1.2 := by
  rcases t with ⟨⟨x,i⟩,⟨y,j⟩,⟨z,k⟩⟩
  constructor
  · intro hm
    obtain ⟨⟨⟨x',y',z'⟩,i',j'⟩,hm,he⟩ := mem_map.mp hm
    change ((x',i'),(y',j'),(z',-i'-j')) = ((x,i),(y,j),(z,k)) at he
    have ht : (x',y',z') ∈ T := (mem_product.mp hm).1
    simp only [Prod.mk.injEq] at he
    rcases he with ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,rfl,rfl⟩
    exact ⟨ht,rfl⟩
  · rintro ⟨hm,hk⟩
    change k = -i-j at hk
    subst k
    exact mem_map.mpr ⟨((x,y,z),(i,j)),mem_product.mpr ⟨hm,mem_univ _⟩,rfl⟩

omit [Fintype L] in
private theorem index_unique {i j k i' j' k' : L}
    (h : k = -i-j) (h' : k' = -i'-j')
    (he : (i=i' ∧ j=j') ∨ (i=i' ∧ k=k') ∨ (j=j' ∧ k=k')) :
    i=i' ∧ j=j' ∧ k=k' := by
  rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact ⟨rfl,rfl,h.trans h'.symm⟩
  · exact ⟨rfl,sub_right_inj.mp (h.symm.trans h'),rfl⟩
  · exact ⟨neg_inj.mp (sub_left_inj.mp (h.symm.trans h')),rfl,rfl⟩

theorem lifted_unique (T : Finset (Triple X)) (h : UniquePairs T) :
    UniquePairs (lifted (L := L) T) := by
  rintro ⟨⟨x,i⟩,⟨y,j⟩,⟨z,k⟩⟩ ht ⟨⟨x',i'⟩,⟨y',j'⟩,⟨z',k'⟩⟩ hu same
  obtain ⟨ht,hk⟩ := (mem_lifted _ _).mp ht
  obtain ⟨hu,hk'⟩ := (mem_lifted _ _).mp hu
  simp only [Prod.mk.injEq] at same ⊢
  have hb : (x,y,z)=(x',y',z') := h _ ht _ hu (by aesop)
  have hi := index_unique hk hk' (by aesop)
  simp only [Prod.mk.injEq] at hb
  tauto

def color (col : Triple X → C) (t : Triple (X × L)) : C × L × L :=
  (col (forget t),t.1.2,t.2.1.2)

theorem lifted_exact (T : Finset (Triple X)) (col : Triple X → C) (ex : Exact T col) :
    Exact (lifted (L := L) T) (color col) := by
  intro A B D W hAB hAD hBD hAW hBW hDW
  obtain ⟨z,hz⟩ := hAB
  obtain ⟨y,hy⟩ := hAD
  obtain ⟨x,hx⟩ := hBD
  obtain ⟨u,hu,huA,huW⟩ := hAW
  obtain ⟨v,hv,hvB,hvW⟩ := hBW
  obtain ⟨w,hw,hwD,hwW⟩ := hDW
  have ha : A.2 = W.2.1 := huA ▸ congrArg (fun t => t.2.1) huW
  have hb : B.2 = W.2.2 := hvB ▸ congrArg (fun t => t.2.2) hvW
  have hd : D.2 = -W.2.1-W.2.2 := by
    rw [← hwD,(mem_lifted _ _).mp hw |>.2]
    rw [← (congrArg (fun t => t.2.1) hwW : w.1.2 = W.2.1),
      ← (congrArg (fun t => t.2.2) hwW : w.2.1.2 = W.2.2)]
    rfl
  obtain ⟨hmem,hcol⟩ := ex A.1 B.1 D.1 W.1
    ⟨z.1,((mem_lifted _ _).mp hz).1⟩
    ⟨y.1,((mem_lifted _ _).mp hy).1⟩
    ⟨x.1,((mem_lifted _ _).mp hx).1⟩
    ⟨forget u,((mem_lifted _ _).mp hu).1,congrArg Prod.fst huA,congrArg Prod.fst huW⟩
    ⟨forget v,((mem_lifted _ _).mp hv).1,congrArg Prod.fst hvB,congrArg Prod.fst hvW⟩
    ⟨forget w,((mem_lifted _ _).mp hw).1,congrArg Prod.fst hwD,congrArg Prod.fst hwW⟩
  refine ⟨(mem_lifted _ _).mpr ⟨hmem,?_⟩,Prod.ext hcol (Prod.ext ha hb)⟩
  change D.2 = -A.2-B.2
  simpa only [ha,hb] using hd

/-- The lift produces an edge-covered graph on exactly the asserted number
of vertices, with the claimed finite lower bound on edges minus four-cliques. -/
theorem amplified_graph [Fintype X] [Fintype C]
    (T : Finset (Triple X)) (col : Triple X → C) (hu : UniquePairs T) (he : Exact T col) :
    ∃ n : ℕ, n=3*(Fintype.card X*Fintype.card L)+Fintype.card C*(Fintype.card L)^2 ∧
      ∃ G : SimpleGraph (Fin n), ∃ _ : DecidableRel G.Adj,
        (∀ u v, G.Adj u v → ∃ s ∈ G.cliqueFinset 4, u ∈ s ∧ v ∈ s) ∧
        2*(T.card*(Fintype.card L)^2) ≤ G.edgeFinset.card-(G.cliqueFinset 4).card := by
  classical
  let n := Fintype.card (Build.Pack (X×L) (C×L×L))
  let eqv := Fintype.equivFin (Build.Pack (X×L) (C×L×L))
  let triples := lifted (L := L) T
  let colors := color (L := L) col
  refine ⟨n,?_,Build.net eqv triples colors,inferInstance,Build.covered eqv triples colors,?_⟩
  · simp only [n,Fintype.card_sum,Fintype.card_prod]
    ring
  · have edges := Build.edge_count eqv triples colors (lifted_unique T hu)
    have fours := Build.clique_count eqv triples colors (lifted_exact T col he)
    have hcard : triples.card = T.card*(Fintype.card L)^2 := lifted_card T
    rw [hcard] at edges fours
    omega

end
end FourCliqueLift
