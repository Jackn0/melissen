import T.FirstTen

/-! Invert at the point of tangency with a fixed line. The signed
one-dimensional coordinates of circles tangent to the base circle
are unit-separated, with equality at contact. -/
namespace MelissenBridge.FourContact
open Malfatti Triangle Six Variational
variable {T : Triangle} {w : Fin 3} {A B C D : Disc}

noncomputable def foot (T : Triangle) (w : Fin 3) (A : Disc) :=
  cross (T.normal w) A.centre

noncomputable def invCoord (T : Triangle) (w : Fin 3) (A B : Disc) :=
  (foot T w B - foot T w A)/(2*B.r)

lemma distance (aw : TouchesSide T A w) (bw : TouchesSide T B w) :
    (A.r-B.r)^2 + (foot T w A-foot T w B)^2 = (A.x-B.x)^2+(A.y-B.y)^2 := by
  have f := frame _ (T.dot_normal_self w) A B
  unfold TouchesSide at aw bw
  have e : dot (T.normal w) A.centre - dot (T.normal w) B.centre = -(A.r-B.r) := by
    linarith only [aw,bw]
  rw [e,neg_sq] at f
  exact f

lemma dist_eq (aw : TouchesSide T A w) (bw : TouchesSide T B w)
    (ab : Touches A B) :
    (foot T w A-foot T w B)^2 = 4*A.r*B.r := by
  unfold Touches at ab
  linarith only [ab,distance aw bw]

lemma inv_sq (b : 0 < B.r) (aw : TouchesSide T A w) (bw : TouchesSide T B w)
    (ab : Touches A B) : B.r * (invCoord T w A B)^2 = A.r := by
  unfold invCoord
  field_simp
  linarith only [dist_eq aw bw ab]

lemma identity (b : 0 < B.r) (c : 0 < C.r) (aw : TouchesSide T A w)
    (bw : TouchesSide T B w) (cw : TouchesSide T C w)
    (ab : Touches A B) (ac : Touches A C) :
    4*B.r*C.r*(invCoord T w A B-invCoord T w A C)^2 = (foot T w B - foot T w C)^2 := by
  unfold invCoord
  field_simp
  linear_combination 4*(C.r-B.r)*C.r*(dist_eq aw bw ab) + 4*(B.r-C.r)*B.r*(dist_eq aw cw ac)

lemma inv_touch (b : 0 < B.r) (c : 0 < C.r) (aw : TouchesSide T A w)
    (bw : TouchesSide T B w) (cw : TouchesSide T C w)
    (ab : Touches A B) (ac : Touches A C) (bc : Touches B C) :
    (invCoord T w A B-invCoord T w A C)^2 = 1 := by
  apply mul_left_cancel₀ (show 4*B.r*C.r ≠ 0 by positivity)
  rw [identity b c aw bw cw ab ac,dist_eq bw cw bc,mul_one]

lemma inv_ne (c : 0 < C.r) (d : 0 < D.r) (aw : TouchesSide T A w)
    (cw : TouchesSide T C w) (dw : TouchesSide T D w)
    (ac : Touches A C) (ad : Touches A D) (cd : C.NoOverlap D) :
    invCoord T w A C ≠ invCoord T w A D := by
  intro h
  have e := identity c d aw cw dw ac ad
  rw [h,sub_self] at e
  unfold Disc.NoOverlap at cd
  linarith only [mul_pos c d,distance cw dw,e,cd]

lemma small_end {a c d z : ℝ} (pa : 0 < a) (pd : 0 < d)
    (z1 : 1 ≤ z) (ce : c*(z-1)^2 = a) (de : d*(z+1)^2 = a) :
    125*d^2 ≤ a^2+c^2 := by
  have np : z-1 ≠ 0 := by
    intro h;rw [h] at ce;linarith only [pa,ce]
  have pos := sq_pos_of_ne_zero np
  have q : 0 ≤ 2*a*(z-2)^2*(z^2+4*z-3) :=
    mul_nonneg (by positivity) (by linarith only [z1,sq_nonneg z])
  have b : 27*d ≤ 2*a+c := by
    apply le_of_mul_le_mul_right _ (mul_pos pos (show 0 < (z+1)^2 by positivity))
    linarith only [q,congrArg (fun u => u*(z+1)^2) ce,congrArg (fun u => u*(z-1)^2) de]
  linarith only [pow_le_pow_left₀ (show 0 ≤ 27*d by positivity) b 2,
    sq_nonneg (a-2*c),sq_nonneg d]


lemma dispatch {b c d x y z : ℝ} (pc : 0 < c) (pd : 0 < d) (pb : 0 < b)
    (hi : 1 ≤ x)
    (ce : c*y^2 = b) (de : d*z^2 = b) (xy : (x-y)^2 = 1)
    (xz : (x-z)^2 = 1) (ne : y ≠ z) :
    125*d^2 ≤ b^2+c^2 ∨ 125*c^2 ≤ b^2+d^2 := by
  have either (u : ℝ) (h : (x-u)^2 = 1) : u = x-1 ∨ u = x+1 := by
    have v : (u-(x-1))*(u-(x+1)) = 0 := by linarith only [h]
    simpa only [mul_eq_zero,sub_eq_zero] using v
  rcases either _ xy with rfl|rfl <;> rcases either _ xz with rfl|rfl
  · exact (ne rfl).elim
  · exact .inl (small_end pb pd hi ce de)
  · exact .inr (small_end pb pc hi de ce)
  · exact (ne rfl).elim

lemma fork_small (a : 0 < A.r) (b : 0 < B.r) (c : 0 < C.r) (d : 0 < D.r)
    (ord : B.r ≤ A.r)
    (aw : TouchesSide T A w) (bw : TouchesSide T B w)
    (cw : TouchesSide T C w) (dw : TouchesSide T D w)
    (ab : Touches A B) (ac : Touches A C) (ad : Touches A D)
    (bc : Touches B C) (bd : Touches B D) (cd : C.NoOverlap D) :
    125*D.r^2 ≤ A.r^2+C.r^2 ∨ 125*C.r^2 ≤ A.r^2+D.r^2 := by
  have x := inv_sq b aw bw ab
  have g : 1 ≤ (invCoord T w A B)^2 := by
    apply le_of_mul_le_mul_left _ b
    rwa [x,mul_one]
  have ce := inv_sq c aw cw ac
  have de := inv_sq d aw dw ad
  have f := inv_touch b c aw bw cw ab ac bc
  have h := inv_touch b d aw bw dw ab ad bd
  have ne := inv_ne c d aw cw dw ac ad cd
  rcases le_or_gt 1 (invCoord T w A B) with hi|hi
  · exact dispatch c d a hi ce de f h ne
  · have lo : 1 ≤ -invCoord T w A B := by nlinarith
    apply dispatch c d a lo (y:=-invCoord T w A C) (z:=-invCoord T w A D)
    · rwa [neg_sq]
    · rwa [neg_sq]
    · linarith only [f]
    · linarith only [h]
    · exact fun e => ne (neg_injective e)

end MelissenBridge.FourContact
