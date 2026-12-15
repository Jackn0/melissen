import T.MicroProof
namespace MelissenBridge.Lanes
open Malfatti Model Further Cells Graphs Accel

local infixl:65 " ⊕ₙ " => Nat.add
local infixl:70 " ⊗ₙ " => Nat.mul
local infix:50 " ≤ₙ " => Nat.ble

def radix : ℕ := 340282366920938463463374607431768211456
def shield : ℕ := 776259046150354467574489744231251277630724228867159403178846604815875622005641761323028455678162622246692605855233634680252140821644560815853375746129327144511652628901627809420298616609593247942623597289323034053760788333978451968
def append (a b : ℕ) := a ⊕ₙ radix⊗ₙb
def line (a b c d e : ℕ) := append a (append b (append c (append d e)))
def total (k : Coef) := k.p ⊕ₙ k.q ⊕ₙ k.s ⊕ₙ k.t
def limit (t : Curve) :=
  total t.a ⊕ₙ total t.b ⊕ₙ total t.c ⊕ₙ total t.d ⊕ₙ total t.e ≤ₙ 18446744073709551616

def stripe (t : Curve) : Coef :=
  ⟨line t.a.p t.b.p t.c.p t.d.p t.e.p,
   line t.a.q t.b.q t.c.q t.d.q t.e.q,
   line t.a.s t.b.s t.c.s t.d.s t.e.s,
   line t.a.t t.b.t t.c.t t.d.t t.e.t⟩

def lift (a b : Pixel) : Pixel := ⟨append a.r b.r, append a.x b.x, append a.y b.y⟩

def product (neg : Bool) (a : Pixel) (k : Coef) : ℕ × ℕ :=
  let s := if neg then k.t else k.s
  let t := if neg then k.s else k.t
  let h := append bias bias
  let g := append scale scale
  (k.p⊗ₙa.x ⊕ₙ 3⊗ₙk.q⊗ₙh ⊕ₙ s⊗ₙa.y ⊕ₙ t⊗ₙh ⊕ₙ (k.p⊕ₙk.q)⊗ₙa.r,
   k.p⊗ₙh ⊕ₙ 3⊗ₙk.q⊗ₙa.x ⊕ₙ s⊗ₙh ⊕ₙ t⊗ₙa.y ⊕ₙ (k.p⊕ₙk.q)⊗ₙg)

def compare (p : ℕ × ℕ) :=
  Nat.beq (Nat.land (Nat.sub (Nat.add p.1 shield) p.2) shield) shield

def validate (neg : Bool) (t : Curve) (x y : Pixel) :=
  compare (product neg (lift x y) (stripe t))

def wall (r : Rect) (t : Tile) (k : ℕ) : Bool :=
  if k == 0 then base t.a && base t.b && base t.c && base t.d
  else if k == 1 then
    limit (polar grid r.l r.h) &&
    validate false (polar grid r.l r.h) t.a t.b &&
    validate false (polar grid r.l r.h) t.c t.d
  else
    limit (polar grid r.d r.e) &&
    validate true (polar grid r.d r.e) t.a t.c &&
    validate true (polar grid r.d r.e) t.b t.d

def edge (r : Rect) (w : ℕ) (e : ℕ × ℕ) : Bool :=
  let a := atTile w e.1
  let b := atTile w e.2
  if e.1 ≤ₙ 2 then Lanes.wall r b e.1
  else Accel.hit a.a b.a && Accel.hit a.b b.b && Accel.hit a.c b.c && Accel.hit a.d b.d

def check (n : ℕ) (g : Graph) : Rect → Raw → Bool
  | r, .empty => outside r
  | r, .leaf q w =>
      (q.a+q.b+q.c+q.k+1 == n) &&
      decide (q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 4) &&
      corners r (Rich.jet r q) (Accel.pack n w) && g.all (Lanes.edge r w)
  | r, .wide a b => Lanes.check n g (left r) a && Lanes.check n g (right r) b
  | r, .high a b => Lanes.check n g (bottom r) a && Lanes.check n g (top r) b

def verified (n : ℕ) (g : Graph) (c : Raw) :=
  g.all (Accel.valid n) && Lanes.check n g domain c

end MelissenBridge.Lanes
