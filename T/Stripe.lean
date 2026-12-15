import T.Digits
namespace MelissenBridge.Lanes
open Cells

set_option maxHeartbeats 1800000 in
theorem product_eq (neg : Bool) (t : Curve) (x y : Pixel) :
    product neg (lift x y) (stripe t) = pack6
      (Cells.weight neg x t.a)
      (plus (Cells.weight neg x t.b) (Cells.weight neg y t.a))
      (plus (Cells.weight neg x t.c) (Cells.weight neg y t.b))
      (plus (Cells.weight neg x t.d) (Cells.weight neg y t.c))
      (plus (Cells.weight neg x t.e) (Cells.weight neg y t.d))
      (Cells.weight neg y t.e) := by
  have add (a b : ℕ) : Nat.add a b = a+b := rfl
  have mul (a b : ℕ) : Nat.mul a b = a*b := rfl
  cases neg <;> apply Prod.ext <;>
    simp only [product,lift,stripe,append,line,pack6,paste,plus,Cells.weight,
      Bool.false_eq_true,ite_false,ite_true,add,mul] <;> ring

def Small (x : Pixel) := x.r ≤ 4294967296 ∧ x.x ≤ 4294967296 ∧ x.y ≤ 4294967296

lemma bounds (w : ℕ) : Small (Accel.pixel w) := by
  unfold Small Accel.pixel
  exact ⟨(Nat.mod_lt _ (by decide)).le,(Nat.mod_lt _ (by decide)).le,(Nat.mod_lt _ (by decide)).le⟩

def Narrow (p : ℕ × ℕ) := p.1 ≤ 2^106 ∧ p.2 ≤ 2^106
lemma Narrow.one {x : ℕ × ℕ} (p : Narrow x) : Sized x := by
  unfold Narrow at p
  unfold Sized half
  omega

lemma Narrow.two {x y : ℕ × ℕ} (p : Narrow x) (q : Narrow y) : Sized (plus x y) := by
  unfold Narrow at p q
  simp only [Sized,half,plus]
  omega

lemma narrow {k : Coef} {x : Pixel} (neg : Bool)
    (s : Small x) (h : total k ≤ 18446744073709551616) : Narrow (Cells.weight neg x k) := by
  obtain ⟨r,a,b⟩ := s
  change k.p+k.q+k.s+k.t ≤ 18446744073709551616 at h
  have p : k.p ≤ 18446744073709551616 := by omega
  have q : k.q ≤ 18446744073709551616 := by omega
  have e : (if neg then k.t else k.s) ≤ 18446744073709551616 := by split <;> omega
  have f : (if neg then k.s else k.t) ≤ 18446744073709551616 := by split <;> omega
  simp only [Narrow,Cells.weight]
  constructor
  · apply le_trans (b:=18446744073709551616*4294967296 + 3*18446744073709551616*bias + 18446744073709551616*4294967296 + 18446744073709551616*bias +
      (18446744073709551616+18446744073709551616)*4294967296)
    · gcongr
    · decide
  · apply le_trans (b:=18446744073709551616*bias + 3*18446744073709551616*4294967296 + 18446744073709551616*bias + 18446744073709551616*4294967296 +
      (18446744073709551616+18446744073709551616)*scale)
    · gcongr
    · decide

lemma validate_sound {t : Curve} {x y : Pixel} (sx : Small x) (sy : Small y)
    {neg : Bool} (lim : limit t = true) (h : validate neg t x y = true) :
    Cells.certify neg t x y = true := by
  rw [validate,product_eq] at h
  rw [limit,Nat.ble_eq] at lim
  change total t.a + total t.b + total t.c + total t.d + total t.e ≤ 18446744073709551616 at lim
  have ax := narrow (k:=t.a) neg sx (by omega)
  have bx := narrow (k:=t.b) neg sx (by omega)
  have cx := narrow (k:=t.c) neg sx (by omega)
  have dx := narrow (k:=t.d) neg sx (by omega)
  have ex := narrow (k:=t.e) neg sx (by omega)
  have ay := narrow (k:=t.a) neg sy (by omega)
  have by' := narrow (k:=t.b) neg sy (by omega)
  have cy := narrow (k:=t.c) neg sy (by omega)
  have dy := narrow (k:=t.d) neg sy (by omega)
  have ey := narrow (k:=t.e) neg sy (by omega)
  obtain ⟨a,b,c,d,e,f⟩ := unpack ax.one (bx.two ay) (cx.two by') (dx.two cy) (ex.two dy) ey.one h
  simp only [certify,nonneg,both,Bool.and_eq_true,decide_eq_true_eq]
  exact ⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,f⟩

end MelissenBridge.Lanes
