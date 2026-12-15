import Six.Allowance

/-! Rigidity of the step attaining a chain head above the side-gap radius.
This proof uses no classification of optimal packings. -/
namespace MelissenBridge.Ties
open Malfatti Triangle Six
variable {T : Triangle} {m : Counts} {D E : Disc} {i : Fin 3} {b : Bool}

lemma coordinates (hr : D.r = E.r) (hc : cut T i b D = cut T i b E)
    (hd : depth T i b D = depth T i b E) : D = E := by
  have e := (cut_frame T i b D E).symm
  have h : dot (T.normal (side i b)) D.centre = dot (T.normal (side i b)) E.centre :=
    sub_right_injective hd
  rw [h,hc] at e
  have x : D.x = E.x := by
    apply sub_eq_zero.mp
    apply sq_eq_zero_iff.mp
    linarith only [e,sq_nonneg (D.x-E.x),sq_nonneg (D.y-E.y)]
  have y : D.y = E.y := by
    apply sub_eq_zero.mp
    apply sq_eq_zero_iff.mp
    linarith only [e,sq_nonneg (D.x-E.x),sq_nonneg (D.y-E.y)]
  cases D; cases E; simp_all only

lemma choose_side (T : Triangle) (D : Disc) :
    ∃ i b, 0 ≤ cut T i b D ∧ cut T i b D ≤ cut T i (!b) D := by
  obtain ⟨i,h1,h2⟩ := T.exists_cone D.centre
  rcases le_total (cut T i false D) (cut T i true D) with c|c
  · exact ⟨i,false,h1,c⟩
  · exact ⟨i,true,h2,c⟩

lemma first_forced (h : Largest T [] D) : D = incircle := by
  have r : D.r = 1 := le_antisymm (Disc.radius_le_one h.1.2.1) (h.2 incircle first.1)
  obtain ⟨i,b,g,le⟩ := choose_side T D
  have p := T.pos i
  have l := T.lt_one i
  have q : 0 < 1 - T.t i^2 := by nlinarith
  have u := cut_high T i b D le
  have s : dot (T.normal (side i b)) D.centre ≤ 0 := by linarith only [h.1.2.1 (side i b),r]
  have cp : cut T i b D = 0 := by
    apply le_antisymm _ g
    exact nonpos_of_mul_nonpos_right (u.trans (mul_nonpos_of_nonneg_of_nonpos
      (show 0 ≤ 2*T.t i by positivity) s)) q
  have dp : dot (T.normal (side i b)) D.centre = 0 := by
    exact le_antisymm s (nonneg_of_mul_nonneg_right ((mul_nonneg q.le g).trans u) (by positivity))
  apply coordinates (T:=T) (i:=i) (b:=b) r
  · rw [cp]
    cases b <;> simp [cut,incircle,cross,Disc.centre]
  · rw [depth,depth,dp]
    simp [incircle,dot,Disc.centre]

lemma head_case {a t x h r : ℝ} (ha : 0 < a) (ht : 0 < t) (lt : t < 1)
    (hx : 0 ≤ x) (low : r ≤ h) (high : 2*t*h ≤ 2*t*a-(1-t^2)*x)
    (sep : (a+r)^2 ≤ x^2+(h-a)^2) (big : a*t^2 ≤ r) :
    r = a*t^2 ∧ x = 2*a*t ∧ h = a*t^2 := by
  have r0 := (beyond_head ha ht lt hx low high sep).antisymm big
  subst r
  have d : 0 < 1-t^2 := by nlinarith
  have le : h ≤ a := by
    apply le_of_mul_le_mul_left _ (show 0 < 2*t by positivity)
    linarith only [high,mul_nonneg d.le hx]
  have s : (2*a*t)^2 ≤ x^2 := by
    nlinarith only [sep,mul_nonneg (sub_nonneg.mpr low)
      (show 0 ≤ 2*a-h-a*t^2 by linarith only [le,low])]
  have xl := (sq_le_sq₀ (show 0 ≤ 2*a*t by positivity) hx).mp s
  have xu : x ≤ 2*a*t := by
    apply le_of_mul_le_mul_left _ d
    linarith only [high,mul_le_mul_of_nonneg_left low (show 0 ≤ 2*t by positivity)]
  refine ⟨rfl,le_antisymm xu xl,le_antisymm ?_ low⟩
  apply le_of_mul_le_mul_left _ (show 0 < 2*t by positivity)
  linarith only [high,mul_le_mul_of_nonneg_left xl d.le]

lemma head_exact (fit : Fits T m D) (le : cut T i b D ≤ cut T i (!b) D)
    (lo : foot (T.t i) (T.t i^(2*m i)) ≤ cut T i b D)
    (sep : D.NoOverlap (T.chainDisc i (m i))) (ge : (head T m i).r ≤ D.r) :
    D = head T m i := by
  rw [head,chainDisc_r,Nat.mul_succ,pow_add] at ge
  obtain ⟨hr,hc,hd⟩ := head_case (pow_pos (T.pos i) (2*m i)) (T.pos i) (T.lt_one i)
    (sub_nonneg.mpr lo) (radius_depth fit.2.1) (depth_le le _)
    (sep_chain_wall b sep) ge
  rw [head,chainDisc,Nat.mul_succ,pow_add]
  apply coordinates (T:=T) (i:=i) (b:=b) hr
  · rw [foot_eq,advance (T.pos i) (T.lt_one i)]
    linarith only [hc]
  · rw [hd,depth,side_touch]; ring

end MelissenBridge.Ties
