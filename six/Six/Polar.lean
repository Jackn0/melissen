import Six.Tiles
/-! A degree-four homogeneous expansion for the two nonconstant wall normals.
The five coefficients already include the binomial multiplicities. -/
namespace MelissenBridge.Cells

structure Coef where
  p : ℕ
  q : ℕ
  s : ℕ
  t : ℕ

structure Curve where
  a : Coef
  b : Coef
  c : Coef
  d : Coef
  e : Coef

def make (g p q s t : ℕ) : Coef :=
  ⟨p, 2*g^2*q, 4*g^3*s, 4*g*t⟩

def polar (g l h : ℕ) : Curve where
  a := make g (g^4 + l^4) (l*l) l (l^3)
  b := make g (4*(g^4 + l^3*h)) (2*l*l+2*l*h) (3*l+h) (l^3+3*l^2*h)
  c := make g (6*(g^4 + l^2*h^2)) (l^2+4*l*h+h^2) (3*l+3*h) (3*l^2*h+3*l*h^2)
  d := make g (4*(g^4 + l*h^3)) (2*l*h+2*h*h) (l+3*h) (3*l*h^2+h^3)
  e := make g (g^4 + h^4) (h*h) h (h^3)

noncomputable section

def form (L U a b c d e : ℝ) := L^4*a + L^3*U*b + L^2*U^2*c + L*U^3*d + U^4*e

def expand (L U : ℝ) (p : Curve) (v : Coef → ℝ) :=
  form L U (v p.a) (v p.b) (v p.c) (v p.d) (v p.e)

def cosN (R W : ℝ) := R^4+W^4-6*R^2*W^2
def sinN (R W : ℝ) := 4*R^3*W-4*R*W^3
def denN (R W : ℝ) := (R^2+W^2)^2

def cx (k : Coef) : ℝ := (k.p:ℝ)-3*k.q
def cy (k : Coef) : ℝ := (k.s:ℝ)-k.t
def cr (k : Coef) : ℝ := (k.p:ℝ)+k.q

lemma expand_c (g l h : ℕ) (L U : ℝ) :
    expand L U (polar g l h) cx = cosN ((L+U)*g) (L*l+U*h) := by
  simp only [expand,form,polar,make,cx,cosN]
  push_cast
  ring

lemma expand_s (g l h : ℕ) (L U : ℝ) :
    expand L U (polar g l h) cy = sinN ((L+U)*g) (L*l+U*h) := by
  simp only [expand,form,polar,make,cy,sinN]
  push_cast
  ring

lemma expand_r (g l h : ℕ) (L U : ℝ) :
    expand L U (polar g l h) cr = denN ((L+U)*g) (L*l+U*h) := by
  simp only [expand,form,polar,make,cr,denN]
  push_cast
  ring

lemma linear (a b c L U : ℝ) (p : Curve) :
    expand L U p (fun k => cx k*a + cy k*b + cr k*c) =
      expand L U p cx * a + expand L U p cy * b + expand L U p cr * c := by
  unfold expand form
  ring

lemma positive {L U a b c d e f g h i j : ℝ} (l : 0 ≤ L) (u : 0 ≤ U)
    (p0 : 0 ≤ a) (p1 : 0 ≤ b+f) (p2 : 0 ≤ c+g) (p3 : 0 ≤ d+h)
    (p4 : 0 ≤ e+i) (p5 : 0 ≤ j) :
    0 ≤ L * form L U a b c d e + U * form L U f g h i j := by
  unfold form
  have t : 0 ≤ L^5*a + L^4*U*(b+f) + L^3*U^2*(c+g) + L^2*U^3*(d+h) +
      L*U^4*(e+i) + U^5*j := by positivity
  linarith only [t]

end
end MelissenBridge.Cells
