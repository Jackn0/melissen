import Independent.Statement
import Six.Result

/-! Cross-check the chronological, indexed statement against the list
formulation. Both directions are proved, including equality of total areas. -/
set_option maxHeartbeats 800000
namespace IndexedPacking
open MelissenBridge.PlaneProblem
variable {A B C : Point} {n : ℕ} {l : List MelissenBridge.PlaneProblem.Circle}

def sequential (A B C : Point) (l : List MelissenBridge.PlaneProblem.Circle) : Prop :=
  ∀ i : ℕ, ∀ h : i < l.length, Biggest A B C (l.take i).reverse l[i]

lemma append_seq {D : MelissenBridge.PlaneProblem.Circle} :
    sequential A B C (l ++ [D]) ↔ sequential A B C l ∧ Biggest A B C l.reverse D := by
  constructor
  · intro h
    constructor
    · intro i hi
      have e := h i (by simp;omega)
      rwa [List.take_append_of_le_length hi.le,List.getElem_append_left hi] at e
    · have e := h l.length (by simp)
      rw [List.take_append_of_le_length (le_refl _),List.getElem_append_right (le_refl _)] at e
      simpa using e
  · rintro ⟨h,best⟩ i hi
    rcases lt_or_ge i l.length with lt|le
    · rw [List.take_append_of_le_length lt.le,List.getElem_append_left lt]
      exact h _ _
    · have eq : i = l.length := by simp at hi; omega
      subst i
      rw [List.take_append_of_le_length (le_refl _),List.getElem_append_right (le_refl _)]
      simpa using best

theorem list_equivalence : Greedy A B C l ↔ sequential A B C l.reverse := by
  induction l with
  | nil => exact ⟨fun _ i h => (Nat.not_lt_zero i h).elim, fun _ => .empty⟩
  | cons d l ih =>
    rw [List.reverse_cons,append_seq,List.reverse_reverse]
    constructor
    · intro h
      cases h with | step w b => exact ⟨ih.mp w,b⟩
    · exact fun h => .step (ih.mpr h.1) h.2

def chronological (c : Fin n → Point) (r : Fin n → ℝ) :=
  List.ofFn (fun i => MelissenBridge.PlaneProblem.Circle.mk (c i) (r i))

lemma prev_iff {D : MelissenBridge.PlaneProblem.Circle} (i : Fin n) (c : Fin n → Point) (r : Fin n → ℝ) :
    (∀ E ∈ ((chronological c r).take i.val).reverse, Apart D E) ↔
    ∀ j : Fin n, j < i → Apart D ⟨c j,r j⟩ := by
  constructor
  · intro h j lt
    apply h
    rw [List.mem_reverse,List.mem_take_iff_getElem]
    refine ⟨j.val,lt_min (show j.val < i.val from lt)
      (by simp [chronological]),?_⟩
    simp [chronological]
  · intro h E he
    rw [List.mem_reverse,List.mem_take_iff_getElem] at he
    obtain ⟨j,hj,rfl⟩ := he
    have lt := (lt_min_iff.mp hj).1
    simp only [chronological,List.getElem_ofFn]
    exact h ⟨j,lt.trans i.isLt⟩ lt

theorem indexed_equivalence (c : Fin n → Point) (r : Fin n → ℝ) :
    Rule A B C c r ↔ Greedy A B C (chronological c r).reverse := by
  rw [list_equivalence,List.reverse_reverse]
  constructor
  · rintro ⟨⟨nn,ins,sep⟩,mx⟩ i hi
    let a : Fin n := ⟨i,by simpa [chronological] using hi⟩
    have e : (chronological c r)[i] = ⟨c a,r a⟩ := by simp [chronological,a]
    rw [e]
    refine ⟨⟨nn a,ins a,(prev_iff (D:=⟨c a,r a⟩) a c r).mpr (fun j lt => sep a j lt.ne')⟩,?_⟩
    rintro ⟨x,s⟩ ⟨hs,incl,ds⟩
    exact mx a x s hs incl ((prev_iff (D:=⟨x,s⟩) a c r).mp ds)
  · intro seq
    have h (i : Fin n) : Biggest A B C ((chronological c r).take i.val).reverse ⟨c i,r i⟩ := by
      have g := seq i.val (by simp [chronological])
      simpa [chronological] using g
    have earlier (i : Fin n) := (prev_iff (D:=⟨c i,r i⟩) i c r).mp (h i).1.2.2
    refine ⟨⟨fun i => (h i).1.1,fun i => (h i).1.2.1,?_⟩,?_⟩
    · intro i j ne
      rcases lt_or_gt_of_ne ne with lt|lt
      · exact Disjoint.symm (earlier j i lt)
      · exact earlier i j lt
    · intro i x s hs ins sep
      exact (h i).2 ⟨x,s⟩ ⟨hs,ins,(prev_iff (D:=⟨x,s⟩) i c r).mpr sep⟩

lemma indexed_total (c : Fin n → Point) (r : Fin n → ℝ) :
    total (chronological c r).reverse = ∑ i, Real.pi * r i ^ 2 := by
  rw [total,List.map_reverse,List.sum_reverse,chronological,List.map_ofFn,List.sum_ofFn]
  rfl

/-- An independent, Mathlib-only formulation of the result. -/
theorem checked : TheoremThroughSix := by
  intro A B C h n lo hi
  constructor
  · obtain ⟨l,len,w⟩ := exists_run h hi
    subst n
    have a : ∃ (c : Fin l.reverse.length → Point) (r : Fin l.reverse.length → ℝ), Rule A B C c r := by
      let c := fun i => (l.reverse.get i).centre
      let r := fun i => (l.reverse.get i).r
      refine ⟨c,r,(indexed_equivalence c r).mpr ?_⟩
      have e : chronological c r = l.reverse := List.ofFn_get _
      rwa [e,List.reverse_reverse]
    rwa [List.length_reverse] at a
  · rintro c r rule d s ⟨nn,inc,sep⟩
    rw [← indexed_total c r]
    exact comparison h ((indexed_equivalence c r).mp rule) lo hi
      (by simp [chronological]) d s nn inc sep

end IndexedPacking
