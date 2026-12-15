import Bridge.Axial

namespace MelissenBridge.Axial
open Malfatti
variable {s q : ℝ} {n : ℕ} {T : Triangle}

/-- Support bounds in the base-normal coordinate system. -/
noncomputable def slack (s : ℝ) (D : Disc) := 1 + s*D.x - D.r

def Supported (T : Triangle) (s : ℝ) : Prop :=
  ∀ D : Disc, D.Inside T → D.x + D.r ≤ 1 ∧ |D.y| ≤ 2*slack s D

lemma supports_of_normals {c : ℝ} (hc : 1/2 ≤ c)
    (h1 : T.normal 1 = (-s,c)) (h2 : T.normal 2 = (-s,-c)) : Supported T s := by
  intro D h
  have a := h 0
  have b := h 1
  have e := h 2
  simp only [Triangle.normal_zero, h1,h2,dot, Disc.centre] at a b e
  refine ⟨by linarith, ?_⟩
  unfold slack
  rw [abs_le]
  rcases le_total D.y 0 with h|h
  · constructor <;> nlinarith [mul_le_mul_of_nonpos_right hc h]
  · constructor <;> nlinarith [mul_le_mul_of_nonneg_right hc h]

lemma sep {A B : Disc} (ha : |A.y| ≤ 2 * slack s A) (hb : |B.y| ≤ 2 * slack s B)
    (order : B.x ≤ A.x) (apart : A.NoOverlap B) :
    A.r + B.r ≤ (A.x - B.x) + 2 * (slack s A + slack s B) := by
  have hy : |A.y-B.y| ≤ 2*(slack s A + slack s B) := by
    linarith [abs_sub A.y B.y]
  have zero := abs_nonneg (A.y-B.y)
  have x := sub_nonneg.mpr order
  have y := mul_nonneg x zero
  unfold Disc.NoOverlap at apart
  have h : A.r + B.r ≤ (A.x - B.x) + |A.y-B.y| := by
    nlinarith [sq_abs (A.y-B.y)]
  linarith

lemma next {A B : Disc} (hs : 0 < s) (rel : (1+s)*q = 1-s)
    (ha : |A.y| ≤ 2 * slack s A) (hb : |B.y| ≤ 2 * slack s B)
    (order : B.x ≤ A.x) (apart : A.NoOverlap B) :
    B.r + (1-3*s)*slack s B ≤ q*(A.r + (1-3*s)*slack s A) + 6*s*slack s A := by
  have pa : 0 ≤ slack s A := by linarith [abs_nonneg A.y]
  have pb : 0 ≤ slack s B := by linarith [abs_nonneg B.y]
  have h := mul_le_mul_of_nonneg_left (sep ha hb order apart) hs.le
  have balance : (1+s)*(B.r + slack s B) ≤
      (1-s)*(A.r + slack s A) + 3*s*(slack s A + slack s B) := by
    unfold slack at h ⊢
    linarith only [h]
  apply le_of_mul_le_mul_left _ (by linarith : 0 < 1+s)
  have re := congrArg (fun t : ℝ => t*(A.r + (1-3*s)*slack s A)) rel
  linarith only [balance, re, mul_nonneg (sq_nonneg s) pa, mul_nonneg (sq_nonneg s) pb]

noncomputable def total (q : ℝ) (m : ℕ) := ∑ i : Fin m, (q^i.val)^2

lemma total_step (q : ℝ) (m : ℕ) : total q (m+1) = total q m + (q^m)^2 := by
  simp [total,Fin.sum_univ_castSucc]

lemma bound_large (hs : 0 < s) (hq : 0 < q) (rel : (1+s)*q = 1-s)
    (supp : Supported T s) (budget : 24*((n:ℝ)+1)*s ≤ 1)
    (P : Packing T (n+1)) (large : ∀ i, q^n < (P.disc i).r) : P.area ≤ total q (n+1) := by
  let f := fun i => -(P.disc i).x
  let σ := Tuple.sort f
  let A := P.disc ∘ σ
  let r := fun i => (A i).r
  let d := fun i => slack s (A i)
  have valid (i) : (A i).Inside T := P.inside _
  have hw (i) := supp (A i) (valid i)
  have hd (i) : 0 ≤ d i := by
    dsimp only [d]
    linarith [(hw i).2, abs_nonneg (A i).y]
  have base : r 0 + (1-3*s)*d 0 ≤ 1 := by
    have pos := hd 0
    have upper := Disc.radius_le_one (valid 0)
    have lim := (hw 0).1
    have h : (A 0).x ≤ d 0 := by
      rcases le_total (A 0).x 0 with p|p
      · exact p.trans pos
      · dsimp only [d,slack]
        nlinarith
    dsimp only [r,d,slack] at *
    nlinarith [mul_le_mul_of_nonneg_left h hs.le]
  have hl : q ≤ 1 := by nlinarith
  have power := power_bounds hs hq rel budget
  have rad (i) : 1/2 ≤ r i ∧ r i ≤ 1 :=
    ⟨(power (Fin.last n)).1.trans (large (σ i)).le, Disc.radius_le_one (valid i)⟩
  have order (i : Fin n) : (A i.succ).x ≤ (A i.castSucc).x := by
    have h := Tuple.monotone_sort f (Fin.castSucc_lt_succ : i.castSucc < i.succ).le
    exact neg_le_neg_iff.mp h
  have no (i : Fin n) : (A i.castSucc).NoOverlap (A i.succ) :=
    P.noOverlap (σ.injective.ne (Fin.castSucc_lt_succ : i.castSucc < i.succ).ne)
  have drift := telescope r d hs hq hl hd base
    (fun i => next hs rel (hw _).2 (hw _).2 (order i) (no i))
  have h := energy r d hs budget rad hd power drift
  have e : ∑ i, r i ^ 2 = P.area := Equiv.sum_comp σ (fun i => (P.disc i).r^2)
  exact e ▸ h

/-- Unconditional for every shape satisfying the explicit support and aperture
bounds. No contact classification and no numerical oracle are used. -/
theorem upper (hs : 0 < s) (hq : 0 < q) (rel : (1+s)*q = 1-s)
    (supp : Supported T s) (budget : 24*(n:ℝ)*s ≤ 1) :
    ∀ P : Packing T n, P.area ≤ total q n := by
  induction n with
  | zero => intro P; simp [Packing.area, total]
  | succ n ih =>
    rw [Nat.cast_succ] at budget
    have prev := ih (by linarith)
    intro P
    by_contra! h
    rw [total_step] at h
    have hb := bound_large hs hq rel supp budget P (first_failure prev P h)
    rw [total_step] at hb
    exact h.not_ge hb

end MelissenBridge.Axial
