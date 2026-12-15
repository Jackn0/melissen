import T.Credit
namespace MelissenBridge.Cached
open Malfatti Model Further Cells Graphs Accel

variable {T : Triangle} {B : ℝ} {v : Quote} {r : Rect} {n w : ℕ} {g : Graph}

lemma wall (k : ℕ) (t : Tile) (f : fresh v = true) (e : Cached.touches v t k = true) :
    Lanes.wall v.r t k = true := by
  simp only [fresh,Bool.and_eq_true] at f
  obtain ⟨⟨⟨⟨_,x⟩,y⟩,a⟩,b⟩ := f
  rw [Lanes.wall]
  rw [Cached.touches] at e
  split
  next h => simpa only [ite_eq_left h] using e
  next h =>
    rw [ite_eq_right h] at e
    split
    next j =>
      rw [ite_eq_left j,same_eq a] at e
      simp only [Bool.and_eq_true] at e ⊢
      exact ⟨⟨x,e.1⟩,e.2⟩
    next j =>
      rw [ite_eq_right j,same_eq b] at e
      simp only [Bool.and_eq_true] at e ⊢
      exact ⟨⟨y,e.1⟩,e.2⟩

lemma raw (f : fresh v = true) {e : ℕ × ℕ} (h : Cached.edge v w e = true) :
    Lanes.edge v.r w e = true := by
  simp only [Cached.edge,Lanes.edge] at h ⊢
  split
  next u =>
    rw [ite_eq_left u] at h
    exact wall _ _ f h
  next u => rwa [ite_eq_right u] at h

def unpack : Proof → Raw
  | .empty => .empty
  | .ready b w => .leaf b.v.q w
  | .leaf q w => .leaf q w
  | .wide l h => .wide (unpack l) (unpack h)
  | .high l h => .high (unpack l) (unpack h)

theorem real {p : Proof} (ok : Cached.verify n g r p = true) :
    Lanes.check n g r (unpack p) = true := by
  induction p generalizing r with
  | empty => exact ok
  | leaf q w => exact ok
  | ready b w =>
    simp only [Cached.verify,Nat.beq_eq,Bool.and_eq_true] at ok
    obtain ⟨⟨⟨e,u⟩,d⟩,all⟩ := ok
    subst n
    rw [← here_eq u,unpack,Lanes.check]
    have f := b.ok
    simp only [fresh,Bool.and_eq_true] at f
    obtain ⟨⟨⟨⟨⟨⟨len,size⟩,value⟩,_⟩,_⟩,_⟩,_⟩ := f
    simp only [Bool.and_eq_true]
    refine ⟨⟨⟨len,size⟩,costs value d⟩,List.all_eq_true.mpr ?_⟩
    exact fun x hx => raw b.ok (List.all_eq_true.mp all x hx)
  | wide a b ha hb =>
    rw [Cached.verify,Bool.and_eq_true] at ok
    rw [unpack,Lanes.check,Bool.and_eq_true]
    exact ⟨ha ok.1,hb ok.2⟩
  | high a b ha hb =>
    rw [Cached.verify,Bool.and_eq_true] at ok
    rw [unpack,Lanes.check,Bool.and_eq_true]
    exact ⟨ha ok.1,hb ok.2⟩

theorem entry {c : Proof} (pay : Paid T n B) (o : Sorted T) (ok : Cached.verified n g c = true) :
    (Book.single g).done (Solved n T B) := by
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
  apply Lanes.entry (c:=unpack c) pay o
  exact Bool.and_eq_true_iff.mpr ⟨a,real b⟩

end MelissenBridge.Cached
