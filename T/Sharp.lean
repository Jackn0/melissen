import T.Reserve

namespace MelissenBridge.Further
open Malfatti Triangle Six Model Ties

/-- Equality in the supporting-wall estimate uniquely locates the maximizer. -/
theorem primary_eq {x h r t : ℝ} (ht : 0 < t) (lt : t < 1)
    (hx : 0 ≤ x) (he : x ≤ 2*t)
    (low : r ≤ h) (high : 2*t*h ≤ 2*t-(1-t^2)*x)
    (left : (1+r)^2 ≤ x^2+(h-1)^2)
    (right : (t^2+r)^2 ≤ (2*t-x)^2 + (h-t^2)^2) (big : w t ≤ r) :
    r = w t ∧ x = 2*gap t ∧ h = w t := by
  have r0 := between_gap (a:=1) (by norm_num) ht hx (by simpa) low (by simpa)
    left (by simpa)
  rw [one_mul] at r0
  have eq := r0.antisymm big
  subst r
  have H : 2*t*h ≤ (2*t-x)*1+x*t^2 := by linarith only [high]
  have k := between_core hx he low H left right
  rw [w,gap,div_pow] at k
  have f : 0 < 1+t := by positivity
  field_simp at k
  have zero : ((1+t)*x-2*t)^2 ≤ 0 := by
    linarith only [k]
  have xc : x = 2*gap t := by
    have s := sq_eq_zero_iff.mp (zero.antisymm (sq_nonneg _))
    rw [gap,← mul_div_assoc,eq_div_iff f.ne']
    linarith only [s]
  have hh : h ≤ 1 := by
    apply le_of_mul_le_mul_left _ (show 0 < 2*t by positivity)
    have h1 : 0 ≤ 1-t^2 := by nlinarith
    linarith only [high,mul_nonneg h1 hx]
  have hv : (h-w t)*(2-h-w t) ≤ 0 := by
    rw [xc] at left
    unfold w at *
    linarith only [left]
  refine ⟨rfl,xc,le_antisymm ?_ low⟩
  by_contra! v
  exact (mul_pos (sub_pos.mpr v) (by linarith only [hh,v] : 0 < 2-h-w t)).not_ge hv

variable {T : Triangle} {i : Fin 3} {b : Bool} {D : Disc}

lemma at_gap (le : cut T i b D ≤ cut T i (!b) D)
    (hin : D.Inside T) (left : 0 ≤ cut T i b D)
    (right : cut T i b D ≤ foot (T.t i) (1*T.t i^2))
    (u : D.NoOverlap (T.cornerDisc i 1))
    (v : D.NoOverlap (T.cornerDisc i (1*T.t i^2)))
    (big : w (T.t i) ≤ D.r) : D = extra T i b := by
  have p := T.pos i
  have l := T.lt_one i
  have h1 : foot (T.t i) 1 = 0 := by simp [foot]
  have h2 : foot (T.t i) (1*T.t i^2) = 2*T.t i := by rw [advance p l,h1]; ring
  have a := depth_le le 1
  have u' := sep_chain_wall b u
  have v' := sep_chain_wall b v
  rw [h1] at a u'
  rw [h2] at right v'
  obtain ⟨r,x,h⟩ := primary_eq p l left right (radius_depth hin)
    (by linarith only [a]) (by simpa using u') (by linarith only [v']) big
  apply coordinates (T:=T) (i:=i) (b:=b) r
  · rw [x,extra_cut,ite_eq_left rfl,zero_add]
  · rw [h,depth,extra_touch]; ring

/-- An occupied edge of the chain either forces its primary gap or forces
a radius strictly below the primary gap, including at a shared endpoint. -/
lemma exact_cover {k : ℕ} (le : cut T i b D ≤ cut T i (!b) D)
    (non : 0 ≤ cut T i b D) (hin : D.Inside T)
    (sep : ∀ j ≤ k, D.NoOverlap (T.chainDisc i j)) (big : w (T.t i) ≤ D.r) :
    D = extra T i b ∨ foot (T.t i) (T.t i^(2*k)) ≤ cut T i b D := by
  have p := T.pos i
  have l := T.lt_one i
  induction k with
  | zero => right;simpa [foot]
  | succ k ih =>
    rcases ih (fun j hj => sep j (by omega)) with e | prev
    · exact .inl e
    rw [Nat.mul_succ,pow_add]
    by_cases r : cut T i b D ≤ foot (T.t i) (T.t i ^ (2*k) * T.t i^2)
    · have next := sep (k+1) le_rfl
      rw [chainDisc,Nat.mul_succ,pow_add] at next
      by_cases z : k = 0
      · subst k
        rw [mul_zero,pow_zero] at next r
        have e := sep 0 (by omega)
        rw [chainDisc,mul_zero,pow_zero] at e
        exact .inl (at_gap le hin non r e next big)
      have f := gap_step (pow_pos p _) le hin prev r (sep k (by omega)) next
      have lt : T.t i^(2*k) < 1 := pow_lt_one₀ p.le l (by omega)
      exact ((mul_lt_of_lt_one_left (wpos p) lt).not_ge (big.trans f)).elim
    · exact .inr (le_of_not_ge r)

end MelissenBridge.Further
