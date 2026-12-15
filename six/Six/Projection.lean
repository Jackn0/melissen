import Six.Gaps
import Modules.Rigidity.CornerRegion

namespace MelissenBridge.Six
open Malfatti Malfatti.Triangle

/-! A disc centred between a wall and the segment joining the centres of
two tangent discs on the wall. Its point of projection onto the wall need not
be a point of tangency. Interpolation of the two non-overlap conditions
gives the sharp bound. -/

theorem between_core {a b x h r L : ℝ} (hx : 0 ≤ x) (hL : x ≤ L)
    (low : r ≤ h) (high : L*h ≤ (L-x)*a + x*b)
    (left : (a+r)^2 ≤ x^2 + (h-a)^2)
    (right : (b+r)^2 ≤ (L-x)^2 + (h-b)^2) :
    4*r*((L-x)*a + x*b) ≤ L*x*(L-x) := by
  have m := mul_le_mul_of_nonneg_left left (sub_nonneg.mpr hL)
  have n := mul_le_mul_of_nonneg_left right hx
  have p : 0 ≤ (h-r) * (2*((L-x)*a+x*b) - L*h - L*r) :=
    mul_nonneg (sub_nonneg.mpr low)
      (by linarith only [high,mul_le_mul_of_nonneg_left low (hx.trans hL)])
  linarith only [m,n,p]

lemma between_gap {a x h r t : ℝ} (ha : 0 < a) (ht : 0 < t)
    (hx : 0 ≤ x) (he : x ≤ 2*a*t)
    (low : r ≤ h) (high : 2*t*h ≤ 2*t*a-(1-t^2)*x)
    (left : (a+r)^2 ≤ x^2+(h-a)^2)
    (right : (a*t^2+r)^2 ≤ (2*a*t-x)^2 + (h-a*t^2)^2) :
    r ≤ a * w t := by
  let L := 2*a*t
  let c := (L-x)*a+x*(a*t^2)
  have hc : 0 < c := by
    dsimp [c,L]
    rcases lt_or_eq_of_le he with e | e
    · exact add_pos_of_pos_of_nonneg (mul_pos (by linarith) ha) (by positivity)
    · rw [e,sub_self,zero_mul,zero_add]; positivity
  have H : L*h ≤ c := by
    dsimp [c,L]
    linarith only [mul_le_mul_of_nonneg_left high ha.le]
  have k : 4*r*c ≤ L*x*(L-x) := between_core hx he low H left right
  apply le_of_mul_le_mul_right _ (show 0 < 4*c by positivity)
  rw [w,gap,div_pow, ← mul_div_assoc,div_mul_eq_mul_div]
  rw [le_div_iff₀ (by positivity)]
  have f : 0 ≤ L*((1+t)*x-L)^2 := mul_nonneg (by unfold L; positivity) (sq_nonneg _)
  have m := mul_le_mul_of_nonneg_right k (sq_nonneg (1+t))
  dsimp [c,L] at *
  linarith only [m,f]

