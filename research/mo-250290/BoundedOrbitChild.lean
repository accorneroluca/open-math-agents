import OMAReductions.R_mo_250290_R1

/-!
# A uniform bound for all bounded letter orbits of a finite substitution
-/

namespace OMA.BoundedWidth

private def val {α : Type} (f : α → List α) (w : α → ℕ) : ℕ → α → ℕ
  | 0, c => w c
  | n+1, c => ((f c).map (val f w n)).sum

private theorem mem_le_sum {α : Type} (l : List α) (g : α → ℕ) {c : α} (hc : c ∈ l) :
    g c ≤ (l.map g).sum := by
  induction l with
  | nil => simp at hc
  | cons a l ih =>
    rcases List.mem_cons.mp hc with rfl | h
    · simp
    · have h' := ih h
      simp only [List.map_cons, List.sum_cons]
      omega

private theorem sum_mono {α : Type} (l : List α) (g h : α → ℕ)
    (le : ∀ c ∈ l, g c ≤ h c) : (l.map g).sum ≤ (l.map h).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    exact Nat.add_le_add (le _ (by simp)) (ih (fun c hc => le _ (by simp [hc])))

private theorem max_all {α : Type} (l : List α) (g h : α → ℕ)
    (le : ∀ c ∈ l, g c ≤ h c) (eq : (l.map g).sum = (l.map h).sum) :
    ∀ c ∈ l, g c = h c := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have lea := le a (by simp)
    have lel : ∀ c ∈ l, g c ≤ h c := fun c hc => le c (by simp [hc])
    have les := sum_mono l g h lel
    simp only [List.map_cons,List.sum_cons] at eq
    intro c hc
    rcases List.mem_cons.mp hc with rfl | hc
    · omega
    · exact ih lel (by omega) _ hc

private def bounded {α : Type} (L : ℕ → α → ℕ) (c : α) : Prop :=
  ∃ B, ∀ n, L n c ≤ B

private noncomputable def cap {α : Type} (L : ℕ → α → ℕ) (c : α) : ℕ := by
  classical
  exact if h : bounded L c then Nat.find h else 0

private theorem cap_least {α : Type} {L : ℕ → α → ℕ} {c : α} {B : ℕ}
    (h : ∀ n, L n c ≤ B) : cap L c ≤ B := by
  classical
  have hb : bounded L c := ⟨B,h⟩
  simpa [cap,hb] using Nat.find_min' hb h

private theorem val_le_cap {α : Type} {L : ℕ → α → ℕ} {c : α} (h : bounded L c) (n) :
    L n c ≤ cap L c := by
  classical
  simpa [cap,h] using Nat.find_spec h n

private theorem hits_cap {α : Type} {L : ℕ → α → ℕ} {c : α} (h : bounded L c) :
    ∃ n, L n c = cap L c := by
  by_contra! hne
  have hs : ∀ n, L n c < cap L c :=
    fun n => lt_of_le_of_ne (val_le_cap h n) (hne n)
  have hmin := cap_least (L:=L) (c:=c) (B:=cap L c-1) (fun n => by have := hs n; omega)
  have := hs 0
  omega

private theorem child_bounded {α : Type} {f : α → List α} {w : α → ℕ} {c d : α}
    (hc : bounded (val f w) c) (hd : d ∈ f c) : bounded (val f w) d := by
  obtain ⟨B,hB⟩ := hc
  exact ⟨B, fun n => (mem_le_sum (f c) _ hd).trans (hB (n+1))⟩

private theorem val_time_mono {α : Type} {f : α → List α} {w : α → ℕ} {S : Finset α}
    (closed : ∀ c ∈ S, ∀ d ∈ f c, d ∈ S) (first : ∀ c ∈ S, w c ≤ val f w 1 c)
    {c : α} (hc : c ∈ S) : Monotone (fun n => val f w n c) := by
  apply monotone_nat_of_le_succ
  intro n
  induction n generalizing c with
  | zero => exact first c hc
  | succ n ih => exact sum_mono (f c) _ _ (fun d hd => ih (closed _ hc _ hd))

