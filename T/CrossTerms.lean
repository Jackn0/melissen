import T.NineDigits
namespace MelissenBridge.Simd
open Cells

def cross (x y z t : Pixel) : ℕ × ℕ :=
  ((x.r+y.r)*(z.r+t.r) + 2*x.x*t.x + 2*x.y*t.y,
    x.x*z.x + y.x*t.x + x.y*z.y + y.y*t.y)

def cost (x y : Pixel) := cross x y x y
def mix2 (x y z t : Pixel) := plus (cross x y z t) (cross z t x y)
def amount (p : ℕ × ℕ) := p.1 ≤ 2^72 ∧ p.2 ≤ 2^72

variable {x y z t : Pixel} {p q u v : ℕ × ℕ}

lemma small (hx : Lanes.Small x) (hy : Lanes.Small y)
    (hz : Lanes.Small z) (ht : Lanes.Small t) : amount (cross x y z t) := by
  obtain ⟨xr,xx,xy⟩ := hx
  obtain ⟨yr,yx,yy⟩ := hy
  obtain ⟨zr,zx,zy⟩ := hz
  obtain ⟨tr,tx,ty⟩ := ht
  simp only [amount,cross]
  constructor
  · apply le_trans (b:=(4294967296+4294967296)*(4294967296+4294967296) +
      2*4294967296*4294967296 + 2*4294967296*4294967296)
    · gcongr
    · decide
  · apply le_trans (b:=4294967296*4294967296 + 4294967296*4294967296 +
      4294967296*4294967296 + 4294967296*4294967296)
    · gcongr
    · decide

lemma one (hx : Lanes.Small x) (hy : Lanes.Small y) : Sized (cost x y) := by
  have h := small hx hy hx hy
  unfold amount at h
  unfold Sized cost half
  omega

def sumOK (a : ℕ × ℕ) := a.1 ≤ 2^74 ∧ a.2 ≤ 2^74
lemma two (hx : Lanes.Small x) (hy : Lanes.Small y)
    (hz : Lanes.Small z) (ht : Lanes.Small t) : sumOK (mix2 x y z t) := by
  have h := small hx hy hz ht
  have f := small hz ht hx hy
  unfold amount at h f
  simp only [sumOK,mix2,plus]
  omega

lemma sumOK.valid (h : sumOK p) : Sized p := by
  unfold sumOK at h
  unfold Sized half
  omega

lemma sumOK.pair (h : sumOK p) (g : sumOK q) : Sized (plus p q) := by
  unfold sumOK at h g
  simp only [Sized,half,plus]
  omega

def layout (a b : Tile) :=
  pack9 (cost a.a b.a) (mix2 a.a b.a a.b b.b) (cost a.b b.b) (mix2 a.a b.a a.c b.c)
   (plus (mix2 a.a b.a a.d b.d) (mix2 a.b b.b a.c b.c))
   (mix2 a.b b.b a.d b.d) (cost a.c b.c) (mix2 a.c b.c a.d b.d) (cost a.d b.d)

theorem compare_cost (a b : Tile)
    (h : Lanes.Small a.a) (i : Lanes.Small a.b) (j : Lanes.Small a.c) (k : Lanes.Small a.d)
    (l : Lanes.Small b.a) (m : Lanes.Small b.b) (n : Lanes.Small b.c) (o : Lanes.Small b.d)
    (ok : Simd.compare (layout a b) = true) :
    (Accel.hit a.a b.a && Accel.hit a.b b.b && Accel.hit a.c b.c && Accel.hit a.d b.d) = true := by
  have g := unpack (one h l) (two h l i m).valid (one i m) (two h l j n).valid
    ((two h l k o).pair (two i m j n)) (two i m k o).valid (one j n)
    (two j n k o).valid (one k o) ok
  simp only [Accel.hit,Bool.and_eq_true,Nat.ble_eq]
  exact ⟨⟨⟨g.1,g.2.1⟩,g.2.2.1⟩,g.2.2.2⟩
end MelissenBridge.Simd
