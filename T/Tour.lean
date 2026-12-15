import T.Subgraphs
namespace MelissenBridge.Tour
open Malfatti Graphs Coding Polygon

def cut (p i : ℕ) := Nat.mod (Nat.shiftRight p (Nat.mul 4 i)) 16
def images (n p : ℕ) := (List.range n).map fun i => cut p i

def stamp (p i : ℕ) : ℕ :=
  if Nat.ble 3 i then Nat.add 3 (cut p (Nat.sub i 3)) else i

def square (a b : ℕ) : ℕ :=
  if Nat.ble a b then Nat.add (Nat.mul 16 b) a else Nat.add (Nat.mul 16 a) b

def spread (p : ℕ) : Graph → ℕ
  | [] => 8589934592
  | (a,b)::r => Nat.lor (Nat.pow 2 (square (stamp p a) (stamp p b))) (spread p r)

def leg (n : ℕ) (e : ℕ × ℕ) :=
  Nat.ble (Nat.add e.1 1) e.2 && Nat.ble 3 e.2 && Nat.ble e.2 (Nat.add n 2)

def maps (n m p : ℕ) (g : Graph) :=
  (images n p).isPerm (List.range n) && g.all (leg n) &&
    Nat.beq (Nat.land m (spread p g)) m

lemma square_eq (a b : ℕ) : square a b = ix a b := by
  simp only [square,Nat.ble_eq,ix]
  split
  next h => rw [max_eq_right h,min_eq_left h];rfl
  next h => rw [max_eq_left (le_of_not_ge h),min_eq_right (le_of_not_ge h)];rfl

variable {n m p : ℕ} {T : Triangle} {B : ℝ} {g : Graph} {c : Book}

lemma stamp_eq {i : ℕ} (lt : i < n+3) : stamp p i = Graphs.image (images n p) i := by
  simp only [stamp,Nat.ble_eq,Graphs.image]
  by_cases h : 3 ≤ i
  · have u : i-3 < (images n p).length := by simp [images];omega
    rw [ite_eq_left h,ite_eq_right (not_lt_of_ge h),List.getElem?_eq_getElem u]
    simp [images,Nat.add_comm]
  · rw [ite_eq_right h,ite_eq_left (lt_of_not_ge h)]

lemma leg_eq (e : ℕ × ℕ) :
    leg n e = true ↔ e.1 < e.2 ∧ 3 ≤ e.2 ∧ e.2 < n+3 := by
  simp only [leg,Bool.and_eq_true,Nat.ble_eq]
  change ((e.1+1 ≤ e.2 ∧ 3 ≤ e.2) ∧ e.2 ≤ n+2) ↔ _
  omega

lemma spread_eq (good : g.all (leg n) = true) :
    spread p g = renamed (images n p) g := by
  induction g with
  | nil => rfl
  | cons e g ih =>
    obtain ⟨a,b⟩ := e
    rw [List.all_cons,Bool.and_eq_true] at good
    obtain ⟨lt,_,hi⟩ := (leg_eq _).mp good.1
    rw [spread,renamed,ih good.2,square_eq,stamp_eq hi,stamp_eq (lt.trans hi)]
    rfl

theorem approved (hn : n ≤ 13) (sol : Solved n T B g)
    (ok : maps n m p g = true) : Target n T B m := by
  simp only [maps,Bool.and_eq_true,Nat.beq_eq] at ok
  apply covers (p:=images n p) hn _ sol
  rw [covered,Bool.and_eq_true,Bool.and_eq_true]
  refine ⟨⟨ok.1.1,List.all_eq_true.mpr ?_⟩,?_⟩
  · intro e h
    exact decide_eq_true ((leg_eq _).mp (List.all_eq_true.mp ok.1.2 e h))
  · rw [← spread_eq ok.1.2,beq_iff_eq]
    exact ok.2

def fetch (id : ℕ) : Book → Graph
  | .single g => g
  | .join pivot l r => if Nat.ble pivot id then fetch id r else fetch id l

theorem fetch_ok {P : Graph → Prop} (h : c.done P) (i : ℕ) : P (fetch i c) := by
  induction c with
  | single => exact h
  | join j a b ha hb =>
    rw [Book.done] at h
    rw [fetch]
    split
    · exact hb h.2
    · exact ha h.1

