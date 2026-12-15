import Six.Order
namespace MelissenBridge.Coding
open Sweep Malfatti
variable {n : ℕ} {T : Triangle} {P : Packing T n}

structure State where
  k : ℕ
  row : List ℕ
  seen : ℕ
  deriving DecidableEq, Repr

def left (p : List ℕ) := p.getLast?.getD 2
def right (q : List ℕ) := q.head?.getD 1

def push (k m : ℕ) (p q : List ℕ) : State :=
  ⟨k+1,p ++ (k+3)::q,m ||| (2^ix (left p) (k+3) ||| 2^ix (k+3) (right q))⟩

def pop (k m : ℕ) (p q : List ℕ) : State :=
  ⟨k,p++q,m ||| 2^ix (left p) (right q)⟩

def additions (k m : ℕ) (p : List ℕ) : List ℕ → List State
  | [] => [push k m p []]
  | i::q => push k m p (i::q) :: additions k m (p++[i]) q

def removals (k m : ℕ) (p : List ℕ) : List ℕ → List State
  | [] => []
  | i::q => if m.testBit (ix (left p) (right q))
      then removals k m (p++[i]) q
      else pop k m p q :: removals k m (p++[i]) q

def children (n : ℕ) (s : State) :=
  (if s.k < n then additions s.k s.seen [] s.row else []) ++
    removals s.k s.seen [] s.row

theorem push_mem (k m : ℕ) (p q : List ℕ) (hk : k < n) :
    push k m p q ∈ children n ⟨k,p++q,m⟩ := by
  simp only [children, hk, ↓reduceIte]
  apply List.mem_append_left
  suffices a : ∀ l, push k m (l++p) q ∈ additions k m l (p++q) by exact a []
  induction p with
  | nil => intro l; cases q <;> simp [additions]
  | cons i p ih =>
    intro l
    rw [List.cons_append,additions]
    simpa using List.mem_cons_of_mem (push k m l (i::(p++q))) (ih (l++[i]))

theorem pop_mem (k m : ℕ) (p q : List ℕ) (i : ℕ)
    (new : m.testBit (ix (left p) (right q)) = false) :
    pop k m p q ∈ children n ⟨k,p++i::q,m⟩ := by
  unfold children
  apply List.mem_append_right
  suffices a : ∀ l, m.testBit (ix (left (l++p)) (right q)) = false →
      pop k m (l++p) q ∈ removals k m l (p++i::q) by exact a [] new
  clear new
  induction p with
  | nil => intro l h; simp at h; simp [removals,h]
  | cons j p ih =>
    intro l h
    have a := ih (l++[j]) (by simpa using h)
    rw [List.cons_append,removals]
    split
    · simpa using a
    · apply List.mem_cons_of_mem; simpa using a

def fence (l : ℕ) : List ℕ → ℕ
  | [] => 2 ^ ix l 1
  | i::s => 2 ^ ix l i ||| fence i s

def base : List ℕ → ℕ
  | [] => 0
  | i::s => 2 ^ ix i 0 ||| base s

def start (k : ℕ) : State :=
  let r := List.range' 3 k
  ⟨k,r,base r ||| fence 2 r⟩

theorem fence_eq (f : Naming n) (l : Option (Fin n)) (s : Row n) :
    mask f (path l s) = fence ((l.map (num f)).getD 2) (s.map (num f)) := by
  induction s generalizing l with
  | nil => simp [path,mask,tag_link,fence]
  | cons i s ih => simp [path,mask,tag_link,fence,ih]

theorem base_eq (f : Naming n) (s : Row n) :
    mask f (s.map (fun i => wall i 0)) = base (s.map (num f)) := by
  induction s with
  | nil => rfl
  | cons i s ih => simp only [List.map_cons,mask,ih,base]; rfl

theorem start_eq (f : Naming n) (s : Row n) (e : s.map (num f) = List.range' 3 s.length) :
    start s.length = ⟨s.length,s.map (num f),mask f (initial s)⟩ := by
  simp [start,initial,mask_append,base_eq,fence_eq,e]

theorem push_eq (f : Naming n) (k : ℕ) (p q : Row n) (l : List (Slot n))
    (i : Fin n) (e : num f i = k+3) :
    push k (mask f l) (p.map (num f)) (q.map (num f)) =
      ⟨k+1,(p++i::q).map (num f),mask f (l++enter p q i)⟩ := by
  simp [push,enter,mask_append,mask,tag_link,e,left,right,List.getLast?_map,List.head?_map]

theorem pop_eq (f : Naming n) (k : ℕ) (p q : Row n) (l : List (Slot n)) :
    pop k (mask f l) (p.map (num f)) (q.map (num f)) =
      ⟨k,(p++q).map (num f),mask f (l++leave p q)⟩ := by
  simp [pop,leave,mask_append,mask,tag_link,left,right,List.getLast?_map,List.head?_map]

end MelissenBridge.Coding
