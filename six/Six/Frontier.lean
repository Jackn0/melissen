import Six.Reach
/-! Verification of the finite-state search. No assumptions about generation,
hash collisions, order of the search keys, or planarity are necessary. -/
namespace MelissenBridge.Coding
variable {n : ℕ} {target : ℕ → Prop}

inductive Safe (n : ℕ) (target : ℕ → Prop) : State → Prop
  | leaf {m : ℕ} (h : target m) : Safe n target ⟨n,[],m⟩
  | branch {s : State} (ne : s.k ≠ n ∨ s.row ≠ [])
      (all : ∀ c ∈ children n s, Safe n target c) : Safe n target s

theorem Safe.descend {s c : State} (h : Safe n target s) (hc : c ∈ children n s) :
    Safe n target c := by
  cases h with
  | leaf => simp [children,removals] at hc
  | branch _ a => exact a c hc

theorem Safe.finish {m : ℕ} (h : Safe n target ⟨n,[],m⟩) : target m := by
  cases h with
  | leaf t => exact t
  | branch ne _ => simp at ne

theorem Safe.follow {s : State} (all : ∀ k ≤ n, Safe n target (start k))
    (r : Reachable n s) : Safe n target s := by
  induction r with
  | beginAt k h => exact all k h
  | next _ h ih => exact ih.descend h

inductive Tree where
  | leaf (s : State)
  | join (p : ℕ) (l r : Tree)

namespace Tree

def every (p : State → Prop) : Tree → Prop
  | .leaf s => p s
  | .join _ l r => every p l ∧ every p r

def all (p : State → Bool) : Tree → Bool
  | .leaf s => p s
  | .join _ l r => all p l && all p r

def has (s : State) : Tree → Bool
  | .leaf a => s.seen == a.seen && s.k == a.k && s.row == a.row
  | .join x l r => if s.seen < x then has s l else has s r

theorem member {p : State → Prop} {b : Tree} {s : State}
    (e : every p b) (h : has s b = true) : p s := by
  induction b with
  | leaf a =>
    simp only [has,Bool.and_eq_true,beq_iff_eq] at h
    have eq : s = a := by cases s; cases a; simp_all
    exact eq.symm ▸ (show p a from e)
  | join x l r il ir =>
    rw [has] at h
    rw [every] at e
    split at h
    · exact il e.1 h
    · exact ir e.2 h

theorem certified {p : State → Prop} {q : State → Bool} {b : Tree}
    (test : ∀ s, q s = true → p s) (h : all q b = true) : every p b := by
  induction b with
  | leaf s => exact test s h
  | join _ l r il ir =>
    simp only [all,Bool.and_eq_true] at h
    exact And.intro (il h.1) (ir h.2)

def check (n : ℕ) (next : Tree) (s : State) : Bool :=
  (!(s.k == n && s.row.isEmpty)) && (children n s).all (fun c => has c next)

theorem layer {b next : Tree} (safe : every (Safe n target) next)
    (h : all (check n next) b = true) : every (Safe n target) b := by
  apply certified _ h
  intro s pass
  simp only [check,Bool.and_eq_true,Bool.not_eq_true',Bool.and_eq_false_imp,
    beq_iff_eq,List.isEmpty_eq_false_iff,List.all_eq_true] at pass
  exact .branch (or_iff_not_imp_left.mpr fun e => pass.1 (not_not.mp e))
    (fun c hc => member safe (pass.2 c hc))

theorem found {b : Tree} {k : ℕ} (safe : every (Safe n target) b)
    (h : has (start k) b = true) : Safe n target (start k) := member safe h

theorem combine {l r : Tree} (pivot : ℕ)
    (hl : every (Safe n target) l) (hr : every (Safe n target) r) :
    every (Safe n target) (.join pivot l r) := ⟨hl,hr⟩

end Tree
end MelissenBridge.Coding
