import T.Ratio

namespace MelissenBridge.Threshold
open Malfatti Triangle Six Model Further Cells

def peak (r : Rect) : Ratio := ⟨r.h,grid⟩
def high (r : Rect) (x : Mark) :=
  let t := peak r
  below (fracMul t (fracGap t)) (basicLow r x) &&
    below (fracGap (fracGap t)) (basicLow r x)

def Strong (T : Triangle) (R : ℝ) :=
  ∀ i, T.t i ^ 2 * w (T.t i) < R ∧ child (T.t i) < R

lemma upper {r : Rect} {T : Triangle} (o : Sorted T) (h : Here r T) (i : Fin 3) :
    T.t i ≤ (peak r).val := by
  have u : T.t 2 ≤ (peak r).val :=
    (le_div_iff₀ gpos).mpr (by rw [mul_comm];exact h.2.1)
  fin_cases i
  · exact o.1.trans (o.2.trans u)
  · exact o.2.trans u
  · exact u

lemma high_sound {r : Rect} {T : Triangle} {x : Mark} (o : Sorted T) (h : Here r T)
    (ok : basic x = true) (c : high r x = true) : Strong T (place T x).r := by
  simp only [high,Bool.and_eq_true] at c
  have a := ratio_lt c.1
  have b := ratio_lt c.2
  have P : 0 < ((peak r).den:ℝ) := gpos
  have G : 0 < ((fracGap (peak r)).den:ℝ) := by
    simp only [fracGap,Nat.cast_add];positivity
  rw [mul_val,gap_val P] at a
  rw [gap_val G,gap_val P] at b
  intro i
  have p := (T.pos i).le
  have f := upper o h i
  have g := gap_mono p f
  have gp := (gap_pos (T.pos i)).le
  have L := low_valid h ok
  constructor
  · rw [w,← mul_pow]
    exact (pow_lt_pow_left₀ ((mul_le_mul f g gp (nonneg _)).trans_lt a) (mul_nonneg p gp)
      (by decide : (2:ℕ) ≠ 0)).trans_le L
  · exact (pow_lt_pow_left₀ ((gap_mono gp g).trans_lt b) (gap_pos (gap_pos (T.pos i))).le
      (by decide : (2:ℕ) ≠ 0)).trans_le L

inductive Bands where
  | outside
  | leaf (l : List Mark)
  | wide (a b : Bands)
  | high (a b : Bands)

def check : Rect → Bands → Bool
  | r,.outside => Cells.outside r
  | r,.leaf l => (l.length == 9) && decide l.Nodup && l.all basic && l.all (high r)
  | r,.wide a b => check (left r) a && check (right r) b
  | r,.high a b => check (bottom r) a && check (top r) b

def Plenty (T : Triangle) : Prop :=
  ∃ l : List Mark, l.length = 9 ∧ l.Nodup ∧ l.all basic = true ∧
     ∀ x ∈ l, Strong T (place T x).r

theorem bands {c : Bands} {r : Rect} {T : Triangle} (o : Sorted T) (h : Here r T)
    (ok : check r c = true) : Plenty T := by
  induction c generalizing r with
  | outside => exact (outside_false o h ok).elim
  | leaf l =>
    simp only [check,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
    obtain ⟨⟨⟨len,nd⟩,base⟩,valid⟩ := ok
    exact ⟨_,len,nd,base,fun x mem => high_sound o h (List.all_eq_true.mp base x mem)
      (List.all_eq_true.mp valid x mem)⟩
  | wide a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitX h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)
  | high a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitY h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)

theorem rotate (T : Triangle) (σ : Equiv.Perm (Fin 3)) (h : Plenty (Reorder.shape T σ)) :
    Plenty T := by
  obtain ⟨l,len,nd,g,f⟩ := h
  have inj : Function.Injective (turn σ) := by
    apply Function.LeftInverse.injective (g:=turn σ.symm)
    intro x;cases x <;> simp [turn]
  have valid : (l.map (turn σ)).all basic = true := by
    rw [List.all_eq_true]
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    have b := List.all_eq_true.mp g a ha
    cases a <;> exact b
  refine ⟨l.map (turn σ),by simpa,nd.map inj,valid,?_⟩
  intro x m i
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp m
  have eq : (place (Reorder.shape T σ) a).r = (place T (turn σ a)).r := by
    cases a with
    | root => rfl
    | stem i j => simp only [turn,stem_place,chainDisc_r,Reorder.shape]
    | aux i j b => simp only [turn,place,pad,scale_r,extra_r,Reorder.shape]
  rw [← eq]
  simpa only [Reorder.shape,Equiv.apply_symm_apply] using f a ha (σ.symm i)

end MelissenBridge.Threshold
