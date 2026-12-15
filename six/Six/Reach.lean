import Six.Transitions

namespace MelissenBridge.Coding
open Sweep Malfatti
variable {n : ℕ} {T : Triangle} {P : Packing T n}

inductive Reachable (n : ℕ) : State → Prop
  | beginAt (k : ℕ) (h : k ≤ n) : Reachable n (start k)
  | next {s c : State} (reach : Reachable n s) (mem : c ∈ children n s) : Reachable n c

def records (P : Packing T n) (f : Naming n) (m : ℕ) :=
  ∀ e ∈ edges P, m.testBit (tag f e) = true

theorem script_reaches (hn : n ≤ 13) (f : Naming n) {s l : Row n} {w : List (Slot n)}
    (h : Script s w l) (k : ℕ) (acc : List (Slot n))
    (rem : l.map (num f) = List.range' (3+k) l.length)
    (total : k+l.length = n) (nd : (acc++w).Nodup) (eq : edges P = (acc++w).toFinset)
    (reach : Reachable n ⟨k,s.map (num f),mask f acc⟩) :
    ∃ m, Reachable n ⟨n,[],m⟩ ∧ records P f m := by
  induction h generalizing k acc with
  | finish =>
    simp only [List.length_nil,Nat.add_zero] at total
    rw [total] at reach
    refine ⟨_,reach,fun e he => ?_⟩
    rw [in_mask]
    exact List.mem_map_of_mem (by simpa [eq] using he)
  | @add p q l i w _ ih =>
    have lt : k < n := by simp only [List.length_cons] at total; omega
    simp only [List.map_cons,List.length_cons,List.range'_succ,List.cons.injEq] at rem
    have e : num f i = k + 3 := rem.1.trans (Nat.add_comm _ _)
    have mem := push_mem k (mask f acc) (p.map (num f)) (q.map (num f)) lt
    rw [← List.map_append,push_eq f k p q acc i e] at mem
    refine ih (k+1) (acc++enter p q i) ?_ ?_ ?_ ?_ (.next reach mem)
    · rw [← Nat.add_assoc]; exact rem.2
    · simp only [List.length_cons] at total; omega
    · rwa [List.append_assoc]
    · rwa [List.append_assoc]
  | @drop p q l i w _ ih =>
    have new := unused f hn nd eq
    rw [tag_link, ← List.getLast?_map,← List.head?_map] at new
    have mem := pop_mem (n:=n) k (mask f acc) (p.map (num f)) (q.map (num f)) (num f i) new
    rw [← List.map_cons,← List.map_append,pop_eq] at mem
    refine ih k (acc++leave p q) rem total ?_ ?_ (.next reach mem)
    · rwa [List.append_assoc]
    · rwa [List.append_assoc]

theorem optimal_reaches (hn : n ≤ 13) (O : P.RigidOptimal) :
    ∃ (m : ℕ) (f : Naming n), Reachable n ⟨n,[],m⟩ ∧ records P f m := by
  obtain ⟨s,l,w,f,h,nd,eq,front,rem,total⟩ := recorded O
  have r := Reachable.beginAt (n:=n) s.length (by omega)
  rw [start_eq f s front] at r
  obtain ⟨m,b,c⟩ := script_reaches hn f h _ _ rem total nd eq r
  exact ⟨m,f,b,c⟩

end MelissenBridge.Coding
