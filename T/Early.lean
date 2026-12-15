import T.Forced

namespace MelissenBridge.Early
open Malfatti Coding Graphs Polygon Tour Exclude

def done (n : ℕ) (z : Front) := z.todo.isEmpty && Nat.beq z.k n

def finish (n : ℕ) : ℕ → Front → Option (List ℕ)
  | 0,z => if done n z then some [z.seen] else none
  | k+1,z =>
    if done n z then some [z.seen] else
      glue ((Early.run n z).map (finish n k))

def descend (n : ℕ) : ℕ → Front → List Front
  | 0,z => [z]
  | k+1,z =>
    if done n z then [z] else (Early.run n z).flatMap (descend n k)

def short (n : ℕ) (book : Book) (a d : ℕ) (z : Front) :=
  match finish n d z with
  | none => false
  | some l => scan n book l a

/-- Every remaining task supplies a mandatory edge before either kind of step.
The numerical cursor after a successful block is arbitrary. Truncating or
inserting records still requires a verified result for each pending state. -/
def packet (n : ℕ) (book : Book) (d : ℕ) : List Front → ℕ → Bool
  | [], _ => true
  | z::l, a =>
    if Nat.ble (Nat.mod a 16) 3 then
      reject n (Nat.lor z.seen (forced z.todo)) a &&
      packet n book d l (Nat.shiftRight a 20)
    else
      short n book (Nat.shiftRight a 16) d z &&
      packet n book d l (Nat.shiftRight (Nat.shiftRight a 16)
        (Nat.mul 20 (Nat.mod (Nat.shiftRight a 4) 4096)))

def test (n : ℕ) (book : Book) (a k d : ℕ) (z : Front) :=
  packet n book d (descend n k z) a

variable {n a k d : ℕ} {T : Triangle} {B : ℝ} {z : Front} {book : Book}

lemma done_eq (n : ℕ) (z : Front) : done n z = terminal n z := by
  unfold done terminal
  rw [Bool.and_comm]
  apply Bool.eq_iff_iff.mpr
  simp [Nat.beq_eq]

lemma equal (n k : ℕ) : finish n k = expand n k := by
  induction k with
  | zero => funext z;rw [finish,expand,done_eq]
  | succ k ih => funext z;rw [finish,expand,done_eq,run_eq,ih]

lemma extend {target : ℕ → Prop} (good : ∀ u ∈ descend n k z, Safe n target u) :
    Safe n target z := by
  induction k generalizing z with
  | zero => exact good z (List.mem_cons_self ..)
  | succ k ih =>
    rw [descend,done_eq,run_eq] at good
    split at good
    · exact good z (List.mem_cons_self ..)
    next h =>
      refine Polygon.step (fun e => (h e).elim) ?_
      exact fun c hc => ih fun y hy => good y (List.mem_flatMap.mpr ⟨c,hc,hy⟩)

theorem safe (hn : n ≤ 13) (sol : book.done (Solved n T B))
    (ok : Early.test n book a k d z = true) : Safe n (Reduced n T B) z := by
  refine extend (k:=k) ?_
  rw [Early.test] at ok
  generalize descend n k z = l at ok ⊢
  induction l generalizing a with
  | nil => simp
  | cons c l ih =>
    rw [List.forall_mem_cons]
    rw [packet] at ok
    split at ok <;> rw [Bool.and_eq_true] at ok
    · exact ⟨discard hn ok.1,ih ok.2⟩
    · have u := ok.1
      rw [short,equal] at u
      exact ⟨Exclude.safe hn sol u,ih ok.2⟩

end MelissenBridge.Early
