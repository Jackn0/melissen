import T.NineDigits
namespace MelissenBridge.Simd
open Cells Accel

def quad (a b c d : ℕ) := a+radix*b+radix^3*c+radix^4*d
def part (v i : ℕ) := (v >>> i)%4294967296
def taper (v : ℕ) := v &&& 340282366841710300949110269842519228415

lemma extract (x y : ℕ) : (x &&& y) =
    (x &&& (y%2^96)) + radix * ((x >>> 96) &&& (y >>> 96)) := by
  have lo : x &&& (y%2^96) = (x &&& y)%2^96 := by
    have a := @Nat.and_mod_two_pow x y 96
    have b := @Nat.and_mod_two_pow x (y%2^96) 96
    rw [Nat.mod_mod] at b
    rw [Nat.mod_eq_of_lt (lt_of_le_of_lt Nat.and_le_right (Nat.mod_lt _ (by decide)))] at b
    exact b.trans a.symm
  have hi : (x &&& y) >>> 96 = (x >>> 96) &&& (y >>> 96) := by
    apply Nat.eq_of_testBit_eq
    intro i
    simp [Nat.testBit_shiftRight]
  rw [lo,← hi,Nat.shiftRight_eq_div_pow]
  exact (Nat.mod_add_div _ _).symm

lemma taper_eq (x : ℕ) : taper x = part x 0 + radix * part x 96 := by
  unfold taper
  rw [extract]
  change (x &&& (2^32-1)) + radix*((x >>> 96) &&& (2^32-1)) = _
  rw [Nat.and_two_pow_sub_one_eq_mod,Nat.and_two_pow_sub_one_eq_mod]
  rfl

lemma select_eq (x : ℕ) : select x = quad (part x 0) (part x 96) (part x 192) (part x 288) := by
  have h : x &&& 2135987035423586845985235064041129813116757220315476953472877731632185226893919270047068287139840 =
      radix*(radix*taper (x >>> 192)) := by
    rw [extract]
    change (x &&& 0) + radix * ((x >>> 96) &&& _) = _
    rw [Nat.and_zero,zero_add]
    rw [extract]
    change radix * (((x >>> 96) &&& 0) + radix*taper ((x >>> 96) >>> 96)) = _
    rw [Nat.and_zero,zero_add,← Nat.shiftRight_add]
  change taper x + ((x &&& 2135987035423586845985235064041129813116757220315476953472877731632185226893919270047068287139840) <<< 96) = _
  rw [h,Nat.shiftLeft_eq,taper_eq,taper_eq]
  have eq : 2^96 = radix := rfl
  have g : ∀ i j : ℕ, part (x >>> i) j = part x (i+j) := by
    intros
    rw [part,part,Nat.shiftRight_add]
  rw [eq,g,g]
  change _ = quad (part x 0) (part x 96) (part x (192+0)) (part x (192+96))
  unfold quad
  ring

def combine (t : Tile) (f : Pixel → ℕ) := quad (f t.a) (f t.b) (f t.c) (f t.d)

lemma pieces (w i : ℕ) :
    block w i 0 = combine (atTile w i) Pixel.r ∧
    block w i 32 = combine (atTile w i) Pixel.x ∧
    block w i 64 = combine (atTile w i) Pixel.y := by
  have eq (a b : ℕ) : Nat.add a b = a+b := rfl
  have sh (a b : ℕ) : Nat.shiftRight a b = a >>> b := rfl
  simp only [block,eq,sh,select_eq,part,combine,atTile,Accel.tile,Accel.pixel,← Nat.shiftRight_add]
  simp only [Nat.add_zero,Nat.add_assoc]
  exact ⟨rfl,rfl,rfl⟩
end MelissenBridge.Simd
