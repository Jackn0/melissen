import Six.Support
namespace MelissenBridge.Cells
open Malfatti Six Model

def sumSq (pick : Tile → Pixel) : List Tile → ℕ
  | [] => 0
  | t::l => (pick t).r^2 + sumSq pick l

def below (j : Jet) (c x y : ℕ) : Bool :=
  decide (j.den*c + scale^2 * (j.pen+j.nx*x+j.ny*y) ≤
    scale^2 * (j.base+j.px*x+j.py*y))

def corners (r : Rect) (j : Jet) (l : List Tile) : Bool :=
  decide (0 < j.den) &&
  below j (sumSq Tile.a l) r.l r.d && below j (sumSq Tile.b l) r.h r.d &&
  below j (sumSq Tile.c l) r.l r.e && below j (sumSq Tile.d l) r.h r.e

noncomputable def estimate (u v : ℝ) (l : List Tile) :=
  interp u v (sumSq Tile.a l) (sumSq Tile.b l) (sumSq Tile.c l) (sumSq Tile.d l)

variable {u v : ℝ} {T : Triangle} {r : Rect} {j : Jet} {l : List Tile} {n : ℕ} {q : Budget}

lemma radius (t : Tile) (u v : ℝ) :
    (scale:ℝ)*(render u v t).r = interp u v t.a.r t.b.r t.c.r t.d.r := by
  have h := spos
  simp only [render,blend,interp,read,mix]
  field_simp

lemma estimated (l : List Tile) (hu : UnitI u) (hv : UnitI v) :
    (scale:ℝ)^2 * area (l.map (render u v)) ≤ estimate u v l := by
  induction l with
  | nil => simp [estimate,area,sumSq,interp,mix]
  | cons t l ih =>
    have a := quad hu hv t.a.r t.b.r t.c.r t.d.r
    rw [← radius, mul_pow] at a
    rw [List.map_cons,area_cons]
    simp only [estimate,interp,mix,sumSq] at ih a ⊢
    push_cast
    linarith only [ih,a]

lemma at_corner {c x y : ℕ} (b : below j c x y = true) :
    (j.den:ℝ)*c ≤ (scale:ℝ)^2 * affine j x y := by
  rw [affine,mul_sub,le_sub_iff_add_le]
  exact_mod_cast of_decide_eq_true b

lemma interp_mul (u v k a b c d : ℝ) :
    k * interp u v a b c d = interp u v (k*a) (k*b) (k*c) (k*d) := by
  unfold interp mix
  ring

lemma four_corners (p : Param T r u v) (ok : corners r j l = true) :
    (j.den:ℝ) * estimate u v l ≤ (scale:ℝ)^2 * affine j (X T) (Y T) := by
  simp only [corners,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨⟨_,a⟩,b⟩,c⟩,d⟩ := ok
  rw [estimate,p.horizontal,p.vertical,← affine_mix,interp_mul,interp_mul]
  exact interp_mono p.hu p.hv (at_corner a) (at_corner b) (at_corner c) (at_corner d)

theorem cost_bound (p : Param T r u v) (h : Here r T) (size : n ≤ 6)
    (total : q.a+q.b+q.c+q.k+1 = n) (ok : corners r (jet r q) l = true) :
    area (l.map (render u v)) ≤ goal T n := by
  have pos : 0 < (jet r q).den := by
    simp only [corners,Bool.and_eq_true,decide_eq_true_eq] at ok
    exact ok.1.1.1.1
  have d : 0 < ((jet r q).den : ℝ) := by exact_mod_cast pos
  have x := mul_le_mul_of_nonneg_left (estimated l p.hu p.hv) d.le
  have y := four_corners p ok
  have z := mul_le_mul_of_nonneg_left (jet_sound h size total) (sq_nonneg (scale:ℝ))
  apply le_of_mul_le_mul_left _ (mul_pos d (sq_pos_of_pos spos))
  linarith only [x,y,z]

end MelissenBridge.Cells
