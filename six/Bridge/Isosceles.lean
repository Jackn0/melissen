import Bridge.Wedge

/-! Realise the upper bound by an explicit sequence with fixed centres.
Apex is corner 0; the base is x=1, and the incentre is the origin. -/

namespace MelissenBridge.Axial
open Malfatti
variable {T : Triangle} {s q : ℝ} {n : ℕ}

lemma rel_cos (t : ℝ) : (1 + cos2 t)*t^2 = 1 - cos2 t := by
  unfold cos2
  field_simp
  ring

lemma symmetric (eq : T.t 1 = T.t 2) (small : cos2 (T.t 0) ≤ 1/24) :
    ∃ c : ℝ, 1/2 ≤ c ∧ T.normal 1 = (-cos2 (T.t 0),c) ∧
                       T.normal 2 = (-cos2 (T.t 0),-c) := by
  have a := cos4_add_of_rel _ _ _ T.angle_sum
  have b := sin4_add_of_rel _ _ _ T.angle_sum
  rw [← eq] at a b
  have e := cos4_sq_add_sin4_sq (T.t 1)
  have sp := sin4_pos (T.pos 1) (T.lt_one 1)
  have cp := cos2_pos (T.pos 0) (T.lt_one 0)
  have neg : cos4 (T.t 1) < 0 := by
    by_contra! h
    nlinarith [sin4_pos (T.pos 0) (T.lt_one 0)]
  have f : cos4 (T.t 1) = -cos2 (T.t 0) := by
    have sq : cos4 (T.t 1)^2 = cos2 (T.t 0)^2 := by linarith [cos4_eq (T.t 0)]
    nlinarith
  refine ⟨sin4 (T.t 1), ?_, ?_, ?_⟩
  · rw [f] at e
    nlinarith
  · rw [Triangle.normal_one, ← eq, f]
  · rw [Triangle.normal_two, f]

noncomputable def axis (s q : ℝ) (i : ℕ) : Disc :=
  ⟨(q^i - 1)/s, 0, q^i⟩

lemma axis_apart (hs : 0 < s) (hq : 0 < q) (rel : (1+s)*q = 1-s)
    {i j : ℕ} (h : i < j) : (axis s q i).NoOverlap (axis s q j) := by
  have hl : q ≤ 1 := by nlinarith
  have r := pow_le_pow_of_le_one hq.le hl (show i+1 ≤ j from h)
  rw [pow_succ] at r
  have x : q^i + q^j ≤ (q^i-1)/s - (q^j-1)/s := by
    rw [← sub_div, le_div_iff₀ hs]
    linarith only [r, mul_le_mul_of_nonneg_right r hs.le, congrArg (fun t => q^i*t) rel]
  unfold Disc.NoOverlap axis
  simp only [sub_self, zero_pow (by decide : 2 ≠ 0), add_zero]
  exact pow_le_pow_left₀ (by positivity) x 2

lemma axis_in {c : ℝ} (hs : 0 < s) (hq : 0 < q) (rel : (1+s)*q = 1-s)
    (h1 : T.normal 1 = (-s,c)) (h2 : T.normal 2 = (-s,-c)) (i : ℕ) :
    (axis s q i).Inside T := by
  have hl : q ≤ 1 := by nlinarith
  have r := pow_le_one₀ hq.le hl (n := i)
  have x : (q^i-1)/s ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) hs.le
  have e := mul_div_cancel₀ (q^i - 1) hs.ne'
  intro j
  fin_cases j <;> simp only [Fin.isValue, Fin.zero_eta, Fin.reduceFinMk,
      Triangle.normal_zero, h1, h2, dot, Disc.centre, axis] <;> linarith

/-- The candidate, including the incircle at index 0. -/
noncomputable def line (T : Triangle) (s q : ℝ) (n : ℕ)
    (hs : 0 < s) (hq : 0 < q) (rel : (1+s)*q = 1-s)
    (inside : ∀ i, (axis s q i).Inside T) : Packing T n where
  disc i := axis s q i.val
  radius_nonneg i := pow_nonneg hq.le _
  inside i := inside _
  noOverlap := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact axis_apart hs hq rel h
    · exact (axis_apart hs hq rel h).symm

