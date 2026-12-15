import T.Wealth

namespace MelissenBridge.Further.Rich
open Malfatti Six Model Graphs Cells


def line (l d u v w : ℕ) (q : Budget) : Jet :=
  let H := (u+v)^2
  let J := (grid+l)^4*(grid+d)^4
  let F := grid^48
  let C := alpha w q.c
  ⟨H*J*F, (F*H+C*(2*grid^2*(u+v)))*J + (min q.k 2*l^4*(grid+d)^4 + (q.k-2)*d^4*(grid+l)^4)*H*F,
   (beta u q.a + beta v q.b + beta w q.c)*H*J,
   alpha u q.a*H*J,alpha v q.b*H*J,C*(grid^2+v^2)*J,C*(grid^2+u^2)*J⟩

def jet (r : Rect) (q : Budget) :=
  let u := (r.l+r.h)/2
  let v := (r.d+r.e)/2
  let w := (grid^2-u*v)/(u+v)
  line r.l r.d u v w q
variable {T : Triangle} {B : ℝ} {n : ℕ} {r : Rect} {q : Budget}
variable {u v : ℝ} {l : List Tile} {g : Graph} {c : Cert}

private lemma combine {x y z C F H J A B R W L M N sx sy sz g ax ay az : ℝ}
    (c : 0 ≤ C) (h : 0 ≤ H) (j : 0 ≤ J) (f : 0 ≤ F)
    (hx : A*x ≤ F*sx+ax) (hy : B*y ≤ F*sy+ay) (hz : C*z ≤ F*sz+az)
    (gap : W ≤ J*g) (plane : R ≤ H*z+L*x+M*y) (bound : 1+(sz+sy+sx)+g ≤ N) :
    ((F*H+C*R)*J + W*H*F + A*H*J*x + B*H*J*y) -
      ((ax+ay+az)*H*J + C*L*J*x + C*M*J*y) ≤ H*J*F*N := by
  have hj := mul_nonneg h j
  linarith only [mul_le_mul_of_nonneg_left hx hj,mul_le_mul_of_nonneg_left hy hj,
    mul_le_mul_of_nonneg_left hz hj,mul_le_mul_of_nonneg_left gap (mul_nonneg h f),
    mul_le_mul_of_nonneg_left plane (mul_nonneg c j),mul_le_mul_of_nonneg_left bound (mul_nonneg hj f)]


theorem line_sound {T : Triangle} {r : Rect} {n : ℕ} {q : Budget} (here : Here r T)
    (size : q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 4) (pay : Paid T n B) (total : q.a+q.b+q.c+q.k+1 = n) (u v w : ℕ) :
    affine (line r.l r.d u v w q) (X T) (Y T) ≤ (line r.l r.d u v w q).den * B := by
  have hx : (alpha u q.a:ℝ)*X T ≤ (grid:ℝ)^48*score T 2 q.a + beta u q.a :=
    score_line T 2 u _ (by omega)
  have hy : (alpha v q.b:ℝ)*Y T ≤ (grid:ℝ)^48*score T 1 q.b + beta v q.b :=
    score_line T 1 v _ (by omega)
  have hz : (alpha w q.c:ℝ)*Z T ≤ (grid:ℝ)^48*score T 0 q.c + beta w q.c :=
    score_line T 0 w _ (by omega)
  simp only [line,affine]
  have g := gap_support here q.k
  push_cast at g ⊢
  exact combine (Nat.cast_nonneg _) (sq_nonneg _) (by positivity) (by positivity)
    hx hy hz g (z_line T u v) (funded pay q total size.2.2.2)

theorem jet_sound {T : Triangle} {r : Rect} {n : ℕ} {q : Budget} (here : Here r T)
    (size : q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 4) (pay : Paid T n B) (total : q.a+q.b+q.c+q.k+1 = n) :
    affine (jet r q) (X T) (Y T) ≤ (jet r q).den * B :=
  line_sound here size pay total _ _ _


theorem cost_bound (p : Param T r u v) (h : Here r T) (size : q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 4) (pay : Paid T n B)
    (total : q.a+q.b+q.c+q.k+1 = n) (ok : corners r (jet r q) l = true) :
    area (l.map (render u v)) ≤ B := by
  have pos : 0 < (jet r q).den := by
    simp only [corners,Bool.and_eq_true,decide_eq_true_eq] at ok
    exact ok.1.1.1.1
  have d : 0 < ((jet r q).den : ℝ) := by exact_mod_cast pos
  have x := mul_le_mul_of_nonneg_left (estimated l p.hu p.hv) d.le
  have y := four_corners p ok
  have z := mul_le_mul_of_nonneg_left (jet_sound h size pay total) (sq_nonneg (scale:ℝ))
  apply le_of_mul_le_mul_left _ (mul_pos d (sq_pos_of_pos spos))
  linarith only [x,y,z]


def check (n : ℕ) (g : Graph) : Rect → Cert → Bool
  | r, .empty => outside r
  | r, .leaf q l =>
      (l.length == n) && (q.a+q.b+q.c+q.k+1 == n) &&
      decide (q.a ≤ 12 ∧ q.b ≤ 12 ∧ q.c ≤ 12 ∧ q.k ≤ 4) &&
      corners r (jet r q) l && g.all (edge r l)
  | r, .wide a b => check n g (left r) a && check n g (right r) b
  | r, .high a b => check n g (bottom r) a && check n g (top r) b


theorem sound (pay : Paid T n B) (o : Sorted T) (h : Here r T)
    (ok : check n g r c = true) : Solved n T B g := by
  induction c generalizing r with
  | empty => exact (outside_false o h ok).elim
  | leaf q l =>
    simp only [check,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
    obtain ⟨⟨⟨⟨len,total⟩,size⟩,cost⟩,hit⟩ := ok
    obtain ⟨u,v,p⟩ := parameters h
    exact ⟨l.map (render u v),by simpa using len,cost_bound p h size pay total cost,valid p hit⟩
  | wide a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitX h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)
  | high a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitY h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)

theorem entry (pay : Paid T n B) (o : Sorted T) (ok : check n g domain c = true) :
    (Book.single g).done (Solved n T B) := sound pay o (Cells.start o) ok


end MelissenBridge.Further.Rich
