import Six.Reverse

/-! The exhaustive finite calculation uses only Nat operations and Lists.
Digits 0, 1, 2 are the walls. Discs have digits 3, ..., n+2 in order
of first appearance. A slot is a bit at index 16*max + min. -/

namespace MelissenBridge.Coding
open Sweep Malfatti
variable {n : ℕ} {T : Triangle} {P : Packing T n}

abbrev Naming (n : ℕ) := Equiv.Perm (Fin n)
def num (f : Naming n) (i : Fin n) := (f i).val + 3
def ix (a b : ℕ) := 16 * max a b + min a b
def tag (f : Naming n) : Slot n → ℕ
  | none => ix 2 1
  | some (.inl (i,k)) => ix (num f i) k.val
  | some (.inr (i,j)) => ix (num f i) (num f j)

lemma ix_symm (a b : ℕ) : ix a b = ix b a := by simp [ix,max_comm,min_comm]

lemma tag_pair (f : Naming n) (i j : Fin n) :
    tag f (pair i j) = ix (num f i) (num f j) := by
  rcases le_total i j with e|e
  · simp [pair,tag,min_eq_left e,max_eq_right e]
  · simp [pair,tag,min_eq_right e,max_eq_left e,ix_symm (num f j) (num f i)]

lemma tag_link (f : Naming n) (l r : Option (Fin n)) :
    tag f (link l r) =
      ix ((l.map (num f)).getD 2) ((r.map (num f)).getD 1) := by
  cases l <;> cases r
  · rfl
  · exact ix_symm _ _
  · rfl
  · exact tag_pair _ _ _

lemma num_inj (f : Naming n) : Function.Injective (num f) := by
  intro i j h
  apply f.injective
  exact Fin.ext (Nat.add_right_cancel h)

lemma ix_inj {a b c d : ℕ} (ha : a < 16) (hb : b < 16) (hc : c < 16) (hd : d < 16)
    (h : ix a b = ix c d) : a = c ∧ b = d ∨ a = d ∧ b = c := by
  unfold ix at h
  omega

lemma bounded (f : Naming n) (hn : n ≤ 13) (i : Fin n) : num f i < 16 := by
  unfold num; omega

lemma num_ge (f : Naming n) (i : Fin n) : 3 ≤ num f i := Nat.le_add_left _ _

lemma sep1 (f : Naming n) (i : Fin n) (k : Fin 3) :
    ix 2 1 ≠ ix (num f i) k.val := by
  unfold ix num
  omega

lemma sep2 (f : Naming n) (i j : Fin n) : ix 2 1 ≠ ix (num f i) (num f j) := by
  unfold ix num
  omega

lemma sep3 (f : Naming n) (hn : n ≤ 13) (i : Fin n) (k : Fin 3) (a b : Fin n) :
    ix (num f i) k.val ≠ ix (num f a) (num f b) := by
  intro h
  have e := ix_inj (bounded f hn i) (by omega) (bounded f hn a) (bounded f hn b) h
  have := num_ge f a
  have := num_ge f b
  omega

lemma unique (f : Naming n) (hn : n ≤ 13) : Set.InjOn (tag f) (edges P : Set (Slot n)) := by
  rintro (_|⟨⟨i,k⟩|⟨i,j⟩⟩) hi (_|⟨⟨a,s⟩|⟨a,b⟩⟩) hj h
  · rfl
  · exact (sep1 f _ _ h).elim
  · exact (sep2 f _ _ h).elim
  · exact (sep1 f _ _ h.symm).elim
  · change ix (num f i) k.val = ix (num f a) s.val at h
    rcases ix_inj (bounded f hn _) (by omega) (bounded f hn _) (by omega) h with e|e
    · rw [num_inj f e.1,Fin.ext e.2]
    · have := num_ge f i; omega
  · exact (sep3 f hn _ _ _ _ h).elim
  · exact (sep2 f _ _ h.symm).elim
  · exact (sep3 f hn _ _ _ _ h.symm).elim
  · have lt := (mem_disc.mp hi).1
    have gt := (mem_disc.mp hj).1
    change ix (num f i) (num f j) = ix (num f a) (num f b) at h
    rcases ix_inj (bounded f hn _) (bounded f hn _) (bounded f hn _) (bounded f hn _) h with e|e
    · rw [num_inj f e.1,num_inj f e.2]
    · have := num_inj f e.1
      have := num_inj f e.2
      omega

def mask (f : Naming n) : List (Slot n) → ℕ
  | [] => 0
  | a::l => 2 ^ tag f a ||| mask f l

lemma in_mask (f : Naming n) (l : List (Slot n)) (z : ℕ) :
    (mask f l).testBit z = true ↔ z ∈ l.map (tag f) := by
  induction l with
  | nil => simp [mask]
  | cons a l ih => simp only [mask,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,
      decide_eq_true_eq,ih,List.map_cons,List.mem_cons]; grind

lemma mask_append (f : Naming n) (l k : List (Slot n)) :
    mask f (l++k) = mask f l ||| mask f k := by
  induction l with
  | nil => simp [mask]
  | cons a l ih => simp [mask,ih,Nat.or_assoc]

lemma unused (f : Naming n) (hn : n ≤ 13) {l w : List (Slot n)} {a : Slot n}
    (nd : (l++a::w).Nodup) (eq : edges P = (l++a::w).toFinset) :
    (mask f l).testBit (tag f a) = false := by
  by_contra! h
  obtain ⟨b,hb,e⟩ := List.mem_map.mp ((in_mask _ _ _).mp (by simpa using h))
  have same := unique (P:=P) f hn (x₁:=b) (x₂:=a)
    (by simp [eq,hb]) (by simp [eq]) e
  exact (List.nodup_append.mp nd).2.2 b hb a (.head _) same

end MelissenBridge.Coding
