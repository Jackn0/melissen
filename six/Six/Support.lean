import Six.Tangent
namespace MelissenBridge.Cells
open Malfatti Six Model

structure Jet where
  den : ℕ
  base : ℕ
  pen : ℕ
  px : ℕ
  py : ℕ
  nx : ℕ
  ny : ℕ

structure Budget where
  a : ℕ
  b : ℕ
  c : ℕ
  k : ℕ

def counts (q : Budget) : Counts := ![q.c,q.b,q.a]

def line (l u v w : ℕ) (q : Budget) : Jet :=
  let H := (u+v)^2
  let J := (grid+l)^4
  let F := grid^20
  let C := alpha w q.c
  ⟨H*J*F, (F*H+C*(2*grid^2*(u+v)))*J + q.k*l^4*H*F,
   (beta u q.a + beta v q.b + beta w q.c)*H*J,
   alpha u q.a*H*J,alpha v q.b*H*J,C*(grid^2+v^2)*J,C*(grid^2+u^2)*J⟩

def jet (r : Rect) (q : Budget) :=
  let u := (r.l+r.h)/2
  let v := (r.d+r.e)/2
  let w := (grid^2-u*v)/(u+v)
  line r.l u v w q

noncomputable def affine (j : Jet) (x y : ℝ) : ℝ :=
  ((j.base:ℝ)+j.px*x+j.py*y) - (j.pen+j.nx*x+j.ny*y)

theorem affine_mix (j : Jet) (u v a b c d : ℝ) :
    interp u v (affine j a c) (affine j b c) (affine j a d) (affine j b d) =
      affine j (mix u a b) (mix v c d) := by unfold interp mix affine; ring

private lemma combine {x y z C F H J A B R W L M N sx sy sz g ax ay az k : ℝ}
    (c : 0 ≤ C) (h : 0 ≤ H) (j : 0 ≤ J) (f : 0 ≤ F) (t : 0 ≤ k)
    (hx : A*x ≤ F*sx+ax) (hy : B*y ≤ F*sy+ay) (hz : C*z ≤ F*sz+az)
    (gap : W ≤ J*g) (plane : R ≤ H*z+L*x+M*y) (bound : 1+(sz+sy+sx)+k*g ≤ N) :
    ((F*H+C*R)*J + k*W*H*F + A*H*J*x + B*H*J*y) -
      ((ax+ay+az)*H*J + C*L*J*x + C*M*J*y) ≤ H*J*F*N := by
  have hj := mul_nonneg h j
  linarith only [mul_le_mul_of_nonneg_left hx hj,mul_le_mul_of_nonneg_left hy hj,
    mul_le_mul_of_nonneg_left hz hj,mul_le_mul_of_nonneg_left gap (mul_nonneg t (mul_nonneg h f)),
    mul_le_mul_of_nonneg_left plane (mul_nonneg c j),mul_le_mul_of_nonneg_left bound (mul_nonneg hj f)]

lemma bound {n : ℕ} (T : Triangle) (q : Budget) (size : n ≤ 6)
    (total : q.a+q.b+q.c+q.k+1 = n) :
    1 + (score T 0 q.c + score T 1 q.b + score T 2 q.a) + q.k * gapR T ^ 2 ≤ goal T n := by
  have e : (∑ i, counts q i) + 1 + q.k = n := by
    simp [counts,Fin.sum_univ_three]; omega
  have h := allowance T (counts q) q.k (e.le.trans size)
  rw [e] at h
  change (1 + ∑ i, score T i (counts q i)) + _ ≤ _ at h
  rw [Fin.sum_univ_three] at h
  exact h

theorem line_sound {T : Triangle} {r : Rect} {n : ℕ} {q : Budget} (here : Here r T)
    (size : n ≤ 6) (total : q.a+q.b+q.c+q.k+1 = n) (u v w : ℕ) :
    affine (line r.l u v w q) (X T) (Y T) ≤ (line r.l u v w q).den * goal T n := by
  have hx : (alpha u q.a:ℝ)*X T ≤ (grid:ℝ)^20*score T 2 q.a + beta u q.a :=
    score_line T 2 u _ (by omega)
  have hy : (alpha v q.b:ℝ)*Y T ≤ (grid:ℝ)^20*score T 1 q.b + beta v q.b :=
    score_line T 1 v _ (by omega)
  have hz : (alpha w q.c:ℝ)*Z T ≤ (grid:ℝ)^20*score T 0 q.c + beta w q.c :=
    score_line T 0 w _ (by omega)
  simp only [line,affine]
  push_cast
  exact combine (Nat.cast_nonneg _) (sq_nonneg _) (by positivity) (by positivity)
    (Nat.cast_nonneg _) hx hy hz (gap_line here) (z_line T u v) (bound T q size total)

theorem jet_sound {T : Triangle} {r : Rect} {n : ℕ} {q : Budget} (here : Here r T)
    (size : n ≤ 6) (total : q.a+q.b+q.c+q.k+1 = n) :
    affine (jet r q) (X T) (Y T) ≤ (jet r q).den * goal T n :=
  line_sound here size total _ _ _

end MelissenBridge.Cells
