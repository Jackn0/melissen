import T.Witness

namespace MelissenBridge.Early
open Malfatti Coding Graphs Polygon Tour Exclude

def addr (a b : ℕ) :=
  if Nat.ble a 2 && Nat.ble b 2 then 33 else square a b

def edge (a b : ℕ) := Nat.pow 2 (addr a b)

lemma addr_key (a b : ℕ) : addr a b = key a b := by
  simp only [addr,key,Nat.ble_eq,Bool.and_eq_true,square_eq]
  split <;> split <;> try rfl
  all_goals omega

def run (n : ℕ) : Front → List Front
  | ⟨_,[],_⟩ => []
  | ⟨k,⟨a,p,b⟩::r,m⟩ =>
    let v := edge a b
    let u := Nat.lor m v
    if Nat.beq (Nat.land m v) 0 then
      let l := choices k u a b r [] p
      if Nat.ble (Nat.add k 1) n then
        ⟨Nat.add k 1,⟨a,p++[b],Nat.add 3 k⟩::r,Nat.lor u (edge (Nat.add 3 k) b)⟩ :: l
      else l
    else []

lemma bit_eq (m z : ℕ) : m &&& 2^z = 0 ↔ m.testBit z = false := by
  constructor
  · intro h
    have t := congrArg (fun m => Nat.testBit m z) h
    simpa using t
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    by_cases e : z = i
    · subst i;simp [h]
    · simp [e]

lemma run_eq (n : ℕ) (z : Front) : run n z = Polygon.next n z := by
  obtain ⟨k,_|⟨⟨a,p,b⟩,r⟩,m⟩ := z
  · rfl
  simp only [run,Polygon.next,edge,addr_key,Nat.beq_eq,Nat.ble_eq]
  have h : Nat.land m (Nat.pow 2 (key a b)) = 0 ↔ m.testBit (key a b) = false := bit_eq _ _
  by_cases g : m.testBit (key a b) = true
  · rw [ite_eq_left g,ite_eq_right (mt h.mp (by simp [g]))]
  · rw [ite_eq_right g,ite_eq_left (h.mpr (Bool.eq_false_iff.mpr g))]
    rfl

def forced : List Task → ℕ
  | [] => 0
  | ⟨a,_,b⟩ :: r => Nat.lor (edge a b) (forced r)

lemma forthcoming {r : List Task} {l w : List ℕ} (h : Read r l w) :
    ∀ u ∈ r, key u.a u.b ∈ w := by
  induction h with
  | done => simp
  | fork _ ih =>
    intro u hu
    rcases List.mem_cons.mp hu with rfl|e
    · exact List.mem_cons_self ..
    · exact List.mem_cons_of_mem _ (ih u (List.mem_append_right _ e))
  | add _ _ ih =>
    intro u hu
    rcases List.mem_cons.mp hu with rfl|e
    · exact List.mem_cons_self ..
    · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _
        (ih u (List.mem_cons_of_mem _ e)))

lemma forced_bit {z : ℕ} {r : List Task} (b : (forced r).testBit z = true) :
    ∃ u ∈ r, key u.a u.b = z := by
  induction r with
  | nil => simp [forced] at b
  | cons u r ih =>
    obtain ⟨a,p,c⟩ := u
    change ((edge a c) ||| forced r).testBit z = true at b
    rw [Nat.testBit_or,Bool.or_eq_true] at b
    rcases b with b|b
    · exact ⟨_,List.mem_cons_self ..,by
        have j : (2 ^ key a c).testBit z = true := by simpa [edge,addr_key] using b
        simpa [Nat.testBit_two_pow] using j⟩
    · obtain ⟨x,h,v⟩ := ih b
      exact ⟨x,List.mem_cons_of_mem _ h,v⟩

variable {n a : ℕ} {T : Triangle} {B : ℝ} {z : Front}
theorem discard (hn : n ≤ 13)
    (h : reject n (Nat.lor z.seen (forced z.todo)) a = true) :
    Safe n (Reduced n T B) z := by
  intro w _ r _ _ p
  apply False.elim
  apply blocked_sound hn _ h
  apply subpossible p
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and]
  change ((z.seen ||| forced z.todo).testBit i && _) = (z.seen ||| forced z.todo).testBit i
  rw [Nat.testBit_or,Nat.testBit_or]
  cases e : (forced z.todo).testBit i
  · cases z.seen.testBit i <;> simp
  · obtain ⟨u,m,rfl⟩ := forced_bit e
    simp [(Polygon.digit _ _).mpr (forthcoming r _ m)]

end MelissenBridge.Early
