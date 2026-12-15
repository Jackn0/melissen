import T.Parts

namespace MelissenBridge.Further
open Malfatti Triangle Six Model Ties

/-- After filling the primary side gap, the only possible disc reaching
the next threshold lies against the wall and the larger parent. -/
theorem filled {t r z h : ℝ} (p : 0 < t) (l : t < 1)
    (lo : 0 ≤ z) (up : z ≤ 2*t) (low : r ≤ h)
    (high : 2*t*h ≤ 2*t-(1-t^2)*z)
    (A : (1+r)^2 ≤ z^2+(h-1)^2)
    (B : (t^2+r)^2 ≤ (2*t-z)^2+(h-t^2)^2)
    (C : (w t+r)^2 ≤ (2*gap t-z)^2+(h-w t)^2) (big : child t ≤ r) :
    r = child t ∧ z = 2*gap (gap t) ∧ h = child t := by
  have a := gap_pos p
  have b := gap_lt p
  have tang : (t^2+w t)^2 = (2*t-2*gap t)^2+(t^2-w t)^2 := by
    unfold w gap
    field_simp
    ring
  have ⟨t1,t2⟩ := child_large p l
  have br := t1.trans_le (mul_le_mul_of_nonneg_left big (by norm_num))
  have cr := t2.trans_le (mul_le_mul_of_nonneg_left big (by norm_num))
  have s := split_piece (pow_pos p 2) (wpos p) (show t^2 < 1 by nlinarith)
    (show w t < t^2 from pow_lt_pow_left₀ b a.le (by decide))
    (by positivity) (by linarith only [b]) (by ring) (by unfold w;ring)
    tang A B C (by linarith only [high]) br cr
  rcases s with ⟨le,ht⟩|⟨lg,hg⟩
  · exact primary_eq a (b.trans l) lo le low (by unfold w at ht;linarith only [ht]) A C big
  have adv : 2*t-2*gap t = 2*t^2*(1/(1+t)) := by
    rw [gap]
    field_simp
    ring
  have co : w t = t^2*(1/(1+t))^2 := by
    rw [w,gap]
    field_simp
  let q := 1/(1+t)
  have high' : 2*q*h ≤ 2*q*t^2-(1-q^2)*(2*t-z) := by
    rw [adv,co] at hg
    apply le_of_mul_le_mul_left _ (pow_pos p 2)
    dsimp [q]
    linarith only [hg]
  have hC : (t^2*q^2+r)^2 ≤ (2*t^2*q-(2*t-z))^2 + (h-t^2*q^2)^2 := by
    unfold q
    rw [← adv,← co]
    linarith only [C]
  have v := between_gap (pow_pos p 2) (show 0 < q by unfold q;positivity)
    (sub_nonneg.mpr up) (by dsimp [q];rw [← adv];linarith only [lg]) low high' B hC
  exact ((right_child p l).not_ge (big.trans v)).elim

variable {T : Triangle} {i : Fin 3} {b : Bool} {D : Disc}

lemma occupied (le : cut T i b D ≤ cut T i (!b) D) (hin : D.Inside T)
    (left : 0 ≤ cut T i b D) (right : cut T i b D ≤ foot (T.t i) (1*T.t i^2))
    (u : D.NoOverlap (T.cornerDisc i 1))
    (v : D.NoOverlap (T.cornerDisc i (1*T.t i^2))) (c : D.NoOverlap (extra T i b))
    (big : child (T.t i) ≤ D.r) :
    D.r = child (T.t i) ∧ cut T i b D = 2*gap (gap (T.t i)) ∧ depth T i b D = D.r := by
  have p := T.pos i
  have l := T.lt_one i
  have h1 : foot (T.t i) 1 = 0 := by simp [foot]
  have h2 : foot (T.t i) (1*T.t i^2) = 2*T.t i := by rw [advance p l,h1]; ring
  have a := depth_le le 1
  have u' := sep_chain_wall b u
  have v' := sep_chain_wall b v
  rw [h1] at a u'
  rw [h2] at right v'
  have aux : (w (T.t i)+D.r)^2 ≤ (2*gap (T.t i)-cut T i b D)^2+(depth T i b D-w (T.t i))^2 := by
    unfold Disc.NoOverlap at c
    rw [← cut_frame T i b,extra_touch,extra_cut,ite_eq_left rfl,zero_add,extra_r] at c
    unfold depth
    linarith only [c]
  obtain ⟨r,x,h⟩ := filled p l left right (radius_depth hin)
    (by linarith only [a]) (by simpa using u') (by linarith only [v']) aux big
  exact ⟨r,x,h.trans r.symm⟩

end MelissenBridge.Further
