import T.Front

namespace MelissenBridge.Polygon
open Malfatti Coding Graphs

def covered (n m : ℕ) (p : Perm) (g : Graph) :=
  p.isPerm (List.range n) &&
  g.all (fun e => decide (e.1 < e.2 ∧ 3 ≤ e.2 ∧ e.2 < n+3)) &&
  ((m &&& renamed p g) == m)

variable {n m : ℕ} {T : Triangle} {B : ℝ} {p : Perm} {g : Graph} {c : Book}

theorem covers (hn : n ≤ 13) (ok : covered n m p g = true)
    (s : Solved n T B g) : Target n T B m := by
  simp only [covered,Bool.and_eq_true,beq_iff_eq] at ok
  have eq : matchGraph n (renamed p g) p g = true := by
    simp only [matchGraph,Bool.and_eq_true,beq_iff_eq]
    exact ⟨ok.1,trivial⟩
  intro P O f h
  refine match_upper hn eq s P O f ?_
  intro e mem
  have v := h e mem
  conv_lhs at v => rw [← ok.2]
  rw [Nat.testBit_and,Bool.and_eq_true] at v
  exact v.2

/-- Every hint may name a strict supergraph. Entries need not be ordered
correctly; acceptance rechecks the actual edges and the permutation. -/
inductive MapTo where
  | hint (i : ℕ) (p : Perm)
  | pivot (m : ℕ) (a b : MapTo)

def uses (n : ℕ) (c : Book) (m : ℕ) : MapTo → Bool
  | .hint i p => covered n m p (c.read i)
  | .pivot t a b => if m < t then uses n c m a else uses n c m b

theorem uses_sound (hn : n ≤ 13) (sol : c.done (Solved n T B)) {h : MapTo}
    (ok : uses n c m h = true) : Target n T B m := by
  induction h with
  | hint i p => exact covers hn ok (Book.take sol i)
  | pivot t a b ia ib =>
    rw [uses] at ok
    split at ok
    · exact ia ok
    · exact ib ok

def allBelow (n : ℕ) (f : Front → Bool) : ℕ → Front → Bool
  | 0, z => f z
  | k+1, z => if terminal n z then f z else (next n z).all (allBelow n f k)

lemma extendsBelow {target : ℕ → Prop} {f : Front → Bool} (good : ∀ x, f x = true → Safe n target x)
    {k : ℕ} {z : Front} (ok : allBelow n f k z = true) : Safe n target z := by
  induction k generalizing z with
  | zero => exact good _ ok
  | succ k ih =>
    rw [allBelow] at ok
    split at ok
    · exact good _ ok
    next h => exact step (fun e => (h e).elim) (fun c m => ih (List.all_eq_true.mp ok c m))

def verify (n : ℕ) (c : Book) (h : MapTo) (k : ℕ) (z : Front) :=
  allBelow n (fun x => terminal n x && uses n c x.seen h) k z

theorem verified (hn : n ≤ 13) (sol : c.done (Solved n T B)) {h : MapTo} {k : ℕ} {z : Front}
    (ok : verify n c h k z = true) : Safe n (Target n T B) z := by
  refine extendsBelow ?_ ok
  intro x e
  obtain ⟨k,q,m⟩ := x
  simp only [terminal,Bool.and_eq_true,beq_iff_eq,List.isEmpty_iff] at e
  obtain ⟨⟨rfl,rfl⟩,u⟩ := e
  exact step (fun _ => uses_sound hn sol u) (by simp [next])

inductive Lookup where
  | leaf (z : Front)
  | pivot (m : ℕ) (a b : Lookup)

def invariant (q : Front → Prop) : Lookup → Prop
  | .leaf z => q z
  | .pivot _ a b => invariant q a ∧ invariant q b

def find (z : Front) : Lookup → Bool
  | .leaf x => decide (z = x)
  | .pivot t a b => if t == 0 then find z a || find z b
      else if z.seen < t then find z a else find z b

lemma available {t : Lookup} {q : Front → Prop} (ok : invariant q t) :
    ∀ z, find z t = true → q z := by
  intro z mem
  induction t with
  | leaf x =>
    have e : z = x := of_decide_eq_true mem
    subst x;exact ok
  | pivot m a b ia ib =>
    rw [find] at mem
    rw [invariant] at ok
    split at mem
    · rw [Bool.or_eq_true] at mem
      exact mem.elim (ia ok.1) (ib ok.2)
    · split at mem
      · exact ia ok.1 mem
      · exact ib ok.2 mem

theorem outer {q : ℕ → Prop} {t : Lookup} {k : ℕ} {z : Front}
    (cert : invariant (Safe n q) t) (ok : allBelow n (fun x => find x t) k z = true) :
    Safe n q z := extendsBelow (available cert) ok

theorem meet {q : Front → Prop} {a b : Lookup} (m : ℕ)
    (l : invariant q a) (r : invariant q b) : invariant q (.pivot m a b) := ⟨l,r⟩

end MelissenBridge.Polygon
