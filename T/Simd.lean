import T.Cached

namespace MelissenBridge.Simd
open Malfatti Model Further Cells Graphs Accel Cached
local infixl:65 " ⊕ₙ " => Nat.add
local infixl:70 " ⊗ₙ " => Nat.mul

def guard : ℕ := 61501577861568104283923723842388091254016289057932022716706400853377235454408990157877637310192881164086816951509524569761193205316891239358716195780100078621334559883717703492825160614028725883843310927732056980428732930400863252276686308830080745638086049792
def peaks : ℕ := 61501577861568104283923723841611832207865934590357532972475149575748792445850641852307987625979119135476598257083573980877577242670981077291578711364811867490412948129314922004487233296192654444586483774950463918555974288394486857553868753373838249136438116352
def select (v : ℕ) : ℕ :=
  Nat.add (Nat.land v 340282366841710300949110269842519228415) (Nat.shiftLeft (Nat.land v 2135987035423586845985235064041129813116757220315476953472877731632185226893919270047068287139840) 96)

def block (w i p : ℕ) := select (Nat.shiftRight w (Nat.add (Nat.mul 384 (Nat.sub i 3)) p))
def coalesce (u v a b c d : ℕ) :=
  Nat.beq (Nat.land (Nat.sub (guard ⊕ₙ (u⊕ₙv)⊗ₙ(u⊕ₙv) ⊕ₙ 2⊗ₙa⊗ₙb ⊕ₙ 2⊗ₙc⊗ₙd)
   (a⊗ₙa ⊕ₙ b⊗ₙb ⊕ₙ c⊗ₙc ⊕ₙ d⊗ₙd)) peaks) peaks

def edge (v : Quote) (w : ℕ) (e : ℕ × ℕ) : Bool :=
  if Nat.ble e.1 2 then Cached.touches v (atTile w e.2) e.1
  else coalesce (block w e.1 0) (block w e.2 0) (block w e.1 32) (block w e.2 32)
    (block w e.1 64) (block w e.2 64)

def verify (n : ℕ) (g : Graph) : Rect → Proof → Bool
  | r, .empty => outside r
  | r, .leaf q w => Lanes.check n g r (.leaf q w)
  | r, .ready b w =>
    let v := b.v
    Nat.beq v.n n && here v.r r && budget v w && g.all (Simd.edge v w)
  | r, .wide a b => verify n g (left r) a && verify n g (right r) b
  | r, .high a b => verify n g (bottom r) a && verify n g (top r) b

def verified (n : ℕ) (g : Graph) (p : Proof) :=
  g.all (Accel.valid n) && verify n g domain p

end MelissenBridge.Simd
