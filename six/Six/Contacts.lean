import Six.Path
import Modules.Rigidity.Count
namespace MelissenBridge.Sweep
open Malfatti Triangle Variational
variable {T : Triangle} {n : ℕ} {A B C : Disc} {x y : ℝ}

def covers (D : Disc) (x y : ℝ) := (x-D.x)^2 + (y-D.y)^2 ≤ D.r^2

lemma meet (a : 0 < A.r) (b : 0 < B.r) (dis : A.NoOverlap B)
    (p : covers A x y) (q : covers B x y) :
    B.r*(x-A.x)+A.r*(x-B.x) = 0 ∧ B.r*(y-A.y)+A.r*(y-B.y) = 0 ∧
    (x-A.x)^2 + (y-A.y)^2 = A.r^2 := by
  let u := B.r*(x-A.x)+A.r*(x-B.x)
  let v := B.r*(y-A.y)+A.r*(y-B.y)
  have bound : u^2 + v^2 ≤ (A.r+B.r)*B.r*((x-A.x)^2+(y-A.y)^2-A.r^2) := by
    unfold covers at q
    unfold Disc.NoOverlap at dis
    dsimp [u,v]
    linarith only [mul_le_mul_of_nonneg_left dis (mul_pos a b).le,
      mul_le_mul_of_nonneg_left q (mul_pos (add_pos a b) a).le]
  change u = 0 ∧ v = 0 ∧ _
  have e := mul_nonpos_of_nonneg_of_nonpos (mul_pos (add_pos a b) b).le (sub_nonpos.mpr p)
  have a1 := sq_nonneg u
  have a2 := sq_nonneg v
  have le := bound.trans e
  refine ⟨sq_eq_zero_iff.mp (by linarith only [a1,a2,le]),
    sq_eq_zero_iff.mp (by linarith only [a1,a2,le]),le_antisymm p ?_⟩
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_right ((add_nonneg a1 a2).trans bound)
    (mul_pos (add_pos a b) b))

lemma no_three (a : 0 < A.r) (b : 0 < B.r) (c : 0 < C.r)
    (ab : A.NoOverlap B) (ac : A.NoOverlap C) (bc : B.NoOverlap C)
    (p : covers A x y) (q : covers B x y) (r : covers C x y) : False := by
  obtain ⟨ux,uy,ar⟩ := meet a b ab p q
  obtain ⟨vx,vy,_⟩ := meet a c ac p r
  obtain ⟨wx,wy,_⟩ := meet b c bc q r
  have hx : x - A.x = 0 := by
    apply mul_left_cancel₀ (show 2*B.r*C.r ≠ 0 by positivity)
    linear_combination C.r*ux + B.r*vx - A.r*wx
  have hy : y - A.y = 0 := by
    apply mul_left_cancel₀ (show 2*B.r*C.r ≠ 0 by positivity)
    linear_combination C.r*uy + B.r*vy - A.r*wy
  rw [hx,hy] at ar
  linarith only [ar, sq_pos_of_pos a]

lemma contact_point (a : 0 < A.r) (b : 0 < B.r) (ab : Touches A B) :
    ∃ x y, covers A x y ∧ covers B x y := by
  have s := add_pos a b
  unfold Touches at ab
  refine ⟨(B.r*A.x+A.r*B.x)/(A.r+B.r),(B.r*A.y+A.r*B.y)/(A.r+B.r),?_,?_⟩
  · unfold covers
    apply le_of_eq
    field_simp
    linear_combination -A.r^2*ab
  · unfold covers
    apply le_of_eq
    field_simp
    linear_combination -B.r^2*ab

/-- Moving vertically towards the centre from a point of a disc
cannot hit a second disc until the initial point itself. -/
lemma clear (a : 0 < A.r) (c : 0 < C.r) (ac : A.NoOverlap C)
    (p : covers A x y) (r : covers C x C.y) (neq : C.y ≠ y) :
    C.y < min A.y y ∨ max A.y y < C.y := by
  by_contra! bad
  have f : (C.y-A.y)^2 < (y-A.y)^2 := by
    rcases lt_or_gt_of_ne neq with h|h
    · have l : A.y ≤ C.y := (min_le_iff.mp bad.1).resolve_right h.not_ge
      exact pow_lt_pow_left₀ (by linarith) (by linarith) (by decide)
    · have l : C.y ≤ A.y := (le_max_iff.mp bad.2).resolve_right h.not_ge
      rw [← neg_sq (C.y-A.y), ← neg_sq (y-A.y)]
      exact pow_lt_pow_left₀ (by linarith) (by linarith) (by decide)
  unfold covers at p
  have t := meet a c ac (x:=x) (y:=C.y) (by unfold covers; linarith only [f,p]) r
  linarith only [t.2.2,p,f]

lemma between (a : 0 < A.r) (b : 0 < B.r) (c : 0 < C.r)
    (ab : A.NoOverlap B) (ac : A.NoOverlap C) (bc : B.NoOverlap C)
    (p : covers A x y) (q : covers B x y) (r : covers C x C.y)
    (lo : min A.y B.y ≤ C.y) (hi : C.y ≤ max A.y B.y) : False := by
  have ne : C.y ≠ y := by rintro h; subst y; exact no_three a b c ab ac bc p q r
  have h := clear a c ac p r ne
  have g := clear b c bc q r ne
  simp only [lt_min_iff,max_lt_iff,min_le_iff,le_max_iff] at h g lo hi
  rcases h with h|h <;> rcases g with g|g <;> rcases lo with lo|lo <;>
    rcases hi with hi|hi <;> linarith only [h.1,h.2,g.1,g.2,lo,hi]

end MelissenBridge.Sweep
