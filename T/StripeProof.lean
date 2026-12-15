import T.Stripe
namespace MelissenBridge.Lanes
open Malfatti Triangle Six Model Further Cells Graphs Accel

variable {T : Triangle} {B : ℝ} {n w : ℕ} {r : Rect} {g : Graph}

lemma twice {p q u v : Pixel} {t : Curve} {b : Bool} (a : Small p) (c : Small q)
    (d : Small u) (e : Small v)
    (h : (limit t && validate b t p q && validate b t u v) = true) :
    (Cells.certify b t p q && Cells.certify b t u v) = true := by
  obtain ⟨le,last⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨l,first⟩ := Bool.and_eq_true_iff.mp le
  have fst := validate_sound (t:=t) (neg:=b) a c l first
  have snd := validate_sound (t:=t) (neg:=b) d e l last
  exact Bool.and_eq_true_iff.mpr ⟨fst,snd⟩

lemma wall_valid {k : ℕ} {u : Tile} (sa : Small u.a) (sb : Small u.b)
    (sc : Small u.c) (sd : Small u.d) (low : k < 3) (h : Lanes.wall r u k = true) :
    Cells.touches r u (Fin.ofNat 3 k) = true := by
  have e : k = 0 ∨ k = 1 ∨ k = 2 := by clear h;omega
  rcases e with rfl|rfl|rfl
  · simp only [Lanes.wall,show ((0:ℕ) == 0) = true by rfl,ite_true] at h
    apply Accel.wall_ok (r:=r) (t:=u) (k:=0) low
    simpa only [Accel.wall,show ((0:ℕ) == 0) = true by rfl,ite_true]
  · simp only [Lanes.wall,show ((1:ℕ) == 0) = false by rfl,show ((1:ℕ) == 1) = true by rfl,
      Bool.false_eq_true,ite_false,ite_true] at h
    exact twice (b:=false) (t:=polar grid r.l r.h) sa sb sc sd h
  · simp only [Lanes.wall,show ((2:ℕ) == 0) = false by rfl,show ((2:ℕ) == 1) = false by rfl,
      Bool.false_eq_true,ite_false] at h
    exact twice (b:=true) (t:=polar grid r.d r.e) sa sc sb sd h

lemma edge_ok {e : ℕ × ℕ} (size : Accel.valid n e = true) (ok : Lanes.edge r w e = true) :
    Cells.edge r (Accel.pack n w) e = true := by
  obtain ⟨lt,lo,hi⟩ := of_decide_eq_true size
  simp only [Cells.edge,pack_len,Bool.and_eq_true,decide_eq_true_eq,Accel.index lo hi]
  refine ⟨⟨lo,hi⟩,?_⟩
  simp only [Lanes.edge,Nat.ble_eq] at ok
  split
  next bound =>
    rw [ite_eq_left (show e.1 ≤ 2 by clear ok; omega)] at ok
    let d := Nat.shiftRight w (Nat.mul 384 (Nat.sub e.2 3))
    exact wall_valid (r:=r) (u:=atTile w e.2)
      (bounds d) (bounds (Nat.shiftRight d 96)) (bounds (Nat.shiftRight d 192))
      (bounds (Nat.shiftRight d 288)) bound ok
  next bound =>
    rw [ite_eq_right (show ¬e.1 ≤ 2 by clear ok; omega)] at ok
    have up := lt.trans hi
    simp only [Accel.index (le_of_not_gt bound) up,overlap,Bool.and_eq_true] at ok ⊢
    obtain ⟨⟨⟨a,b⟩,c⟩,d⟩ := ok
    exact ⟨decide_eq_true up,⟨⟨hit_ok _ _ a,hit_ok _ _ b⟩,hit_ok _ _ c⟩,hit_ok _ _ d⟩

lemma correct {c : Raw} (good : g.all (Accel.valid n) = true) (ok : Lanes.check n g r c = true) :
    Rich.check n g r (decode n c) = true := by
  induction c generalizing r with
  | empty => exact ok
  | leaf q w =>
    simp only [Lanes.check,decode,Rich.check,Bool.and_eq_true] at ok ⊢
    obtain ⟨⟨⟨a,b⟩,f⟩,g⟩ := ok
    refine ⟨⟨⟨⟨by simp,a⟩,b⟩,f⟩,List.all_eq_true.mpr ?_⟩
    intro e he
    exact Lanes.edge_ok (List.all_eq_true.mp good e he) (List.all_eq_true.mp g e he)
  | wide a b ia ib =>
    simp only [Lanes.check,decode,Rich.check,Bool.and_eq_true] at ok ⊢
    exact ⟨ia ok.1,ib ok.2⟩
  | high a b ia ib =>
    simp only [Lanes.check,decode,Rich.check,Bool.and_eq_true] at ok ⊢
    exact ⟨ia ok.1,ib ok.2⟩


theorem entry {c : Raw} (pay : Paid T n B) (o : Sorted T) (ok : Lanes.verified n g c = true) :
    (Book.single g).done (Solved n T B) := by
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
  exact Rich.entry pay o (Lanes.correct a b)

end MelissenBridge.Lanes
