import Six.Polar
namespace MelissenBridge.Cells
open Malfatti

/-! Separate positive and negative summands give a purely natural-number
test of the interpolated wall constraint. 'neg' selects the lower wall. -/

def weight (neg : Bool) (a : Pixel) (k : Coef) : ℕ × ℕ :=
  let s := if neg then k.t else k.s
  let t := if neg then k.s else k.t
  (k.p*a.x + 3*k.q*bias + s*a.y + t*bias + (k.p+k.q)*a.r,
   k.p*bias + 3*k.q*a.x + s*bias + t*a.y + (k.p+k.q)*scale)

def nonneg (p : ℕ × ℕ) := decide (p.2 ≤ p.1)
def both (p q : ℕ × ℕ) := decide (p.2 + q.2 ≤ p.1 + q.1)

def certify (neg : Bool) (t : Curve) (x y : Pixel) : Bool :=
  let a := weight neg x
  let b := weight neg y
  nonneg (a t.a) && both (a t.b) (b t.a) && both (a t.c) (b t.b) &&
  both (a t.d) (b t.c) && both (a t.e) (b t.d) && nonneg (b t.e)

noncomputable section
def sign (neg : Bool) : ℝ := if neg then -1 else 1
def val (p : ℕ × ℕ) : ℝ := (p.1:ℝ) - p.2

lemma one_good {p : ℕ × ℕ} (h : nonneg p = true) : 0 ≤ val p := by
  rw [val,sub_nonneg]
  exact_mod_cast of_decide_eq_true h

lemma two_good {p q : ℕ × ℕ} (h : both p q = true) : 0 ≤ val p + val q := by
  have e : (p.2:ℝ) + q.2 ≤ (p.1:ℝ) + q.1 := by exact_mod_cast of_decide_eq_true h
  unfold val
  linarith only [e]

lemma weight_val (neg : Bool) (a : Pixel) (k : Coef) :
    val (weight neg a k) = cx k*((a.x:ℝ)-bias) +
      cy k*(sign neg*((a.y:ℝ)-bias)) + cr k*((a.r:ℝ)-scale) := by
  cases neg <;> simp [val,weight,cx,cy,cr,sign] <;> ring

lemma check_curve {neg : Bool} {p : Curve} {a b : Pixel}
    (ok : certify neg p a b = true) {L U : ℝ} (l : 0 ≤ L) (u : 0 ≤ U) :
    0 ≤ L * expand L U p (fun k => val (weight neg a k)) +
        U * expand L U p (fun k => val (weight neg b k)) := by
  simp only [certify,Bool.and_eq_true] at ok
  obtain ⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,f⟩ := ok
  exact positive l u (one_good a) (two_good b) (two_good c) (two_good d)
    (two_good e) (one_good f)

def poly (neg : Bool) (x : ℝ) (A : Disc) : ℝ :=
  cosN grid x * A.x + sinN grid x * (sign neg * A.y) + denN grid x * (A.r-1)

lemma formula (neg : Bool) (a : Pixel) (l h : ℕ) (u : ℝ) :
    expand (1-u) u (polar grid l h) (fun k => val (weight neg a k)) =
      scale * poly neg (mix u l h) (read a) := by
  simp_rw [weight_val]
  rw [linear,expand_c,expand_s,expand_r,sub_add_cancel,one_mul]
  unfold poly read mix
  have sp := spos
  field_simp

lemma poly_mix (neg : Bool) (x u : ℝ) (A B : Disc) :
    mix u (scale * poly neg x A) (scale * poly neg x B) =
      scale * poly neg x (blend u A B) := by
  simp only [mix,poly,blend]
  ring

lemma certified_wall {neg : Bool} {a b : Pixel} {l h : ℕ} {u x : ℝ}
    (hu : UnitI u) (hx : grid*x = mix u l h)
    (ok : certify neg (polar grid l h) a b = true) :
    let A := blend u (read a) (read b)
    1 ≤ cos4 x * A.x + sign neg * sin4 x * A.y + A.r := by
  intro A
  have q := check_curve ok (sub_nonneg.mpr hu.2) hu.1
  rw [formula,formula,← hx] at q
  have e : 0 ≤ scale * poly neg (grid*x) A := by
    dsimp [A]
    rw [← poly_mix]
    exact q
  have p := nonneg_of_mul_nonneg_right e spos
  have den : 0 < denN grid (grid*x) := by
    have := gpos
    unfold denN
    positivity
  have c : cosN grid (grid*x) = denN grid (grid*x) * cos4 x := by
    unfold denN cosN cos4
    field_simp
    ring
  have s : sinN grid (grid*x) = denN grid (grid*x) * sin4 x := by
    unfold denN sinN sin4
    field_simp
  rw [poly,c,s] at p
  apply le_of_mul_le_mul_left _ den
  linarith only [p]

end
end MelissenBridge.Cells
