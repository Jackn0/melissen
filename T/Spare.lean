import T.Surplus

namespace MelissenBridge.Spare
open Malfatti Six Model Further Cells Graphs Accel
variable {T : Triangle} {B : ℝ} {n : ℕ} {r : Rect} {q : Budget}
variable {u v : ℝ} {l : List Tile} {g : Graph} {c : Raw}

theorem cost_bound (p : Param T r u v) (h : Here r T) (size : q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 6) (pay : Paid T n B)
    (total : q.a+q.b+q.c+q.k+1 = n) (ok : corners r (full r q) l = true) :
    area (l.map (render u v)) ≤ B := by
  have pos : 0 < (full r q).den := by
    simp only [corners,Bool.and_eq_true,decide_eq_true_eq] at ok
    exact ok.1.1.1.1
  have d : 0 < ((full r q).den : ℝ) := by exact_mod_cast pos
  have x := mul_le_mul_of_nonneg_left (estimated l p.hu p.hv) d.le
  have y := four_corners p ok
  have z := mul_le_mul_of_nonneg_left (full_sound h size pay total) (sq_nonneg (scale:ℝ))
  apply le_of_mul_le_mul_left _ (mul_pos d (sq_pos_of_pos spos))
  linarith only [x,y,z]


def check (n : ℕ) (g : Graph) : Rect → Raw → Bool
  | r, .empty => outside r
  | r, .leaf q w =>
      (q.a+q.b+q.c+q.k+1 == n) &&
      decide (q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 6) &&
      corners r (full r q) (Accel.pack n w) && g.all (Lanes.edge r w)
  | r, .wide a b => Spare.check n g (left r) a && Spare.check n g (right r) b
  | r, .high a b => Spare.check n g (bottom r) a && Spare.check n g (top r) b

def verified (n : ℕ) (g : Graph) (c : Raw) :=
  g.all (Accel.valid n) && Spare.check n g domain c

theorem sound (good : g.all (Accel.valid n) = true) (pay : Paid T n B) (o : Sorted T) (h : Here r T)
    (ok : check n g r c = true) : Solved n T B g := by
  induction c generalizing r with
  | empty => exact (outside_false o h ok).elim
  | leaf q w =>
    simp only [check,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
    obtain ⟨⟨⟨total,size⟩,cost⟩,hit⟩ := ok
    obtain ⟨u,v,p⟩ := parameters h
    refine ⟨(Accel.pack n w).map (render u v),by simp,Spare.cost_bound p h size pay total cost,valid p ?_⟩
    exact List.all_eq_true.mpr fun e he =>
      Lanes.edge_ok (List.all_eq_true.mp good e he) (List.all_eq_true.mp hit e he)
  | wide a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitX h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)
  | high a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitY h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)

theorem entry (pay : Paid T n B) (o : Sorted T) (ok : Spare.verified n g c = true) :
    (Book.single g).done (Solved n T B) := by
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
  exact Spare.sound a pay o (Cells.start o) b

end MelissenBridge.Spare
