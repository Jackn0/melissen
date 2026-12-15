import Six.Cost

/-! The certificate carries no assumed list of valid regions. Recursing on
its syntax constructs the two children of the current closed rectangle. -/

namespace MelissenBridge.Cells
open Malfatti Model Graphs

inductive Cert where
  | empty
  | leaf (q : Budget) (l : List Tile)
  | wide (a b : Cert)
  | high (a b : Cert)

def check (n : ℕ) (g : Graph) : Rect → Cert → Bool
  | r, .empty => outside r
  | r, .leaf q l =>
      (l.length == n) && (q.a+q.b+q.c+q.k+1 == n) &&
      corners r (jet r q) l && g.all (edge r l)
  | r, .wide a b => check n g (left r) a && check n g (right r) b
  | r, .high a b => check n g (bottom r) a && check n g (top r) b

variable {n : ℕ} {T : Triangle} {r : Rect} {g : Graph} {c : Cert}

theorem sound (size : n ≤ 6) (o : Sorted T) (h : Here r T)
    (ok : check n g r c = true) : Solved n T (goal T n) g := by
  induction c generalizing r with
  | empty => exact (outside_false o h ok).elim
  | leaf q l =>
    simp only [check,Bool.and_eq_true,beq_iff_eq] at ok
    obtain ⟨⟨⟨len,total⟩,cost⟩,hit⟩ := ok
    obtain ⟨u,v,p⟩ := parameters h
    exact ⟨l.map (render u v),by simpa using len,cost_bound p h size total cost,valid p hit⟩
  | wide a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitX h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)
  | high a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitY h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)

theorem entry (size : n ≤ 6) (o : Sorted T) (ok : check n g domain c = true) :
    (Book.single g).done (Solved n T (goal T n)) := sound size o (start o) ok

end MelissenBridge.Cells