lemma beyond_head {a t x h r : ℝ} (ha : 0 < a) (ht : 0 < t) (ht' : t < 1)
    (hx : 0 ≤ x) (low : r ≤ h) (high : 2*t*h ≤ 2*t*a-(1-t^2)*x)
    (sep : (a+r)^2 ≤ x^2+(h-a)^2) :
    r ≤ a*t^2 := by
  have d : 0 < 1-t^2 := by nlinarith
  have le : h ≤ a := by
    apply le_of_mul_le_mul_left _ (show 0 < 2*t by positivity)
    linarith only [high,mul_nonneg d.le hx]
  have s : 4*a*r ≤ x^2 := by
    nlinarith only [sep,mul_nonneg (sub_nonneg.mpr low)
      (show 0 ≤ 2*a-h-r by linarith only [le,low])]
  have p : (1-t^2)*x ≤ 2*t*(a-r) := by
    linarith only [high,mul_le_mul_of_nonneg_left low ht.le]
  have f := pow_le_pow_left₀ (mul_nonneg d.le hx) p 2
  have a' : 0 < a - r*t^2 := by
    linarith only [mul_le_mul_of_nonneg_right (low.trans le) (sq_nonneg t),mul_pos ha d]
  apply le_of_mul_le_mul_right _ a'
  linarith only [f,mul_le_mul_of_nonneg_right s (sq_nonneg (1-t^2))]

/-- In the frame defined by a wall, projecting the other wall's normal onto
the two frame directions gives an identity for the two signed cuts. -/
lemma cut_identity (T : Triangle) (i : Fin 3) (b : Bool) (D : Disc) :
    cut T i (!b) D + cos4 (T.t i) * cut T i b D =
      sin4 (T.t i) * dot (T.normal (side i b)) D.centre := by
  rw [← T.dot_normal_corner i, ← T.cross_normal_corner i]
  have u := T.dot_normal_self (side i b)
  cases b <;> simp [cut,side,cross,dot] at u ⊢
  · linear_combination (-(T.normal (i+2)).2 * D.centre.1 +
       (T.normal (i+2)).1 * D.centre.2) * u
  · linear_combination ((T.normal (i+1)).2 * D.centre.1 -
       (T.normal (i+1)).1 * D.centre.2) * u

lemma cut_high (T : Triangle) (i : Fin 3) (b : Bool) (D : Disc)
    (le : cut T i b D ≤ cut T i (!b) D) :
    (1-T.t i^2)*cut T i b D ≤ 2*T.t i * dot (T.normal (side i b)) D.centre := by
  have h : (1+cos4 (T.t i)) * cut T i b D ≤
      sin4 (T.t i) * dot (T.normal (side i b)) D.centre := by
    linarith only [cut_identity T i b D,le]
  have p := T.pos i
  have l := T.lt_one i
  have d : 0 < 1-T.t i^2 := by nlinarith
  apply le_of_mul_le_mul_left _ (show 0 < 2*(1-T.t i^2) by positivity)
  unfold cos4 sin4 at h
  field_simp at h
  linarith only [h]


noncomputable section
variable {T : Triangle} {i : Fin 3} {b : Bool} {D : Disc}

def foot (t r : ℝ) := (1-r)* (2*t) / (1-t^2)

lemma foot_eq (T : Triangle) (i : Fin 3) (b : Bool) (r : ℝ) :
    cut T i b (T.cornerDisc i r) = foot (T.t i) r := by
  have p := T.pos i
  have l := T.lt_one i
  have h : 0 < 1 - T.t i ^ 2 := by nlinarith
  rw [chain_cut]
  unfold cornerScale cos2 sin4 foot
  field_simp
  ring

lemma advance {t : ℝ} (p : 0 < t) (l : t < 1) (a : ℝ) :
    foot t (a*t^2) = foot t a + 2*a*t := by
  have h : 0 < 1 - t^2 := by nlinarith
  unfold foot
  field_simp
  ring

def depth (T : Triangle) (i : Fin 3) (b : Bool) (D : Disc) :=
  1-dot (T.normal (side i b)) D.centre

lemma depth_le (le : cut T i b D ≤ cut T i (!b) D) (a : ℝ) :
    2*T.t i * depth T i b D ≤
      2*T.t i*a - (1-T.t i^2)*(cut T i b D - foot (T.t i) a) := by
  have p := T.pos i
  have l := T.lt_one i
  have d : 0 < 1-T.t i^2 := by nlinarith
  have e : (1-T.t i^2)*foot (T.t i) a = (1-a)*(2*T.t i) := by
    unfold foot
    field_simp
  unfold depth
  linarith only [cut_high T i b D le,e]

lemma radius_depth (h : D.Inside T) : D.r ≤ depth T i b D := by
  unfold depth; linarith only [h (side i b)]

lemma sep_chain_wall {a : ℝ} (b : Bool) (sep : D.NoOverlap (T.cornerDisc i a)) :
    (a+D.r)^2 ≤ (cut T i b D - foot (T.t i) a)^2 + (depth T i b D-a)^2 := by
  unfold Disc.NoOverlap at sep
  rw [← cut_frame T i b,foot_eq,side_touch,cornerDisc_r] at sep
  unfold depth
  linarith only [sep]

lemma gap_step {a : ℝ} (ha : 0 < a)
    (le : cut T i b D ≤ cut T i (!b) D) (hin : D.Inside T)
    (left : foot (T.t i) a ≤ cut T i b D)
    (right : cut T i b D ≤ foot (T.t i) (a*T.t i^2))
    (s : D.NoOverlap (T.cornerDisc i a))
    (s' : D.NoOverlap (T.cornerDisc i (a*T.t i^2))) :
    D.r ≤ a * w (T.t i) := by
  have adv := advance (T.pos i) (T.lt_one i) a
  refine between_gap ha (T.pos i) (sub_nonneg.mpr left) (by linarith only [adv,right])
    (radius_depth hin) (depth_le le a) (sep_chain_wall b s) ?_
  have sep := sep_chain_wall b s'
  rw [adv] at sep
  linarith only [sep]

lemma chain_cover {k : ℕ} (le : cut T i b D ≤ cut T i (!b) D)
    (non : 0 ≤ cut T i b D) (hin : D.Inside T)
    (sep : ∀ j ≤ k, D.NoOverlap (T.chainDisc i j)) :
    D.r ≤ w (T.t i) ∨ foot (T.t i) (T.t i^(2*k)) ≤ cut T i b D := by
  have p := T.pos i
  have l := T.lt_one i
  induction k with
  | zero => right; simpa [foot]
  | succ k ih =>
    rcases ih (fun j hj => sep j (by omega)) with sm | prev
    · exact .inl sm
    rw [Nat.mul_succ,pow_add]
    by_cases r : cut T i b D ≤ foot (T.t i) (T.t i ^ (2*k) * T.t i^2)
    · left
      have next := sep (k+1) le_rfl
      rw [chainDisc,Nat.mul_succ,pow_add] at next
      exact (gap_step (pow_pos p _) le hin prev r (sep k (by omega)) next).trans
        (mul_le_of_le_one_left (wpos p).le (pow_le_one₀ p.le l.le))
    · exact .inr (le_of_not_ge r)

/-- Exhaustive upper bound in the entire complement of a chain packing.
No optimal packing or contact classification is assumed. -/
theorem free_radius {m : Counts} (fit : Fits T m D) :
    ∃ i, D.r ≤ w (T.t i) ∨ D.r ≤ (T.t i^2)^(m i + 1) := by
  obtain ⟨i,h1,h2⟩ := T.exists_cone D.centre
  obtain ⟨b,hb,lb⟩ : ∃ b, 0 ≤ cut T i b D ∧ cut T i b D ≤ cut T i (!b) D := by
    rcases le_total (cut T i false D) (cut T i true D) with c | c
    · exact ⟨false,h1,c⟩
    · exact ⟨true,h2,c⟩
  have se : ∀ j ≤ m i, D.NoOverlap (T.chainDisc i j) := by
    intro j hj
    cases j with
    | zero =>
      rw [chainDisc,Nat.mul_zero,pow_zero,cornerDisc_one]
      exact fit.2.2 none
    | succ j => exact fit.2.2 (some ⟨i,⟨j,hj⟩⟩)
  refine ⟨i,?_⟩
  rcases chain_cover lb hb fit.2.1 se with h | pos
  · exact .inl h
  right
  rw [pow_succ, ← pow_mul]
  exact beyond_head (pow_pos (T.pos i) (2*m i)) (T.pos i) (T.lt_one i)
    (sub_nonneg.mpr pos) (radius_depth fit.2.1) (depth_le lb _)
    (sep_chain_wall b (se _ le_rfl))

end
end MelissenBridge.Six
