import T.Micro
namespace MelissenBridge.Accel
open Malfatti Triangle Six Model Further Cells Graphs

lemma hit_ok (a b : Pixel) (h : hit a b = true) : Cells.hit a b = true := by
  rw [hit,Nat.ble_eq] at h
  exact decide_eq_true h

lemma base_ok (a : Pixel) (h : base a = true) : hitBase a = true := by
  rw [base,Nat.ble_eq] at h
  exact decide_eq_true h

lemma same_ok (p : ℕ × ℕ) (h : same p = true) : Cells.nonneg p = true := by
  rw [same,Nat.ble_eq] at h
  exact decide_eq_true h

lemma both_ok (p q : ℕ × ℕ) (h : both p q = true) : Cells.both p q = true := by
  rw [both,Nat.ble_eq] at h
  exact decide_eq_true h

lemma certify_ok {b : Bool} {t : Curve} {x y : Pixel} (h : certify b t x y = true) :
    Cells.certify b t x y = true := by
  simp only [certify,Cells.certify,Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨⟨⟨h1,h2⟩,h3⟩,h4⟩,h5⟩,h6⟩ := h
  exact ⟨⟨⟨⟨⟨same_ok _ h1,both_ok _ _ h2⟩,both_ok _ _ h3⟩,both_ok _ _ h4⟩,
    both_ok _ _ h5⟩,same_ok _ h6⟩

variable {T : Triangle} {B : ℝ} {n w : ℕ} {r : Rect} {q : Budget} {t : Tile} {g : Graph}

lemma wall_ok {k : ℕ} (low : k < 3) (h : wall r t k = true) :
    Cells.touches r t (Fin.ofNat 3 k) = true := by
  have e : k = 0 ∨ k = 1 ∨ k = 2 := by omega
  rcases e with rfl|rfl|rfl
  · change (base t.a && base t.b && base t.c && base t.d) = true at h
    change touchBase t = true
    simp only [touchBase,Bool.and_eq_true] at h ⊢
    obtain ⟨⟨⟨a,b⟩,c⟩,d⟩ := h
    exact ⟨⟨⟨base_ok _ a,base_ok _ b⟩,base_ok _ c⟩,base_ok _ d⟩
  · change (certify false (polar grid r.l r.h) t.a t.b &&
      certify false (polar grid r.l r.h) t.c t.d) = true at h
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp h
    exact Bool.and_eq_true_iff.mpr ⟨certify_ok a,certify_ok b⟩
  · change (certify true (polar grid r.d r.e) t.a t.c &&
      certify true (polar grid r.d r.e) t.b t.d) = true at h
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp h
    exact Bool.and_eq_true_iff.mpr ⟨certify_ok a,certify_ok b⟩

@[simp] lemma pack_len : (pack n w).length = n := by simp [pack]

lemma index {i : ℕ} (lo : 3 ≤ i) (hi : i < n+3) :
    Cells.tile (pack n w) i = atTile w i := by
  have h : i-3 < (pack n w).length := by rw [pack_len];omega
  rw [Cells.tile,List.getElem?_eq_getElem h]
  simp [pack,Nat.sub_add_cancel lo]

lemma edge_ok {e : ℕ × ℕ} (size : valid n e = true) (ok : edge r w e = true) :
    Cells.edge r (pack n w) e = true := by
  obtain ⟨lt,lo,hi⟩ := of_decide_eq_true size
  simp only [Cells.edge,pack_len,Bool.and_eq_true,decide_eq_true_eq,index lo hi]
  refine ⟨⟨lo,hi⟩,?_⟩
  simp only [edge,Nat.ble_eq] at ok
  split
  next bound =>
    rw [ite_eq_left (show e.1 ≤ 2 by omega)] at ok
    exact wall_ok bound ok
  next bound =>
    rw [ite_eq_right (show ¬e.1 ≤ 2 by omega)] at ok
    have up := lt.trans hi
    simp only [index (le_of_not_gt bound) up,overlap,Bool.and_eq_true] at ok ⊢
    obtain ⟨⟨⟨a,b⟩,c⟩,d⟩ := ok
    exact ⟨decide_eq_true up,⟨⟨hit_ok _ _ a,hit_ok _ _ b⟩,hit_ok _ _ c⟩,hit_ok _ _ d⟩

def decode (n : ℕ) : Raw → Cert
  | .empty => .empty
  | .leaf q w => .leaf q (pack n w)
  | .wide a b => .wide (decode n a) (decode n b)
  | .high a b => .high (decode n a) (decode n b)

lemma correct {c : Raw} (good : g.all (valid n) = true) (ok : check n g r c = true) :
    Rich.check n g r (decode n c) = true := by
  induction c generalizing r with
  | empty => exact ok
  | leaf q w =>
    simp only [check,decode,Rich.check,Bool.and_eq_true] at ok ⊢
    obtain ⟨⟨⟨a,b⟩,f⟩,g⟩ := ok
    refine ⟨⟨⟨⟨by simp,a⟩,b⟩,f⟩,List.all_eq_true.mpr ?_⟩
    intro e he
    exact edge_ok (List.all_eq_true.mp good e he) (List.all_eq_true.mp g e he)
  | wide a b ia ib =>
    simp only [check,decode,Rich.check,Bool.and_eq_true] at ok ⊢
    exact ⟨ia ok.1,ib ok.2⟩
  | high a b ia ib =>
    simp only [check,decode,Rich.check,Bool.and_eq_true] at ok ⊢
    exact ⟨ia ok.1,ib ok.2⟩

def verified (n : ℕ) (g : Graph) (c : Raw) := g.all (valid n) && check n g domain c

theorem entry {c : Raw} (pay : Paid T n B) (o : Sorted T) (ok : verified n g c = true) :
    (Book.single g).done (Solved n T B) := by
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
  exact Rich.entry pay o (correct a b)

end MelissenBridge.Accel
