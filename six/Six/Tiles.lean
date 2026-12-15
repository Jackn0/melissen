import Six.Rect
namespace MelissenBridge.Cells
open Malfatti Reverse

/-! Coordinates are stored with a nonnegative integer bias. No sign or
rounding claim about an external solver is used by the decoder. -/

structure Pixel where
  r : ℕ
  x : ℕ
  y : ℕ

structure Tile where
  a : Pixel
  b : Pixel
  c : Pixel
  d : Pixel

def zeroP : Pixel := ⟨0,0,0⟩
def zeroT : Tile := ⟨zeroP,zeroP,zeroP,zeroP⟩

noncomputable def read (z : Pixel) : Disc :=
  ⟨((z.x:ℝ)-bias)/scale,((z.y:ℝ)-bias)/scale,z.r/(scale:ℝ)⟩

noncomputable def render (u v : ℝ) (t : Tile) :=
  blend v (blend u (read t.a) (read t.b)) (blend u (read t.c) (read t.d))

def hit (a b : Pixel) : Bool :=
  decide (a.x*a.x + b.x*b.x + a.y*a.y + b.y*b.y ≤
    (a.r+b.r)*(a.r+b.r) + 2*a.x*b.x + 2*a.y*b.y)

def hitBase (a : Pixel) : Bool := decide (scale+bias ≤ a.x+a.r)

def overlap (p q : Tile) : Bool :=
  hit p.a q.a && hit p.b q.b && hit p.c q.c && hit p.d q.d

def touchBase (p : Tile) : Bool :=
  hitBase p.a && hitBase p.b && hitBase p.c && hitBase p.d

variable {u v : ℝ} {T : Triangle} {a b : Pixel} {p q : Tile}

theorem hit_sound (ok : hit a b = true) : Cross (read a) (read b) := by
  have s := spos
  have e : (a.x:ℝ)*a.x + b.x*b.x + a.y*a.y + b.y*b.y ≤
      ((a.r:ℝ)+b.r)*(a.r+b.r) + 2*a.x*b.x + 2*a.y*b.y := by
    exact_mod_cast of_decide_eq_true ok
  simp only [Cross,read]
  refine ⟨by positivity,?_⟩
  field_simp
  linarith only [e]

theorem base_sound (ok : hitBase a = true) : Reach T (read a) 0 := by
  have h : (scale:ℝ)+bias ≤ (a.x:ℝ)+a.r := by exact_mod_cast of_decide_eq_true ok
  have s := spos
  simp [Reach,read,Disc.centre,dot]
  field_simp
  linarith only [h]

theorem overlap_sound (hu : UnitI u) (hv : UnitI v) (ok : overlap p q = true) :
    Cross (render u v p) (render u v q) := by
  simp only [overlap,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨a,b⟩,c⟩,d⟩ := ok
  exact mix_cross hv (mix_cross hu (hit_sound a) (hit_sound b))
    (mix_cross hu (hit_sound c) (hit_sound d))

theorem touchBase_sound (hu : UnitI u) (hv : UnitI v) (ok : touchBase p = true) :
    Reach T (render u v p) 0 := by
  simp only [touchBase,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨a,b⟩,c⟩,d⟩ := ok
  exact mix_reach hv (mix_reach hu (base_sound a) (base_sound b))
    (mix_reach hu (base_sound c) (base_sound d))

end MelissenBridge.Cells
