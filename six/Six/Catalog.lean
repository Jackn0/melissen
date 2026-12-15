import Six.Graph
namespace MelissenBridge.Graphs
open Malfatti Coding

inductive Book where
  | single (g : Graph)
  | join (pivot : ℕ) (l r : Book)

def Book.done (p : Graph → Prop) : Book → Prop
  | .single g => p g
  | .join _ l r => l.done p ∧ r.done p

def Book.read (id : ℕ) : Book → Graph
  | .single g => g
  | .join pivot l r => if id < pivot then l.read id else r.read id

variable {n : ℕ} {T : Triangle} {B : ℝ} {c : Book}

theorem Book.take {p : Graph → Prop} (h : c.done p) (id : ℕ) : p (c.read id) := by
  induction c with
  | single g => exact h
  | join i l r il ir =>
    rw [Book.read]
    rw [Book.done] at h
    split
    · exact il h.1
    · exact ir h.2

theorem Book.pair {l r : Book} (pivot : ℕ) {p : Graph → Prop}
    (a : l.done p) (b : r.done p) : (Book.join pivot l r).done p := ⟨a,b⟩

inductive Guide where
  | hint (id : ℕ) (p : Perm)
  | node (l r : Guide)

def follows (n : ℕ) (c : Book) : Guide → Tree → Bool
  | .hint id p, .leaf s =>
      (s.k == n) && s.row.isEmpty && matchGraph n s.seen p (c.read id)
  | .node a b, .join _ l r => follows n c a l && follows n c b r
  | _, _ => false

theorem reduce_guide (hn : n ≤ 13) (sol : c.done (Solved n T B))
    {g : Guide} {b : Tree} (ok : follows n c g b = true) :
    b.every (Safe n (Target n T B)) := by
  induction g generalizing b with
  | hint id p =>
    cases b with
    | join => contradiction
    | leaf s =>
      obtain ⟨k,r,m⟩ := s
      simp only [follows,Bool.and_eq_true,beq_iff_eq,List.isEmpty_iff] at ok
      obtain ⟨⟨rfl,rfl⟩,ok⟩ := ok
      exact Safe.leaf (match_upper hn ok (Book.take sol id))
  | node g h il ir =>
    cases b with
    | leaf => contradiction
    | join _ l r =>
      simp only [follows,Bool.and_eq_true] at ok
      exact ⟨il ok.1,ir ok.2⟩

theorem classify {P : Packing T n} (hn : n ≤ 13) (O : P.RigidOptimal)
    (all : ∀ m, Reachable n ⟨n,[],m⟩ → Target n T B m) : P.area ≤ B := by
  obtain ⟨m,f,r,h⟩ := optimal_reaches hn O
  exact all m r P O f h

end MelissenBridge.Graphs
