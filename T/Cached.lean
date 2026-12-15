import T.StripeProof

/-! Reuse the four price bounds and the two sets of degree-four coefficients on
a dyadic rectangle. The hypotheses of a template are checked when it is created. -/
namespace MelissenBridge.Cached
open Malfatti Model Further Cells Graphs Accel

structure Quote where
  r : Rect
  q : Budget
  n : ℕ
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ
  x : Coef
  y : Coef

def same (p q : Coef) :=
  Nat.beq p.p q.p && Nat.beq p.q q.q && Nat.beq p.s q.s && Nat.beq p.t q.t

def fees (v : Quote) :=
  let j := Rich.jet v.r v.q
  decide (0 < j.den) &&
  Cells.below j v.a v.r.l v.r.d && Cells.below j v.b v.r.h v.r.d &&
  Cells.below j v.c v.r.l v.r.e && Cells.below j v.d v.r.h v.r.e

def fresh (v : Quote) :=
  let a := polar grid v.r.l v.r.h
  let b := polar grid v.r.d v.r.e
  (v.q.a+v.q.b+v.q.c+v.q.k+1 == v.n) &&
  decide (v.q.a ≤ 12 ∧ v.q.b ≤ 12 ∧ v.q.c ≤ 12 ∧ v.q.k ≤ 4) &&
  fees v && Lanes.limit a && Lanes.limit b &&
  Cached.same v.x (Lanes.stripe a) && Cached.same v.y (Lanes.stripe b)

structure Stamp where
  v : Quote
  ok : fresh v = true

def here (r t : Rect) :=
  Nat.beq r.l t.l && Nat.beq r.h t.h && Nat.beq r.d t.d && Nat.beq r.e t.e

def digit (w i p : ℕ) :=
  Nat.mod (Nat.shiftRight w (Nat.add (Nat.mul 384 i) p)) 4294967296

def energy (w p : ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => Nat.add (energy w p i) (Nat.pow (digit w i p) 2)

def budget (v : Quote) (w : ℕ) :=
  Nat.ble (energy w 0 v.n) v.a && Nat.ble (energy w 96 v.n) v.b &&
  Nat.ble (energy w 192 v.n) v.c && Nat.ble (energy w 288 v.n) v.d

def probe (neg : Bool) (k : Coef) (a b : Pixel) :=
  Lanes.compare (Lanes.product neg (Lanes.lift a b) k)

def touches (v : Quote) (t : Tile) (k : ℕ) : Bool :=
  if k == 0 then base t.a && base t.b && base t.c && base t.d
  else if k == 1 then probe false v.x t.a t.b && probe false v.x t.c t.d
  else probe true v.y t.a t.c && probe true v.y t.b t.d

def edge (v : Quote) (w : ℕ) (e : ℕ × ℕ) : Bool :=
  let a := atTile w e.1
  let b := atTile w e.2
  if Nat.ble e.1 2 then Cached.touches v b e.1
  else Accel.hit a.a b.a && Accel.hit a.b b.b && Accel.hit a.c b.c && Accel.hit a.d b.d

inductive Proof where
  | empty
  | leaf (q : Budget) (w : ℕ)
  | ready (b : Stamp) (w : ℕ)
  | wide (l h : Proof)
  | high (l h : Proof)

def verify (n : ℕ) (g : Graph) : Rect → Proof → Bool
  | r, .empty => outside r
  | r, .leaf q w => Lanes.check n g r (.leaf q w)
  | r, .ready b w =>
    let v := b.v
    Nat.beq v.n n && here v.r r && budget v w && g.all (Cached.edge v w)
  | r, .wide a b => verify n g (left r) a && verify n g (right r) b
  | r, .high a b => verify n g (bottom r) a && verify n g (top r) b

def verified (n : ℕ) (g : Graph) (p : Proof) :=
  g.all (Accel.valid n) && verify n g domain p

end MelissenBridge.Cached