theorem optimal (T : Triangle) (eq : T.t 1 = T.t 2)
    (budget : 24*(n:ℝ)*cos2 (T.t 0) ≤ 1) :
    ∃ P : Packing T n, (∀ i, P.disc i = axis (cos2 (T.t 0)) (T.t 0^2) i.val) ∧
      P.area = total (T.t 0^2) n ∧ P.Optimal := by
  cases n with
  | zero =>
    exact ⟨Packing.empty T, by intro i; exact Fin.elim0 i, by simp [Packing.area,total],
      by intro Q; simp [Packing.area]⟩
  | succ n =>
    have hs := cos2_pos (T.pos 0) (T.lt_one 0)
    have hq := pow_pos (T.pos 0) 2
    have rel := rel_cos (T.t 0)
    have small : cos2 (T.t 0) ≤ 1/24 := by
      rw [Nat.cast_succ] at budget
      nlinarith [mul_nonneg (Nat.cast_nonneg (α:=ℝ) n) hs.le]
    obtain ⟨c,hc,h1,h2⟩ := symmetric eq small
    exact ⟨line T _ _ _ hs hq rel (axis_in hs hq rel h1 h2), fun _ => rfl, rfl,
      upper hs hq rel (supports_of_normals hc h1 h2) budget⟩

def CanAdd (T : Triangle) (s q : ℝ) (n : ℕ) (D : Disc) : Prop :=
  0 ≤ D.r ∧ D.Inside T ∧ ∀ i : Fin n, D.NoOverlap (axis s q i.val)

theorem largest (T : Triangle) (eq : T.t 1 = T.t 2)
    (budget : 24*((n:ℝ)+1)*cos2 (T.t 0) ≤ 1) :
    IsGreatest {r : ℝ | ∃ D, CanAdd T (cos2 (T.t 0)) (T.t 0^2) n D ∧ D.r = r}
      ((T.t 0^2)^n) := by
  let s := cos2 (T.t 0)
  let q := T.t 0^2
  have hs : 0 < s := cos2_pos (T.pos 0) (T.lt_one 0)
  have hq : 0 < q := pow_pos (T.pos 0) 2
  have rel := rel_cos (T.t 0)
  have small : cos2 (T.t 0) ≤ 1/24 := by
    nlinarith [mul_nonneg (Nat.cast_nonneg (α:=ℝ) n) hs.le]
  obtain ⟨c,hc,h1,h2⟩ := symmetric eq small
  have inside := axis_in hs hq rel h1 h2
  refine ⟨⟨axis s q n, ⟨(pow_pos hq n).le, inside n, fun i =>
      (axis_apart hs hq rel i.isLt).symm⟩, rfl⟩, ?_⟩
  rintro r ⟨D,fit,rfl⟩
  let f : Option (Fin n) → Disc := fun i => i.elim D (fun j => axis s q j.val)
  have hr : ∀ i, 0 ≤ (f i).r := by
    rintro (_|i)
    · exact fit.1
    · exact (pow_pos hq i.val).le
  have hin : ∀ i, (f i).Inside T := by
    rintro (_|i)
    · exact fit.2.1
    · exact inside _
  have no : Pairwise fun i j => (f i).NoOverlap (f j) := by
    rintro (_|i) (_|j) hij
    · exact absurd rfl hij
    · exact fit.2.2 j
    · exact (fit.2.2 i).symm
    · exact (line T s q n hs hq rel inside).noOverlap (i:=i) (j:=j)
        (fun e => hij (congrArg some e))
  let e : Option (Fin n) ≃ Fin (n+1) := Fintype.equivFinOfCardEq (by simp)
  have v := upper hs hq rel (supports_of_normals hc h1 h2)
    (n:=n+1) (by rw [Nat.cast_succ]; exact budget) (Packing.ofEquiv e f hr hin no)
  rw [Packing.area_ofEquiv, Fintype.sum_option, total_step] at v
  change D.r^2 + total q n ≤ total q n + (q^n)^2 at v
  change D.r ≤ q^n
  nlinarith [pow_pos hq n]

end MelissenBridge.Axial
