import T.Filled
import T.Listed

namespace MelissenBridge.Threshold
open Malfatti Triangle Six Model Further Cells

structure Ratio where
  num : ℕ
  den : ℕ

noncomputable def Ratio.val (q : Ratio) := (q.num:ℝ) / q.den

def leftEnd (r : Rect) (i : Fin 3) : Ratio :=
  if i = 2 then ⟨r.l,grid⟩ else if i = 1 then ⟨r.d,grid⟩ else
    ⟨grid^2-r.h*r.e,grid*(r.h+r.e)⟩

def fracPow (q : Ratio) (k : ℕ) : Ratio := ⟨q.num^k,q.den^k⟩
def fracGap (q : Ratio) : Ratio := ⟨q.num,q.num+q.den⟩
def fracMul (p q : Ratio) : Ratio := ⟨p.num*q.num,p.den*q.den⟩

def below (p q : Ratio) : Bool :=
  decide (0 < p.den ∧ 0 < q.den ∧ p.num*q.den < q.num*p.den)

lemma ratio_lt {p q : Ratio} (h : below p q = true) : p.val < q.val := by
  obtain ⟨a,b,c⟩ := of_decide_eq_true h
  rw [Ratio.val,Ratio.val,div_lt_div_iff₀ (by exact_mod_cast a) (by exact_mod_cast b)]
  exact_mod_cast c

lemma gap_mono {a b : ℝ} (pa : 0 ≤ a) (ab : a ≤ b) : gap a ≤ gap b := by
  have pb := pa.trans ab
  rw [gap,gap,div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [ab]

lemma leftValid {r : Rect} {T : Triangle} (h : Here r T) (i : Fin 3) :
    0 < ((leftEnd r i).den:ℝ) ∧ (leftEnd r i).val ≤ T.t i := by
  have g := gpos
  obtain ⟨xl,xh,yl,yh⟩ := h
  have x : 0 < X T := mul_pos g (T.pos 2)
  have y : 0 < Y T := mul_pos g (T.pos 1)
  fin_cases i
  · have hi : 0 < (r.h:ℝ) := x.trans_le xh
    have he : 0 < (r.e:ℝ) := y.trans_le yh
    have d : 0 < ((grid*(r.h+r.e):ℕ):ℝ) := by push_cast;positivity
    change 0 < ((grid*(r.h+r.e):ℕ):ℝ) ∧
      ((grid^2-r.h*r.e:ℕ):ℝ) / ((grid*(r.h+r.e):ℕ):ℝ) ≤ T.t 0
    refine ⟨d,?_⟩
    rw [div_le_iff₀ d]
    by_cases z : r.h*r.e ≤ grid^2
    · rw [Nat.cast_sub z]
      push_cast
      have r1 := mul_le_mul xh yh y.le hi.le
      have r2 := mul_le_mul_of_nonneg_left (add_le_add xh yh) (show 0 ≤ Z T from mul_nonneg g.le (T.pos 0).le)
      have e := xyz T
      unfold Z at r2 e
      linarith only [r1,r2,e]
    · rw [Nat.sub_eq_zero_of_le (le_of_not_ge z),Nat.cast_zero]
      exact mul_nonneg (T.pos 0).le d.le
  · change 0 < (grid:ℝ) ∧ (r.d:ℝ)/grid ≤ T.t 1
    exact ⟨g,(div_le_iff₀ g).mpr (by rw [mul_comm];exact yl)⟩
  · change 0 < (grid:ℝ) ∧ (r.l:ℝ)/grid ≤ T.t 2
    exact ⟨g,(div_le_iff₀ g).mpr (by rw [mul_comm];exact xl)⟩

lemma gap_val {q : Ratio} (pos : 0 < (q.den:ℝ)) : (fracGap q).val = gap q.val := by
  simp only [fracGap,Ratio.val,Nat.cast_add,gap]
  field_simp
  ring

lemma pow_val (q : Ratio) (k : ℕ) : (fracPow q k).val = q.val ^ k := by
  simp [Ratio.val,fracPow,div_pow]

lemma mul_val (p q : Ratio) : (fracMul p q).val = p.val * q.val := by
  simp [Ratio.val,fracMul,div_mul_div_comm]

lemma nonneg (q : Ratio) : 0 ≤ q.val := by unfold Ratio.val;positivity

def basicLow (r : Rect) : Mark → Ratio
  | .root => ⟨1,1⟩
  | .stem i j => fracPow (leftEnd r i) (j+1)
  | .aux i _ _ => fracGap (leftEnd r i)

lemma low_valid {r : Rect} {T : Triangle} (h : Here r T) {x : Mark} (ok : basic x = true) :
    (basicLow r x).val^2 ≤ (place T x).r := by
  cases x with
  | root => norm_num [basicLow,Ratio.val,place,incircle]
  | stem i j =>
    rw [basicLow,pow_val,stem_place,chainDisc_r,← pow_mul,Nat.mul_comm]
    exact pow_le_pow_left₀ (nonneg _) (leftValid h i).2 _
  | aux i j b =>
    simp only [basic,beq_iff_eq] at ok
    subst j
    have e := leftValid h i
    rw [basicLow,gap_val e.1,extra_place,extra_r,w]
    exact pow_le_pow_left₀ (by rw [← gap_val e.1]; exact nonneg _) (gap_mono (nonneg _) e.2) _

end MelissenBridge.Threshold
