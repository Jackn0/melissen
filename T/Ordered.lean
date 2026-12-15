import T.Canonical

namespace MelissenBridge.Polygon
open Malfatti Sweep Coding Site
variable {n : ℕ}

inductive Ordered : Site n → Site n → List (Site n) → Row n → List (Slot n) → Prop
  | none {a b} : Ordered a b [] [] []
  | fork {a i b p q u v s t}
      (l : Ordered a i p u s) (r : Ordered i b q v t) :
      Ordered a b (p++i::q) (u++v) (edge a b :: s++t)
  | add {a b i p u s} (ne : p ≠ [])
      (r : Ordered a (disk i) (p++[b]) u s) :
      Ordered a b p (i::u) (edge a b :: edge (disk i) b :: s)

def BallOnly (u : Multiset (Site n)) := ∀ x ∈ u, ∃ i, x = disk i

theorem order {a b : Site n} {p : List (Site n)} {u : Multiset (Site n)}
    {s : Multiset (Slot n)} (r : Region edge a b p u s) (balls : BallOnly u) :
    ∃ l w, Ordered a b p l w ∧ ↑(l.map disk) = u ∧ ↑w = s := by
  induction r with
  | empty => exact ⟨[],[],.none,rfl,rfl⟩
  | split _ _ il ir =>
    obtain ⟨l,s,f,rfl,rfl⟩ := il fun x h => balls x (Multiset.mem_add.mpr (.inl h))
    obtain ⟨k,t,g,rfl,rfl⟩ := ir fun x h => balls x (Multiset.mem_add.mpr (.inr h))
    exact ⟨_,_,.fork f g,by simp,by simp⟩
  | @unveil a b i p u s ne _ ih =>
    obtain ⟨j,rfl⟩ := balls i (by simp)
    obtain ⟨l,w,f,rfl,rfl⟩ := ih fun x h => balls x (Multiset.mem_add.mpr (.inr h))
    exact ⟨_,_,.add ne f,by simp,by simp⟩

theorem rooted_order {T : Triangle} {P : Packing T n} (opt : P.RigidOptimal) :
    ∃ s l : Row n, ∃ w : List (Slot n),
      (s++l).Nodup ∧ (∀ i, i ∈ s++l) ∧
      (initial s ++ w).Nodup ∧ edges P = (initial s ++ w).toFinset ∧
      Ordered first last (s.map disk) l w := by
  obtain ⟨s,l,w,nd,all,nd',eq,c⟩ := canonical opt
  obtain ⟨b,v,h,el,ew⟩ := order c (by
    intro x hx
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp (Multiset.mem_coe.mp hx)
    exact ⟨j,rfl⟩)
  let project : Site n → Option (Fin n) := fun x => match x with
    | disk j => some j
    | _ => none
  have take (s : Row n) : (s.map disk).filterMap project = s := by
    induction s with
    | nil => rfl
    | cons x xs ih => simp [project] at ih ⊢
  have r := (Multiset.coe_eq_coe.mp el).filterMap project
  rw [take,take] at r
  have r' := r.append_left s
  have t := (Multiset.coe_eq_coe.mp ew).append_left (initial s)
  exact ⟨s,b,v,r'.nodup_iff.mpr nd,fun i => r'.mem_iff.mpr (all i),
    t.nodup_iff.mpr nd',eq.trans (by ext i;simp only [List.mem_toFinset]; exact t.mem_iff.symm),h⟩

def idOf (f : Naming n) : Site n → ℕ
  | first => 2
  | last => 1
  | disk i => num f i

def key (a b : ℕ) := if a < 3 ∧ b < 3 then ix 2 1 else ix a b

lemma key_eq (f : Naming n) (a b : Site n) :
    tag f (edge a b) = key (idOf f a) (idOf f b) := by
  cases a <;> cases b <;> first | rfl | skip
  all_goals simp [edge,idOf,key,tag_pair,num]

end MelissenBridge.Polygon