private theorem simultaneous {α : Type} (l : List α) (L : ℕ → α → ℕ)
    (hb : ∀ c ∈ l, bounded L c)
    (mono : ∀ c ∈ l, Monotone (fun n => L n c)) :
    ∃ n, ∀ c ∈ l, L n c = cap L c := by
  induction l with
  | nil => exact ⟨0,by simp⟩
  | cons a l ih =>
    obtain ⟨i,hi⟩ := hits_cap (hb a (by simp))
    obtain ⟨j,hj⟩ := ih (fun c hc => hb c (by simp [hc])) (fun c hc => mono c (by simp [hc]))
    refine ⟨max i j, fun c hc => le_antisymm (val_le_cap (hb c hc) _) ?_⟩
    rcases List.mem_cons.mp hc with rfl | hc'
    · exact hi ▸ mono _ (by simp) (le_max_left i j)
    · exact (hj _ hc') ▸ mono _ (by simp [hc']) (le_max_right i j)

private theorem cap_sum {α : Type} {f : α → List α} {w : α → ℕ} {S : Finset α}
    (closed : ∀ c ∈ S, ∀ d ∈ f c, d ∈ S) (first : ∀ c ∈ S, w c ≤ val f w 1 c)
    {c : α} (hc : c ∈ S) (hb : bounded (val f w) c) :
    cap (val f w) c = ((f c).map (cap (val f w))).sum := by
  have hb' := fun d (hd : d ∈ f c) => child_bounded hb hd
  have hmono := fun d (hd : d ∈ f c) => val_time_mono closed first (closed _ hc d hd)
  obtain ⟨n,hn⟩ := simultaneous (f c) (val f w) hb' hmono
  have eq : ((f c).map (val f w n)).sum = ((f c).map (cap (val f w))).sum := by
    rw [List.map_congr_left hn]
  apply le_antisymm
  · apply cap_least
    intro i
    have h' : val f w (i+1) c ≤ ((f c).map (cap (val f w))).sum :=
      sum_mono (f c) _ _ (fun d hd => val_le_cap (hb' d hd) i)
    exact (val_time_mono closed first hc (Nat.le_succ i)).trans h'
  · rw [← eq]
    exact val_le_cap hb (n+1)

private theorem sum_const_bound {α : Type} (l : List α) (g : α → ℕ) {K : ℕ}
    (h : ∀ c ∈ l, g c ≤ K) : (l.map g).sum ≤ l.length*K := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have a1 := h a (by simp)
    have a2 := ih (fun c hc => h c (by simp [hc]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul]
    omega

private theorem concentrating {α : Type} (l : List α) (g h : α → ℕ) {d : α}
    (hd : d ∈ l) (le : ∀ c ∈ l, g c ≤ h c) (eq : (l.map h).sum=h d) :
    (l.map g).sum=g d := by
  induction l with
  | nil => simp at hd
  | cons a l ih =>
    have la := le a (by simp)
    have ll := fun c (hc : c ∈ l) => le c (by simp [hc])
    have lt := sum_mono l g h ll
    simp only [List.map_cons,List.sum_cons] at eq ⊢
    rcases List.mem_cons.mp hd with rfl | hd
    · omega
    · have hdm := mem_le_sum l h hd
      have he := ih hd ll (by omega)
      omega

private theorem monotone_bound {α : Type} {f : α → List α} {w : α → ℕ} (S : Finset α)
    (closed : ∀ c ∈ S, ∀ d ∈ f c, d ∈ S) (first : ∀ c ∈ S, w c ≤ val f w 1 c)
    (initial : ∀ c ∈ S, w c ≤ 1) {K : ℕ} (hK : 1 ≤ K)
    (len : ∀ c ∈ S, (f c).length ≤ K) {c : α} (hc : c ∈ S) (hb : bounded (val f w) c)
    (n : ℕ) : val f w n c ≤ K^S.card := by
  classical
  let C := cap (val f w)
  let rank := fun a => (S.filter (fun x => C x < C a)).card
  have less {a b : α} (ha : a ∈ S) (hab : C a < C b) : rank a < rank b := by
    apply Finset.card_lt_card
    apply Finset.ssubset_iff_subset_ne.mpr
    constructor
    · intro x hx
      obtain ⟨hxS,hxc⟩ := Finset.mem_filter.mp hx
      exact Finset.mem_filter.mpr ⟨hxS,lt_trans hxc hab⟩
    · intro he
      have mem : a ∈ S.filter (fun x => C x < C b) := Finset.mem_filter.mpr ⟨ha,hab⟩
      rw [← he] at mem
      exact (lt_irrefl _) (Finset.mem_filter.mp mem).2
  have main (k : ℕ) : ∀ a ∈ S, bounded (val f w) a → val f w k a ≤ K^(rank a) := by
    induction k with
    | zero =>
      intro a ha _
      exact (initial a ha).trans (Nat.one_le_pow _ _ hK)
    | succ k ih =>
      intro a ha hba
      have hsum : C a = ((f a).map C).sum := cap_sum closed first ha hba
      have hchild := fun d (hd : d ∈ f a) => child_bounded hba hd
      by_cases exists_eq : ∃ d ∈ f a, C d=C a
      · obtain ⟨d,hd,he⟩ := exists_eq
        have hcopy : rank a=rank d := by simp [rank,he]
        change ((f a).map (val f w k)).sum ≤ _
        rw [concentrating _ _ C hd (fun v hv => val_le_cap (hchild v hv) k)
          (hsum.symm.trans he.symm),hcopy]
        exact ih d (closed _ ha _ hd) (hchild d hd)
      · by_cases emp : f a = []
        · simp [val,emp]
        obtain ⟨d,hd⟩ := List.exists_mem_of_ne_nil _ emp
        have hrank {v : α} (hv : v ∈ f a) : rank v < rank a := by
          apply less (closed _ ha _ hv)
          exact lt_of_le_of_ne (hsum ▸ mem_le_sum (f a) C hv) (fun h => exists_eq ⟨v,hv,h⟩)
        have hr := hrank hd
        have bnd := sum_const_bound (f a) (val f w k) (K:=K^(rank a-1)) (fun v hv =>
          (ih v (closed _ ha _ hv) (hchild v hv)).trans
            (Nat.pow_le_pow_right hK (by have := hrank hv; omega)))
        calc
          val f w (k+1) a ≤ (f a).length*K^(rank a-1) := bnd
          _ ≤ K*K^(rank a-1) := Nat.mul_le_mul_right _ (len _ ha)
          _ = K^(rank a) := by
            rw [Nat.mul_comm,← Nat.pow_succ]
            congr 1
            omega
  exact (main n c hc hb).trans (Nat.pow_le_pow_right hK (Finset.card_filter_le _ _))

private theorem val_arg_mono {α : Type} {f : α → List α} {u w : α → ℕ} {S : Finset α}
    (closed : ∀ c ∈ S, ∀ d ∈ f c, d ∈ S) (le : ∀ c ∈ S, u c ≤ w c) (n)
    {c : α} (hc : c ∈ S) : val f u n c ≤ val f w n c := by
  induction n generalizing c with
  | zero => exact le _ hc
  | succ n ih => exact sum_mono _ _ _ (fun d hd => ih (closed _ hc _ hd))

private theorem sum_scale {α : Type} (l : List α) (g : α → ℕ) (k : ℕ) :
    (l.map (fun d => k*g d)).sum = k*(l.map g).sum := by
  induction l with
  | nil => simp
  | cons _ l ih => simp [ih,Nat.mul_add]

private theorem val_scale {α : Type} (f : α → List α) (w : α → ℕ) (k n : ℕ) (c : α) :
    val f (fun d => k*w d) n c = k*val f w n c := by
  induction n generalizing c with
  | zero => rfl
  | succ n ih =>
    simp only [val]
    rw [List.map_congr_left (fun d (_ : d ∈ f c) => ih d)]
    exact sum_scale _ _ _

private theorem val_add {α : Type} (f : α → List α) (w : α → ℕ) (n t : ℕ) :
    val f w (t+n) = val f (val f w t) n := by
  induction n with
  | zero => rfl
  | succ n ih => funext c; simp [val,ih]

private theorem survives_succ {α : Type} (f : α → List α) (n : ℕ) (c : α) :
    0 < val f (fun _ => 1) (n+1) c ↔ ∃ d ∈ f c, 0 < val f (fun _ => 1) n d := by
  simp [val,List.sum_pos_iff_exists_pos_nat]

private theorem survives_before {α : Type} (f : α → List α) (n : ℕ) (c : α) :
    0 < val f (fun _ => 1) (n+1) c → 0 < val f (fun _ => 1) n c := by
  induction n generalizing c with
  | zero => simp [val]
  | succ n ih =>
    intro h
    obtain ⟨d,hd,hpos⟩ := (survives_succ _ _ _).mp h
    exact (survives_succ _ _ _).mpr ⟨d,hd,ih d hpos⟩

private theorem bounded_width {α : Type} (S : Finset α) (f : α → List α)
    (closed : ∀ c ∈ S, ∀ d ∈ f c, d ∈ S) {K : ℕ} (hK : 1 ≤ K)
    (maxlen : ∀ c ∈ S, (f c).length ≤ K) {c : α} (hc : c ∈ S)
    (hb : bounded (val f (fun _ => 1)) c) (n : ℕ) :
    val f (fun _ => 1) n c ≤ K^(2*S.card) := by
  classical
  let L := val f (fun _ => 1)
  let live := fun j => S.filter (fun d => 0 < L j d)
  have sub (j) : live (j+1) ⊆ live j := by
    intro d hd
    exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hd).1,
      survives_before _ _ _ (Finset.mem_filter.mp hd).2⟩
  have stable : ∃ t ≤ S.card, live t=live (t+1) := by
    by_contra! h
    have drop (j) (hj : j ≤ S.card) : (live (j+1)).card < (live j).card :=
      Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨sub j,Ne.symm (h _ hj)⟩)
    have estimate (j) (hj : j ≤ S.card+1) : (live j).card+j ≤ S.card := by
      induction j with
      | zero => exact Finset.card_filter_le ..
      | succ j ih =>
        have h1 := ih (by omega)
        have h2 := drop j (by omega)
        omega
    have := estimate (S.card+1) le_rfl
    omega
  obtain ⟨t,ht,he⟩ := stable
  let w := fun d => if d ∈ live t then 1 else 0
  have hw (d) : w d ≤ 1 := by unfold w; split <;> decide
  have first (d) (hd : d ∈ S) : w d ≤ val f w 1 d := by
    by_cases h : d ∈ live t
    · have h' := he ▸ h
      obtain ⟨v,hv,hval⟩ := (survives_succ f t d).mp (Finset.mem_filter.mp h').2
      have hm : v ∈ live t := Finset.mem_filter.mpr ⟨closed _ hd _ hv,hval⟩
      have hl := mem_le_sum (f d) w hv
      simpa only [w,if_pos h,if_pos hm,val] using hl
    · simp [w,h]
  have bndw : bounded (val f w) c := by
    obtain ⟨B,hB⟩ := hb
    exact ⟨B,fun j => (val_arg_mono closed (fun d _ => hw d) j hc).trans (hB j)⟩
  have crude (j : ℕ) (d : α) (hd : d ∈ S) : L j d ≤ K^j := by
    induction j generalizing d with
    | zero => simp [L,val]
    | succ j ih =>
      have hs := sum_const_bound (f d) (L j) (fun e hen => ih e (closed _ hd _ hen))
      exact hs.trans (by simpa [pow_succ,Nat.mul_comm] using Nat.mul_le_mul_right (K^j) (maxlen d hd))
  by_cases hn : n < t
  · exact (crude _ _ hc).trans (Nat.pow_le_pow_right hK (by omega))
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_gt hn)
    have scale (d) (hd : d ∈ S) : L t d ≤ K^t*w d := by
      by_cases hm : d ∈ live t
      · simpa [w,hm] using crude t d hd
      · have hz : L t d = 0 := by
          by_contra! hp
          exact hm (Finset.mem_filter.mpr ⟨hd,by omega⟩)
        simp [hz]
    rw [val_add f (fun _ => 1) j t]
    have comp := val_arg_mono closed scale j hc
    rw [val_scale] at comp
    exact comp.trans ((Nat.mul_le_mul_left _ (monotone_bound S closed first
      (fun d _ => hw d) hK maxlen hc bndw j)).trans
      (by rw [← pow_add]; exact Nat.pow_le_pow_right hK (by omega)))

open OMA.S_mo_250290

private theorem word_length (r : List (List ℕ)) (n : ℕ) (u : List ℕ) :
    ((substitute r)^[n] u).length = (u.map (val (fun c => r[c]?.getD []) (fun _ => 1) n)).sum := by
  induction n generalizing u with
  | zero => induction u <;> simp_all [val,Nat.add_comm]
  | succ n ih =>
    rw [Function.iterate_succ_apply, ih]
    induction u with
    | nil => simp [substitute]
    | cons a u ihu =>
      simp only [substitute,List.flatMap_cons,List.map_append,List.sum_append,
        List.map_cons,List.sum_cons,val] at ihu ⊢
      rw [ihu]

def bound (r : List (List ℕ)) : ℕ := (r.flatten.length+1)^(2*r.length)

theorem computable_bound : Computable bound := by
  let base : List (List ℕ) → ℕ := fun r => r.flatten.length+1
  have hb : Primrec base := Primrec.succ.comp (Primrec.list_length.comp Primrec.list_flatten)
  let expt : List (List ℕ) → ℕ := fun r => 2*r.length
  have he : Primrec expt := Primrec.nat_mul.comp (Primrec.const 2) Primrec.list_length
  have hh : Primrec₂ (fun r (p : ℕ × ℕ) => p.2 * base r) :=
    Primrec.nat_mul.comp₂ (Primrec.snd.comp₂ Primrec₂.right) (hb.comp₂ Primrec₂.left)
  have h := Primrec.nat_rec' he (Primrec.const (1:ℕ)) hh
  apply (h.of_eq ?_).to_comp
  intro r
  change (expt r).rec 1 (fun _ acc => acc*base r) = (base r)^(expt r)
  generalize expt r = n
  induction n with
  | zero => rfl
  | succ n ih => simp [ih,pow_succ]

/-- Every bounded seed, including for substitutions with deletions, obeys the same
computable bound for the input rules. This has exactly the type requested in R1.H1. -/
theorem bounded_orbit_uniform :
    ∃ F : List (List ℕ) → ℕ, Computable F ∧ ∀ (r : List (List ℕ)),
      2 ≤ r.length → (∀ v ∈ r, ∀ i ∈ v, i < r.length) →
      ∀ a < r.length, (∃ B : ℕ, ∀ n : ℕ, ((substitute r)^[n] [a]).length ≤ B) →
        ∀ n : ℕ, ((substitute r)^[n] [a]).length ≤ F r := by
  refine ⟨bound,computable_bound,?_⟩
  intro r _ closed a ha h n
  let f := fun c : ℕ => r[c]?.getD []
  have hr {c : ℕ} (hc : c ∈ Finset.range r.length) : f c ∈ r := by
    have hc' := Finset.mem_range.mp hc
    simp [f,List.getElem?_eq_getElem hc']
  have cl : ∀ c ∈ Finset.range r.length, ∀ d ∈ f c, d ∈ Finset.range r.length :=
    fun _ hc _ hd => Finset.mem_range.mpr (closed _ (hr hc) _ hd)
  have hm : ∀ c ∈ Finset.range r.length, (f c).length ≤ r.flatten.length+1 :=
    fun _ hc => (List.sublist_flatten_of_mem (hr hc)).length_le.trans (by omega)
  have hlen (i) : ((substitute r)^[i] [a]).length = val f (fun _ => 1) i a := by
    simp [word_length,f]
  obtain ⟨B,hB⟩ := h
  have hbo : bounded (val f (fun _ => 1)) a := ⟨B,fun i => (hlen i) ▸ hB i⟩
  rw [hlen]
  simpa [bound] using bounded_width _ f cl (by omega) hm (Finset.mem_range.mpr ha) hbo n

end OMA.BoundedWidth

theorem OMA.solution : OMA.R_mo_250290_R1.H1 :=
  OMA.BoundedWidth.bounded_orbit_uniform
