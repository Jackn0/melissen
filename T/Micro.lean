import T.Rich
import T.Packed
namespace MelissenBridge.Accel
open Malfatti Triangle Six Model Further Cells Graphs

local infixl:65 " ⊕ₙ " => Nat.add
local infixl:70 " ⊗ₙ " => Nat.mul
local infix:50 " ≤ₙ " => Nat.ble

def hit (a b : Pixel) : Bool :=
  a.x⊗ₙa.x ⊕ₙ b.x⊗ₙb.x ⊕ₙ a.y⊗ₙa.y ⊕ₙ b.y⊗ₙb.y ≤ₙ
    (a.r⊕ₙb.r)⊗ₙ(a.r⊕ₙb.r) ⊕ₙ 2⊗ₙa.x⊗ₙb.x ⊕ₙ 2⊗ₙa.y⊗ₙb.y

def base (a : Pixel) : Bool := 1140850688 ≤ₙ a.x⊕ₙa.r

def weight (neg : Bool) (a : Pixel) (k : Coef) : ℕ × ℕ :=
  let s := if neg then k.t else k.s
  let t := if neg then k.s else k.t
  (k.p⊗ₙa.x ⊕ₙ 3⊗ₙk.q⊗ₙbias ⊕ₙ s⊗ₙa.y ⊕ₙ t⊗ₙbias ⊕ₙ (k.p⊕ₙk.q)⊗ₙa.r,
   k.p⊗ₙbias ⊕ₙ 3⊗ₙk.q⊗ₙa.x ⊕ₙ s⊗ₙbias ⊕ₙ t⊗ₙa.y ⊕ₙ (k.p⊕ₙk.q)⊗ₙscale)

def same (p : ℕ × ℕ) := p.2 ≤ₙ p.1
def both (p q : ℕ × ℕ) := p.2 ⊕ₙ q.2 ≤ₙ p.1 ⊕ₙ q.1

def certify (neg : Bool) (t : Curve) (x y : Pixel) : Bool :=
  let a := weight neg x
  let b := weight neg y
  same (a t.a) && both (a t.b) (b t.a) && both (a t.c) (b t.b) &&
  both (a t.d) (b t.c) && both (a t.e) (b t.d) && same (b t.e)

def wall (r : Rect) (t : Tile) (k : ℕ) : Bool :=
  if k == 0 then base t.a && base t.b && base t.c && base t.d
  else if k == 1 then
    certify false (polar grid r.l r.h) t.a t.b &&
    certify false (polar grid r.l r.h) t.c t.d
  else
    certify true (polar grid r.d r.e) t.a t.c &&
    certify true (polar grid r.d r.e) t.b t.d

def pixel (w : ℕ) : Pixel :=
  ⟨Nat.mod w 4294967296, Nat.mod (Nat.shiftRight w 32) 4294967296,
    Nat.mod (Nat.shiftRight w 64) 4294967296⟩

def tile (w : ℕ) : Tile :=
  ⟨pixel w, pixel (Nat.shiftRight w 96), pixel (Nat.shiftRight w 192), pixel (Nat.shiftRight w 288)⟩

def atTile (w i : ℕ) : Tile := tile (Nat.shiftRight w (Nat.mul 384 (Nat.sub i 3)))

def pack (n w : ℕ) := (List.range n).map fun i => atTile w (i+3)

def valid (n : ℕ) (e : ℕ × ℕ) : Bool :=
  decide (e.1 < e.2 ∧ 3 ≤ e.2 ∧ e.2 < n+3)

def edge (r : Rect) (w : ℕ) (e : ℕ × ℕ) : Bool :=
  let a := atTile w e.1
  let b := atTile w e.2
  if e.1 ≤ₙ 2 then wall r b e.1
  else hit a.a b.a && hit a.b b.b && hit a.c b.c && hit a.d b.d

inductive Raw where
  | empty
  | leaf (q : Budget) (w : ℕ)
  | wide (a b : Raw)
  | high (a b : Raw)

def check (n : ℕ) (g : Graph) : Rect → Raw → Bool
  | r, .empty => outside r
  | r, .leaf q w =>
      (q.a+q.b+q.c+q.k+1 == n) &&
      decide (q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 4) &&
      corners r (Rich.jet r q) (pack n w) && g.all (edge r w)
  | r, .wide a b => check n g (left r) a && check n g (right r) b
  | r, .high a b => check n g (bottom r) a && check n g (top r) b

end MelissenBridge.Accel
