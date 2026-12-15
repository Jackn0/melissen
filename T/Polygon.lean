import Six.Reach

/-! A rooted polygon grammar. The variable f encodes unoriented edges.
A Region counts precisely the edges added to an input boundary path,
including the new root, and records the multiset of interior vertices. -/
namespace MelissenBridge.Polygon
variable {V E : Type} {f : V → V → E}

def tailAt (a : V) (p : List V) := p.getLast?.getD a
def headAt (b : V) (q : List V) := q.head?.getD b

lemma tailCat (a i : V) (p q : List V) : tailAt a (p++i::q) = tailAt i q := by
  cases q <;> simp [tailAt,List.getLast?_append,List.getLast?_cons]
lemma headCat (b i : V) (p q : List V) : headAt b (p++i::q) = headAt i p := by
  cases p <;> rfl

/-- Trace in which the root edge is always exposed first. -/
inductive Region (f : V → V → E) : V → V → List V → Multiset V → Multiset E → Prop
  | empty {a b} : Region f a b [] 0 0
  | split {a i b p q u v s t}
      (l : Region f a i p u s) (r : Region f i b q v t) :
      Region f a b (p++i::q) (u+v) ({f a b}+(s+t))
  | unveil {a b i p u s} (nonempty : p ≠ [])
      (inside : Region f a i (p++[b]) u s) :
      Region f a b p ({i}+u) ({f a b}+({f i b}+s))

variable {a b i : V} {p q r l : List V} {u v : Multiset V} {s t : Multiset E}

lemma rooted (h : Region f a b p u s) (ne : p ≠ []) : f a b ∈ s := by
  cases h with
  | empty => contradiction
  | split => simp
  | unveil => simp

lemma no_inside (h : Region f a b [] u s) : u = 0 ∧ s = 0 := by
  generalize eq : ([] : List V) = p at h
  cases h with
  | empty => exact ⟨rfl,rfl⟩
  | split => simp at eq
  | unveil ne _ => exact (ne eq.symm).elim

theorem splice_aux (reg : Region f a b l u s) (eq : l = p++q)
    (sub : Region f (tailAt a p) (headAt b q) r v t) :
    Region f a b (p++r++q) (u+v) (s+t) := by
  induction reg generalizing p q with
  | empty =>
    obtain ⟨rfl,rfl⟩ := List.append_eq_nil_iff.mp eq.symm
    simp only [List.nil_append,List.append_nil,zero_add]
    exact sub
  | @split a i b x y k m g w L R il ir =>
    rcases List.append_eq_append_iff.mp eq with ⟨z,ez,ez'⟩|⟨z,ez,ez'⟩
    · cases z with
      | nil =>
        simp only [List.append_nil,List.nil_append] at ez ez'
        subst p q
        have j := il (p:=x) (q:=[]) (by simp) (by simpa [headAt] using sub)
        simp only [List.append_nil] at j
        convert Region.split j R using 1 <;> ac_rfl
      | cons j z =>
        obtain ⟨rfl,rfl⟩ := List.cons.inj ez'
        subst p
        rw [tailCat] at sub
        have w' := ir rfl sub
        convert Region.split L w' using 1
        · simp [List.append_assoc]
        · ac_rfl
        · ac_rfl
    · subst x q
      rw [headCat] at sub
      have j := il rfl sub
      convert Region.split j R using 1
      · simp [List.append_assoc]
      · ac_rfl
      · ac_rfl
  | @unveil a b i x k g ne H ih =>
    subst x
    have sep : p++r++q ≠ [] := by simp at ne ⊢;tauto
    have h := ih (p:=p) (q:=q++[b]) (by simp) (by rw [headCat]; exact sub)
    rw [← List.append_assoc (p++r) q] at h
    convert Region.unveil sep h using 1 <;> ac_rfl

lemma splice (reg : Region f a b (p++q) u s)
    (sub : Region f (tailAt a p) (headAt b q) r v t) :
    Region f a b (p++r++q) (u+v) (s+t) := splice_aux reg rfl sub

lemma ear (f : V → V → E) (a i b : V) :
    Region f a b [i] 0 {f a b} := by
  simpa using (Region.split (p:=[]) (q:=[]) (f:=f) (a:=a) (i:=i) (b:=b) .empty .empty)

lemma expose (reg : Region f a b (p++q) u s) (j : V) :
    Region f a b (p++j::q) u ({f (tailAt a p) (headAt b q)}+s) := by
  have e := splice reg (ear _ _ j _)
  simpa only [List.append_assoc,List.singleton_append,add_zero,add_comm s] using e

end MelissenBridge.Polygon
