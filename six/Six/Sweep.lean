import Six.Projection
import Mathlib.Data.List.Sort
import Mathlib.Data.Finset.Sort

/-! Sweeping a line parallel to side 0 through an arbitrary packing.
A trace lists possible contacts without reference to an embedding theorem.
A slot denotes a disc and side, a sorted pair of disc indices, or the single
sentinel for adjacency of the two non-base sides. -/
namespace MelissenBridge.Sweep
open Malfatti
variable {n : ℕ}

abbrev Slot (n : ℕ) := Option ((Fin n × Fin 3) ⊕ (Fin n × Fin n))
abbrev Row (n : ℕ) := List (Fin n)

def wall (i : Fin n) (k : Fin 3) : Slot n := some (.inl (i,k))
def pair (i j : Fin n) : Slot n := some (.inr (min i j,max i j))
lemma pair_comm (i j : Fin n) : pair i j = pair j i := by simp [pair,min_comm,max_comm]

def link : Option (Fin n) → Option (Fin n) → Slot n
  | none, none => none
  | none, some j => wall j 2
  | some i, none => wall i 1
  | some i, some j => pair i j

def path (l : Option (Fin n)) : Row n → List (Slot n)
  | [] => [link l none]
  | j::s => link l (some j) :: path (some j) s

def initial (s : Row n) := s.map (fun i => wall i 0) ++ path none s

def enter (p q : Row n) (i : Fin n) :=
  [link p.getLast? (some i),link (some i) q.head?]
def leave (p q : Row n) := [link p.getLast? q.head?]

inductive Trace : Finset (Fin n) → Row n → List (Slot n) → Prop
  | finish : Trace ∅ [] []
  | add {u : Finset (Fin n)} {p q : Row n} {i : Fin n} {w : List (Slot n)}
      (fresh : i ∉ u) (next : Trace u (p ++ i::q) w) :
      Trace (insert i u) (p ++ q) (enter p q i ++ w)
  | drop {u : Finset (Fin n)} {p q : Row n} {i : Fin n} {w : List (Slot n)}
      (next : Trace u (p ++ q) w) :
      Trace u (p ++ i::q) (leave p q ++ w)

lemma path_len (l : Option (Fin n)) (s : Row n) : (path l s).length = s.length + 1 := by
  induction s generalizing l with
  | nil => rfl
  | cons i r ih => simp [path,ih]

lemma Trace.len {s : Row n} {u : Finset (Fin n)} {w : List (Slot n)}
    (h : Trace u s w) : w.length = 3*u.card + s.length := by
  induction h with
  | finish => simp
  | add fresh _ ih =>
    simp only [List.length_append,List.length_cons] at ih
    simp [enter,Finset.card_insert_of_notMem fresh,ih]
    omega
  | drop _ ih => simp [leave,ih]; omega

private lemma suffix_change (l l' : Option (Fin n)) (q : Row n)
    (e : Slot n) (h : e ∈ path l q) :
    e = link l q.head? ∨ e ∈ path l' q := by
  cases q <;> simp [path] at h ⊢ <;> grind

lemma add_path (p q : Row n) (i : Fin n) (e : Slot n)
    (h : e ∈ path none (p ++ i::q)) : e ∈ path none (p ++ q) ∨ e ∈ enter p q i := by
  suffices g : ∀ l : Option (Fin n), e ∈ path l (p ++ i::q) →
      e ∈ path l (p ++ q) ∨ e = link (p.getLast?.or l) (some i) ∨
      e = link (some i) q.head? by
    simpa [enter] using g none h
  clear h
  induction p with
  | nil =>
    intro l h'
    simp [path] at h' ⊢
    rcases h' with h'|h'
    · exact .inr (.inl h')
    · rcases suffix_change _ l q e h' with h'|h'
      · exact .inr (.inr h')
      · exact .inl h'
  | cons j p ih =>
    intro l h'
    simp only [List.cons_append,path,List.mem_cons] at h' ⊢
    rcases h' with h'|h'
    · exact .inl (.inl h')
    have r := ih (some j) h'
    have eq : (j::p).getLast?.or l = p.getLast?.or (some j) := by
      rw [show (j::p) = [j]++p by rfl,List.getLast?_append]
      cases p.getLast? <;> rfl
    rw [eq]
    exact r.imp_left Or.inr

lemma drop_path (p q : Row n) (i : Fin n) (e : Slot n)
    (h : e ∈ path none (p ++ q)) : e ∈ path none (p ++ i::q) ∨ e ∈ leave p q := by
  suffices g : ∀ l : Option (Fin n), e ∈ path l (p ++ q) →
      e ∈ path l (p ++ i::q) ∨ e = link (p.getLast?.or l) q.head? by
    simpa [leave] using g none h
  clear h
  induction p with
  | nil =>
    intro l h'
    simp [path]
    rcases suffix_change _ (some i) q e h' with h'|h'
    · exact .inr h'
    · exact .inl (.inr h')
  | cons j p ih =>
    intro l h'
    simp only [List.cons_append,path,List.mem_cons] at h' ⊢
    rcases h' with h'|h'
    · exact .inl (.inl h')
    have eq : (j::p).getLast?.or l = p.getLast?.or (some j) := by
      rw [show (j::p) = [j]++p by rfl,List.getLast?_append]
      cases p.getLast? <;> rfl
    rw [eq]
    exact (ih (some j) h').imp_left Or.inr

lemma insert_ordered (y : Fin n → ℝ) (i : Fin n) {s : Row n}
    (h : s.Pairwise fun j k => y j ≤ y k) :
    ∃ p q : Row n, s = p ++ q ∧ (p ++ i::q).Pairwise fun j k => y j ≤ y k := by
  induction s with
  | nil => exact ⟨[],[],rfl,by simp⟩
  | cons a s ih =>
    obtain ⟨ge,tl⟩ := List.pairwise_cons.mp h
    rcases le_total (y i) (y a) with l | l
    · refine ⟨[],a::s,rfl,List.pairwise_cons.mpr ⟨?_,h⟩⟩
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact l
      · exact l.trans (ge b hb)
    · obtain ⟨p,q,rfl,r⟩ := ih tl
      refine ⟨a::p,q,rfl,List.pairwise_cons.mpr ⟨?_,r⟩⟩
      intro b hb
      change b ∈ p ++ i::q at hb
      simp only [List.mem_append,List.mem_cons] at hb
      rcases hb with hb|rfl|hb
      · exact ge b (List.mem_append_left _ hb)
      · exact l
      · exact ge b (List.mem_append_right _ hb)

end MelissenBridge.Sweep
