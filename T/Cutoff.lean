import T.Ticket
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Further Cells Threshold

def low (r : Rect) : Ticket → Ratio
  | .root => ⟨1,1⟩
  | .stem i j => fracPow (leftEnd r i) (j+1)
  | .wing i j _ c =>
    let t := leftEnd r i
    fracMul (fracPow t j) (if c then fracGap (fracGap t) else fracGap t)

lemma low_valid {r : Rect} {T : Triangle} (h : Here r T) (x : Ticket) :
    (low r x).val^2 ≤ (disk T x).r := by
  cases x with
  | root => norm_num [low,Ratio.val,disk,incircle]
  | stem i j =>
    rw [low,pow_val,disk,chainDisc_r,← pow_mul,Nat.mul_comm]
    exact pow_le_pow_left₀ (nonneg _) (leftValid h i).2 _
  | wing i j b c =>
    obtain ⟨p,e⟩ := leftValid h i
    have gp : 0 < ((fracGap (leftEnd r i)).den:ℝ) := by
      simp only [fracGap,Nat.cast_add];positivity
    have g := gap_mono (nonneg _) e
    have sm : (if c then fracGap (fracGap (leftEnd r i)) else fracGap (leftEnd r i)).val ≤
        size (T.t i) c := by
      cases c
      · rw [ite_eq_right (by decide),gap_val p];exact g
      · rw [ite_eq_left rfl,gap_val gp,gap_val p]
        exact gap_mono (by rw [← gap_val p];exact nonneg _) g
    simp only [low,mul_val,pow_val,disk,rad,mul_pow]
    rw [← pow_mul,Nat.mul_comm j]
    exact mul_le_mul (pow_le_pow_left₀ (nonneg _) e _)
      (pow_le_pow_left₀ (nonneg _) sm _) (sq_nonneg _) (pow_nonneg (T.pos _).le _)

def high (r : Rect) (x : Ticket) :=
  let t := peak r
  below (fracMul (fracPow t 2) (fracGap t)) (low r x) &&
    below (fracMul ⟨2,3⟩ (fracGap t)) (low r x) &&
    below ⟨1,4⟩ (low r x)

def Strong (T : Triangle) (R : ℝ) :=
  ∀ i, T.t i ^ 4 * w (T.t i) < R ∧ 4*w (T.t i) < 9*R ∧ 1 < 16*R

lemma high_sound {r : Rect} {T : Triangle} {x : Ticket} (o : Sorted T)
    (h : Here r T) (c : high r x = true) : Strong T (disk T x).r := by
  simp only [high,Bool.and_eq_true] at c
  have a := ratio_lt c.1.1
  have b := ratio_lt c.1.2
  have d := ratio_lt c.2
  have P : 0 < ((peak r).den:ℝ) := gpos
  rw [mul_val,pow_val,gap_val P] at a
  rw [mul_val,gap_val P] at b
  intro i
  have p := (T.pos i).le
  have f := upper o h i
  have g := gap_mono p f
  have gp := (gap_pos (T.pos i)).le
  have L := low_valid h x
  refine ⟨?_,?_,?_⟩
  · have t := (mul_le_mul (pow_le_pow_left₀ p f 2) g gp (sq_nonneg _)).trans_lt a
    have m := pow_lt_pow_left₀ t (mul_nonneg (sq_nonneg _) gp) (by decide : (2:ℕ) ≠ 0)
    rw [mul_pow,← pow_mul] at m
    exact m.trans_le L
  · have k : (⟨2,3⟩ : Ratio).val = 2/3 := by norm_num [Ratio.val]
    rw [k] at b
    have z := pow_lt_pow_left₀ ((mul_le_mul_of_nonneg_left g
      (show (0:ℝ) ≤ 2/3 by norm_num)).trans_lt b)
      (mul_nonneg (by norm_num) gp) (by decide : (2:ℕ) ≠ 0)
    unfold w
    linarith only [z,L]
  · have k : (⟨1,4⟩ : Ratio).val = 1/4 := by norm_num [Ratio.val]
    rw [k] at d
    have z := pow_lt_pow_left₀ d (by norm_num) (by decide : (2:ℕ) ≠ 0)
    linarith only [z,L]

def rename (σ : Equiv.Perm (Fin 3)) : Ticket → Ticket
  | .root => .root
  | .stem i j => .stem (σ i) j
  | .wing i j b c => .wing (σ i) j b c

lemma rename_injective (σ : Equiv.Perm (Fin 3)) : Function.Injective (rename σ) := by
  apply Function.LeftInverse.injective (g:=rename σ.symm)
  intro x;cases x <;> simp [rename]

lemma rename_eq (T : Triangle) (σ : Equiv.Perm (Fin 3)) (a : Ticket) :
    (disk (Reorder.shape T σ) a).r = (disk T (rename σ a)).r := by
  cases a with
  | root => rfl
  | stem i j => simp only [rename,disk,chainDisc_r,Reorder.shape]
  | wing i j b c => rfl

inductive Bands where
  | outside
  | leaf (l : List Ticket)
  | wide (a b : Bands)
  | high (a b : Bands)

def check : Rect → Bands → Bool
  | r,.outside => Cells.outside r
  | r,.leaf l => (l.length == 13) && decide l.Nodup && l.all (high r)
  | r,.wide a b => check (left r) a && check (right r) b
  | r,.high a b => check (bottom r) a && check (top r) b

def Plenty (T : Triangle) : Prop :=
  ∃ l : List Ticket, l.length = 13 ∧ l.Nodup ∧
     ∀ x ∈ l, Strong T (disk T x).r

theorem bands {c : Bands} {r : Rect} {T : Triangle} (o : Sorted T) (h : Here r T)
    (ok : check r c = true) : Plenty T := by
  induction c generalizing r with
  | outside => exact (outside_false o h ok).elim
  | leaf l =>
    simp only [check,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
    obtain ⟨⟨len,nd⟩,valid⟩ := ok
    exact ⟨_,len,nd,fun x mem => high_sound o h
      (List.all_eq_true.mp valid x mem)⟩
  | wide a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitX h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)
  | high a b ia ib =>
    simp only [check,Bool.and_eq_true] at ok
    exact (splitY h).elim (fun e => ia e ok.1) (fun e => ib e ok.2)

theorem rotate (T : Triangle) (σ : Equiv.Perm (Fin 3)) (h : Plenty (Reorder.shape T σ)) :
    Plenty T := by
  obtain ⟨l,len,nd,f⟩ := h
  refine ⟨l.map (rename σ),by simpa,nd.map (rename_injective σ),?_⟩
  intro x m i
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp m
  rw [← rename_eq]
  simpa only [Reorder.shape,Equiv.apply_symm_apply] using f a ha (σ.symm i)

end MelissenBridge.Series
