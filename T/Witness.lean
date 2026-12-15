import T.Exclude

namespace MelissenBridge.Exclude
open Malfatti Coding Graphs Polygon Tour

/-- A blocked terminal costs 20 bits. The other records use 80 bits,
with an index into the book of independently checked supergraphs. -/
def reject (n m a : ℕ) :=
  blocked n m (cut a 1) (cut a 2) (cut a 3) (cut a 4) (cut a 0)

def normal (n m a : ℕ) (book : Book) :=
  maps n m (Nat.shiftRight a 28) (fetch (Nat.mod (Nat.shiftRight a 4) 16777216) book)

def scan (n : ℕ) (book : Book) : List ℕ → ℕ → Bool
  | [], _ => true
  | m::l, a =>
    if Nat.ble (cut a 0) 3 then reject n m a && scan n book l (Nat.shiftRight a 20)
    else normal n m a book && scan n book l (Nat.shiftRight a 80)

def test (n : ℕ) (book : Book) (a k : ℕ) (z : Front) :=
  match expand n k z with
  | none => false
  | some l => scan n book l a

variable {n k a : ℕ} {T : Triangle} {B : ℝ} {book : Book} {z : Front}

lemma scanned (hn : n ≤ 13) (sol : book.done (Solved n T B)) {l : List ℕ}
    (ok : scan n book l a = true) : ∀ m ∈ l, Reduced n T B m := by
  induction l generalizing a with
  | nil => simp
  | cons m l ih =>
    rw [List.forall_mem_cons]
    rw [scan] at ok
    split at ok
    · rw [Bool.and_eq_true] at ok
      exact ⟨fun p => (blocked_sound hn p ok.1).elim,ih ok.2⟩
    · rw [Bool.and_eq_true] at ok
      exact ⟨fun _ => approved hn (fetch_ok sol _) ok.1,ih ok.2⟩

theorem safe (hn : n ≤ 13) (sol : book.done (Solved n T B))
    (ok : test n book a k z = true) : Safe n (Reduced n T B) z := by
  unfold test at ok
  split at ok
  · contradiction
  next l h => exact Tour.sound h (scanned hn sol ok)

end MelissenBridge.Exclude
