import Six.Sweep

namespace MelissenBridge.Sweep
variable {n : ℕ}

/-- Sweep with time decreasing. At every simultaneous event all births
precede all deaths, so tangencies on the scan line are retained. -/
structure Intervals (n : ℕ) where
  lo : Fin n → ℝ
  hi : Fin n → ℝ
  y : Fin n → ℝ

namespace Intervals
variable (I : Intervals n)

def hit (x : ℝ) (i : Fin n) : Prop := I.lo i ≤ x ∧ x ≤ I.hi i

def ordered (s : Row n) := s.Pairwise fun i j => I.y i ≤ I.y j

def possible (u : Finset (Fin n)) (s : Row n) (x : ℝ) :=
  (∀ i ∈ s, x ≤ I.hi i) ∧
    ∀ i, I.hit x i → i ∈ s ∨ i ∈ u

def visited (x : ℝ) (slots : List (Slot n)) :=
  ∃ r : Row n, I.ordered r ∧ (∀ i, i ∈ r ↔ I.hit x i) ∧ path none r ⊆ slots

lemma visited_mono {x : ℝ} {a b : List (Slot n)} (h : I.visited x a) (sub : a ⊆ b) :
    I.visited x b := by
  obtain ⟨r,ok,hr,sub'⟩ := h
  exact ⟨r,ok,hr,fun _ h => sub (sub' h)⟩

lemma event {u : Finset (Fin n)} {s : Row n} (h : u.Nonempty ∨ s ≠ []) :
    (∃ i ∈ u, ∀ j ∈ s, I.lo j ≤ I.hi i) ∨
    (∃ i ∈ s, (∀ j ∈ s, I.lo j ≤ I.lo i) ∧ (∀ j ∈ u, I.hi j < I.lo i)) := by
  by_cases se : s = []
  · subst s
    obtain ⟨i,hi⟩ := h.resolve_right (not_not.mpr rfl)
    exact .inl ⟨i,hi,by simp⟩
  obtain ⟨i,hi,hmax⟩ := Finset.exists_max_image s.toFinset I.lo
    (by simpa using se)
  simp only [List.mem_toFinset] at hi hmax
  by_cases h' : ∀ j ∈ u, I.hi j < I.lo i
  · exact .inr ⟨i,hi,hmax,h'⟩
  push Not at h'
  obtain ⟨j,hj,cmp⟩ := h'
  exact .inl ⟨j,hj,fun k hk => (hmax k hk).trans cmp⟩

theorem scan (u : Finset (Fin n)) (s : Row n) (ok : I.ordered s)
    (fresh : ∀ i ∈ u, i ∉ s) :
    ∃ w, Trace u s w ∧ ∀ x, I.possible u s x → I.visited x (path none s ++ w) := by
  by_cases done : u = ∅ ∧ s = []
  · obtain ⟨rfl,rfl⟩ := done
    refine ⟨[], .finish, fun x h => ⟨[],by simp [ordered],?_,by simp⟩⟩
    have e := h.2
    simp at e
    simpa using e
  have go : u.Nonempty ∨ s ≠ [] := by
    rw [Finset.nonempty_iff_ne_empty]
    tauto
  rcases I.event go with ⟨k,hk,bd⟩ | ⟨i,hi,maxi,lt⟩
  · obtain ⟨i,hi,maxh⟩ := Finset.exists_max_image u I.hi ⟨_,hk⟩
    have bound : ∀ j ∈ s, I.lo j ≤ I.hi i := fun j hj => (bd j hj).trans (maxh k hk)
    obtain ⟨p,q,eq,ord⟩ := insert_ordered I.y i ok
    subst s
    have fresh' : ∀ j ∈ u.erase i, j ∉ p ++ i::q := by
      intro j hj
      obtain ⟨ne,mem⟩ := Finset.mem_erase.mp hj
      have e := fresh j mem
      simp only [List.mem_append,List.mem_cons]
      simp only [List.mem_append] at e
      tauto
    obtain ⟨w,tw,vis⟩ := scan (u.erase i) (p ++ i::q) ord fresh'
    refine ⟨enter p q i ++ w, ?_,?_⟩
    · have f := Trace.add (Finset.notMem_erase i u) tw
      rwa [Finset.insert_erase hi] at f
    intro x hx
    by_cases hu : x ≤ I.hi i
    case neg =>
      refine ⟨p ++ q,ok,?_,fun _ h => List.mem_append_left _ h⟩
      intro j
      refine ⟨fun h => ⟨(bound j h).trans (le_of_not_ge hu), hx.1 j h⟩,fun h => ?_⟩
      exact (hx.2 j h).resolve_right (fun mem => hu (h.2.trans (maxh j mem)))
    have poss : I.possible (u.erase i) (p ++ i::q) x := by
      obtain ⟨hs,hall⟩ := hx
      refine ⟨?_, ?_⟩
      · intro j hj
        simp only [List.mem_append,List.mem_cons] at hj
        rcases hj with hj|rfl|hj
        · exact hs j (List.mem_append_left _ hj)
        · exact hu
        · exact hs j (List.mem_append_right _ hj)
      · intro j hj
        have e := hall j hj
        simp only [List.mem_append,List.mem_cons,Finset.mem_erase] at e ⊢
        by_cases h : j = i <;> tauto
    apply I.visited_mono (vis x poss)
    intro e he
    simp only [List.mem_append] at he ⊢
    exact he.elim (fun h => (add_path _ _ _ _ h).imp_right Or.inl) (fun h => .inr (.inr h))
  · obtain ⟨p,q,rfl⟩ := List.mem_iff_append.mp hi
    have ord : I.ordered (p ++ q) := by
      simp only [ordered,List.pairwise_append,List.pairwise_cons,List.forall_mem_cons] at ok ⊢
      exact ⟨ok.1,ok.2.1.2,fun j hj => (ok.2.2 j hj).2⟩
    have fresh' : ∀ j ∈ u, j ∉ p ++ q := by
      intro j hj
      have e := fresh j hj
      simp only [List.mem_append,List.mem_cons] at e ⊢
      tauto
    obtain ⟨w,tw,vis⟩ := scan u (p ++ q) ord fresh'
    refine ⟨leave p q ++ w, .drop tw,?_⟩
    rintro x ⟨hs,hall⟩
    rcases lt_or_ge x (I.lo i) with l|l
    · have poss : I.possible u (p ++ q) x := by
        refine ⟨?_,?_⟩
        · intro j hj
          apply hs
          simp only [List.mem_append,List.mem_cons] at hj ⊢
          tauto
        · intro j hj
          have ne : j ≠ i := fun eq => by subst j; exact l.not_ge hj.1
          have e := hall j hj
          simp only [List.mem_append,List.mem_cons] at e ⊢
          tauto
      apply I.visited_mono (vis x poss)
      intro e he
      simp only [List.mem_append] at he ⊢
      exact he.elim (fun h => (drop_path _ _ _ _ h).imp_right Or.inl) (fun h => .inr (.inr h))
    · refine ⟨p ++ i::q,ok,?_,fun _ h => List.mem_append_left _ h⟩
      intro j
      refine ⟨fun h => ⟨(maxi j h).trans l, hs j h⟩,fun h => ?_⟩
      exact (hall j h).resolve_right (fun mem => (lt j mem).not_ge (l.trans h.2))
termination_by 2 * u.card + s.length
decreasing_by
  all_goals subst_vars
  · rw [Finset.card_erase_of_mem hi]
    simp only [List.length_append,List.length_cons]
    have h := Finset.card_pos.mpr ⟨_,hi⟩
    omega
  · simp

theorem start (_top : ∀ i, I.hi i ≤ 1) :
    ∃ (s : Row n) (w : List (Slot n)), s.Nodup ∧ (∀ i, i ∈ s ↔ I.hi i = 1) ∧
    Trace (Finset.univ \ s.toFinset) s w ∧
    (initial s ++ w).length = 3*n+1 ∧
    ∀ x ≤ 1, I.visited x (initial s ++ w) := by
  classical
  let f := Finset.univ.filter fun i => I.hi i = 1
  let cmp := fun i j => decide (I.y i ≤ I.y j)
  let s := f.toList.mergeSort cmp
  have perm : s.Perm f.toList := List.mergeSort_perm _ _
  have nd := perm.nodup_iff.mpr f.nodup_toList
  have mem : ∀ i, i ∈ s ↔ I.hi i = 1 := fun i => by rw [perm.mem_iff]; simp [f]
  have ok : I.ordered s := by
    have a : ∀ i j k, cmp i j = true → cmp j k = true → cmp i k = true := by
      simp only [cmp,decide_eq_true_eq]
      exact fun _ _ _ => le_trans
    have b : ∀ i j, (cmp i j || cmp j i) = true := by
      simp only [cmp,Bool.or_eq_true,decide_eq_true_eq]
      exact fun _ _ => le_total _ _
    simpa [ordered,s,cmp] using List.pairwise_mergeSort a b f.toList
  obtain ⟨w,hw,vis⟩ := I.scan (Finset.univ \ s.toFinset) s ok (by simp)
  refine ⟨s,w,nd,mem,hw,?_,?_⟩
  · have b := Finset.card_le_univ s.toFinset
    rw [Fintype.card_fin,List.toFinset_card_of_nodup nd] at b
    simp only [initial,List.length_append,List.length_map,hw.len,path_len,
      Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ,Fintype.card_fin,
      List.toFinset_card_of_nodup nd]
    omega
  · intro x hx
    apply I.visited_mono (vis x ⟨fun i hi => hx.trans_eq ((mem i).mp hi).symm,?_⟩)
    · simp [initial]
    · intro i _
      by_cases h : i ∈ s <;> simp [h]

end Intervals
end MelissenBridge.Sweep
