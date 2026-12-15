import T.TripleCap

namespace MelissenBridge.FourContact
open Malfatti Cells Threshold Series

def headroom (r : Rect) (x : Ticket) : Bool :=
  let l := low r x
  decide (0 < l.den ∧
    (grid^8 + r.h^4*grid^4 + max (r.h^8) (r.e^4*grid^4))*l.den^4 <
      125*l.num^4*grid^8)

lemma fraction {p : Ratio} {r : Rect}
    (c : 0 < p.den ∧
      (grid^8 + r.h^4*grid^4 + max (r.h^8) (r.e^4*grid^4))*p.den^4 <
        125*p.num^4*grid^8) :
    cap ((r.h:ℝ)/grid) ((r.e:ℝ)/grid) < 125*p.val^4 := by
  have den : 0 < (p.den:ℝ) := by exact_mod_cast c.1
  have g := gpos
  have m : 1+((r.h:ℝ)/grid)^4 + ((r.h:ℝ)/grid)^8 < 125*p.val^4 := by
    have h := lt_of_le_of_lt (Nat.mul_le_mul_right (p.den^4)
      (Nat.add_le_add_left (le_max_left (r.h^8) (r.e^4*grid^4)) (grid^8+r.h^4*grid^4))) c.2
    have u : ((grid:ℝ)^8 + (r.h:ℝ)^4*grid^4+r.h^8)*p.den^4 <
        125*(p.num:ℝ)^4*grid^8 := by exact_mod_cast h
    rw [Ratio.val]
    field_simp
    linarith only [u]
  have n : 1+((r.h:ℝ)/grid)^4 + ((r.e:ℝ)/grid)^4 < 125*p.val^4 := by
    have h := lt_of_le_of_lt (Nat.mul_le_mul_right (p.den^4)
      (Nat.add_le_add_left (le_max_right (r.h^8) (r.e^4*grid^4)) (grid^8+r.h^4*grid^4))) c.2
    have u : ((grid:ℝ)^8 + (r.h:ℝ)^4*grid^4+(r.e:ℝ)^4*grid^4)*p.den^4 <
        125*(p.num:ℝ)^4*grid^8 := by exact_mod_cast h
    have h' : ((grid:ℝ)^4 + (r.h:ℝ)^4 + (r.e:ℝ)^4)*p.den^4 <
        125*(p.num:ℝ)^4*grid^4 := by
      apply lt_of_mul_lt_mul_right _ (pow_nonneg g.le 4)
      linarith only [u]
    rw [Ratio.val]
    field_simp
    linarith only [h']
  unfold cap
  rcases le_total (((r.h:ℝ)/grid)^8) (((r.e:ℝ)/grid)^4) with e|e
  · rwa [max_eq_right e]
  · rwa [max_eq_left e]

def PlentyForTen (T : Triangle) : Prop :=
  ∃ l : List Ticket, l.length = 10 ∧ l.Nodup ∧
    ∀ x ∈ l, greedyArea T 3 < 125*(disk T x).r^2

def verify : Rect → Series.Bands → Bool
  | r,.outside => Cells.outside r
  | r,.leaf l => (l.length == 10) && decide l.Nodup && l.all (headroom r)
  | r,.wide a b => verify (left r) a && verify (right r) b
  | r,.high a b => verify (bottom r) a && verify (top r) b

theorem sized {c : Series.Bands} {r : Rect} {T : Triangle} (o : Sorted T) (h : Here r T)
    (ok : verify r c = true) : PlentyForTen T := by
  induction c generalizing r with
  | outside => exact (outside_false o h ok).elim
  | leaf l =>
    simp only [verify,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
    obtain ⟨⟨len,nd⟩,valid⟩ := ok
    refine ⟨_,len,nd,?_⟩
    intro x mem
    have a := fraction (p:=low r x) (r:=r) (of_decide_eq_true (List.all_eq_true.mp valid x mem))
    have b : T.t 2 ≤ (r.h:ℝ)/grid := upper o h 2
    have d : T.t 1 ≤ (r.e:ℝ)/grid := (le_div_iff₀ gpos).mpr (by rw [mul_comm];exact h.2.2.2)
    have f := (cap_three o).trans (cap_mono (T.pos 2).le (T.pos 1).le b d)
    have w := pow_le_pow_left₀ (sq_nonneg _) (Series.low_valid h x) 2
    rw [← pow_mul] at w
    exact (f.trans_lt a).trans_le (mul_le_mul_of_nonneg_left w (by norm_num))
  | wide a b ia ib =>
    simp only [verify,Bool.and_eq_true] at ok
    exact (splitX h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)
  | high a b ia ib =>
    simp only [verify,Bool.and_eq_true] at ok
    exact (splitY h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)

end MelissenBridge.FourContact