/-- Each record has a 24-bit book index and 52 bits for up to 13 images.
Truncation of a hint never skips the actual subset or permutation test. -/
def assess (n : ℕ) (c : Book) : List ℕ → ℕ → Bool
  | [], _ => true
  | m::l, a =>
    maps n m (Nat.shiftRight a 24) (fetch (Nat.mod a 16777216) c) &&
      assess n c l (Nat.shiftRight a 76)

lemma all_valid (hn : n ≤ 13) (sol : c.done (Solved n T B)) {l : List ℕ} {a : ℕ}
    (ok : assess n c l a = true) : ∀ m ∈ l, Target n T B m := by
  induction l generalizing a with
  | nil => simp
  | cons m l ih =>
    simp only [assess,Bool.and_eq_true] at ok
    rw [List.forall_mem_cons]
    exact ⟨approved hn (fetch_ok sol _) ok.1,ih ok.2⟩

def glue : List (Option (List ℕ)) → Option (List ℕ)
  | [] => some []
  | none::_ => none
  | some a::l => match glue l with
    | some b => some (a++b)
    | none => none

def expand (n : ℕ) : ℕ → Polygon.Front → Option (List ℕ)
  | 0,z => if terminal n z then some [z.seen] else none
  | k+1,z =>
    if terminal n z then some [z.seen]
    else glue ((Polygon.next n z).map (expand n k))

lemma glue_sound {f : Polygon.Front → Option (List ℕ)}
    {l : List Polygon.Front} {a : List ℕ} (h : glue (l.map f) = some a) :
    ∀ z ∈ l, ∃ b, f z = some b ∧ b ⊆ a := by
  induction l generalizing a with
  | nil => simp
  | cons x l ih =>
    rw [List.map_cons] at h
    cases e : f x with
    | none => rw [e,glue] at h;contradiction
    | some t =>
      rw [e,glue] at h
      cases d : glue (l.map f) with
      | none => rw [d] at h;contradiction
      | some u =>
        rw [d] at h
        have eq : t++u = a := Option.some.inj h
        subst a
        rw [List.forall_mem_cons]
        refine ⟨⟨t,e,List.subset_append_left ..⟩,?_⟩
        intro z hz
        obtain ⟨b,r,s⟩ := ih d _ hz
        exact ⟨b,r,fun {_} e => List.mem_append_right _ (s e)⟩

variable {z : Polygon.Front} {l : List ℕ} {k : ℕ} {target : ℕ → Prop}

lemma closed (h : terminal n z = true) (v : target z.seen) : Polygon.Safe n target z := by
  obtain ⟨k,q,m⟩ := z
  simp only [terminal,Bool.and_eq_true,beq_iff_eq,List.isEmpty_iff] at h
  obtain ⟨rfl,rfl⟩ := h
  exact Polygon.step (fun _ => v) (by simp [Polygon.next])

theorem sound (ok : expand n k z = some l) (s : ∀ m ∈ l, target m) :
    Polygon.Safe n target z := by
  induction k generalizing z l with
  | zero =>
    rw [expand] at ok
    split at ok
    next h => exact closed h (s _ (by rw [← Option.some.inj ok];simp))
    contradiction
  | succ k ih =>
    rw [expand] at ok
    split at ok
    next h => exact closed h (s _ (by rw [← Option.some.inj ok];simp))
    next h =>
      refine Polygon.step (fun e => (h e).elim) ?_
      intro y hy
      obtain ⟨a,e,sub⟩ := glue_sound ok _ hy
      exact ih e fun m hm => s m (sub hm)

def run (n : ℕ) (c : Book) (a k : ℕ) (z : Polygon.Front) :=
  match expand n k z with
  | none => false
  | some l => assess n c l a

theorem done (hn : n ≤ 13) (sol : c.done (Solved n T B)) {a : ℕ}
    (ok : run n c a k z = true) : Polygon.Safe n (Target n T B) z := by
  unfold run at ok
  split at ok
  · contradiction
  next l h => exact sound h (all_valid hn sol ok)

end MelissenBridge.Tour
