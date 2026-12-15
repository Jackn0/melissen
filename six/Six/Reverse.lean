import Six.ExactTrace

/-! A reverse packing only has to cross the walls and overlap the pairs
prescribed by the contact graph. It need not fit inside the triangle.
The variational estimate works for all sizes. -/
namespace MelissenBridge.Reverse
open Malfatti Triangle Variational Filter Topology
open Sweep
variable {T : Triangle} {n : ℕ} {P : Packing T n} {Q : Fin n → Disc}

def Cross (A B : Disc) : Prop :=
  0 ≤ A.r+B.r ∧ (A.x-B.x)^2+(A.y-B.y)^2 ≤ (A.r+B.r)^2

def Reach (T : Triangle) (A : Disc) (k : Fin 3) : Prop :=
  1 ≤ dot (T.normal k) A.centre + A.r

def Test (T : Triangle) (Q : Fin n → Disc) : Slot n → Prop
  | none => True
  | some (.inl (i,k)) => Reach T (Q i) k
  | some (.inr (i,j)) => Cross (Q i) (Q j)

def Valid (P : Packing T n) (Q : Fin n → Disc) := ∀ e ∈ edges P, Test T Q e

noncomputable def cost (Q : Fin n → Disc) := ∑ i, (Q i).r^2

lemma Cross.symm {A B : Disc} (h : Cross A B) : Cross B A := by
  unfold Cross at *
  rw [add_comm B.r,← neg_sq (B.x-A.x),← neg_sq (B.y-A.y), neg_sub,neg_sub]
  exact h

lemma Valid.touch (v : Valid P Q) {i j : Fin n} (ne : i ≠ j)
    (h : Touches (P.disc i) (P.disc j)) : Cross (Q i) (Q j) := by
  rcases lt_or_gt_of_ne ne with h'|h'
  · exact v _ (mem_disc.mpr ⟨h',h⟩)
  · exact Cross.symm (v _ (mem_disc.mpr ⟨h',Rigid.touches_symm h⟩))

lemma cauchy {a b x y R S : ℝ} (ab : a^2+b^2 = R^2)
    (xy : x^2+y^2 ≤ S^2) (r : 0 ≤ R) (s : 0 ≤ S) : a*x+b*y ≤ R*S := by
  have h : (a*x+b*y)^2 ≤ (R*S)^2 := by
    rw [mul_pow, ← ab]
    linarith only [sq_nonneg (a*y-b*x),
      mul_le_mul_of_nonneg_left xy (add_nonneg (sq_nonneg a) (sq_nonneg b))]
  by_contra! h'
  exact h.not_gt (pow_lt_pow_left₀ h' (mul_nonneg r s) (by decide))

def away (A U : Disc) (t : ℝ) : Disc :=
  ⟨A.x+t*(A.x-U.x),A.y+t*(A.y-U.y),A.r+t*(A.r-U.r)⟩

lemma apart {A B U V : Disc} {t : ℝ} (a : 0 < A.r) (b : 0 < B.r)
    (touch : Touches A B) (h : Cross U V) (ht : 0 ≤ t)
    (u : 0 ≤ (away A U t).r) (v : 0 ≤ (away B V t).r) :
    (away A U t).NoOverlap (away B V t) := by
  have r := add_pos a b
  have d := cauchy (R := A.r+B.r) (S := U.r+V.r)
    (a := A.x-B.x) (b := A.y-B.y) (x:=U.x-V.x) (y:=U.y-V.y)
    (Eq.symm touch) h.2 r.le h.1
  let X := (away A U t).x - (away B V t).x
  let Y := (away A U t).y - (away B V t).y
  let S := (away A U t).r + (away B V t).r
  have e : (A.r+B.r)*S ≤ (A.x-B.x)*X + (A.y-B.y)*Y := by
    unfold Touches at touch
    dsimp [X,Y,S,away]
    linarith only [mul_le_mul_of_nonneg_left d ht,
      congrArg (fun z => (1+t)*z) touch]
  have f := pow_le_pow_left₀ (mul_nonneg r.le (add_nonneg u v)) e 2
  rw [mul_pow] at f
  change S^2 ≤ X^2+Y^2
  apply le_of_mul_le_mul_left _ (sq_pos_of_pos r)
  unfold Touches at touch
  rw [touch] at f ⊢
  linarith only [f,sq_nonneg ((A.x-B.x)*Y-(A.y-B.y)*X)]

lemma preserve (O : P.RigidOptimal) (v : Valid P Q) :
    ∃ t : ℝ, 0 < t ∧ ∃ R : Packing T n, ∀ i, R.disc i = away (P.disc i) (Q i) t := by
  let f := fun i t => away (P.disc i) (Q i) t
  have rad : ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ i, 0 < (f i t).r := by
    refine eventually_all.mpr fun i => eventually_pos ?_ ?_
    · simp only [f,away]; fun_prop
    · simpa [f,away] using O.r_pos i
  have ins : ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ i k,
        dot (T.normal k) (f i t).centre + (f i t).r ≤ 1 := by
    refine eventually_all.mpr fun i => eventually_all.mpr fun k => ?_
    by_cases hk : TouchesSide T (P.disc i) k
    · have vk : Reach T (Q i) k := v _ (mem_wall.mpr hk)
      filter_upwards [eventually_ε_pos] with t ht
      simp only [f,away,TouchesSide,Reach,dot,Disc.centre] at vk hk ⊢
      linarith only [hk,mul_le_mul_of_nonneg_left (hk.le.trans vk) ht.le]
    · have str : dot (T.normal k) (P.disc i).centre + (P.disc i).r < 1 :=
        lt_of_le_of_ne (P.inside i k) hk
      filter_upwards [eventually_pos (f := fun t =>
          1 - (dot (T.normal k) (f i t).centre + (f i t).r))
          (by simp only [dot,Disc.centre,f,away]; fun_prop)
          (by simpa [f,away] using sub_pos.mpr str)] with t ht
      exact (sub_pos.mp ht).le
  have sep : ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ i j, i ≠ j → (f i t).NoOverlap (f j t) := by
    refine eventually_all.mpr fun i => eventually_all.mpr fun j => ?_
    by_cases ne : i = j
    · exact Eventually.of_forall fun _ bad => (bad ne).elim
    by_cases h : Touches (P.disc i) (P.disc j)
    · filter_upwards [eventually_ε_pos,rad] with t ht hr
      exact fun _ => apart (O.r_pos i) (O.r_pos j) h (v.touch ne h) ht.le (hr i).le (hr j).le
    · have str : ((P.disc i).r + (P.disc j).r)^2 <
          ((P.disc i).x-(P.disc j).x)^2+((P.disc i).y-(P.disc j).y)^2 :=
          lt_of_le_of_ne (P.noOverlap ne) h
      filter_upwards [eventually_pos (f := fun t =>
        ((f i t).x-(f j t).x)^2+((f i t).y-(f j t).y)^2 - ((f i t).r+(f j t).r)^2)
        (by simp only [f,away]; fun_prop)
        (by simpa [f,away] using sub_pos.mpr str)] with t ht
      exact fun _ => (sub_pos.mp ht).le
  obtain ⟨t,ht,hr,hi,hs⟩ := (eventually_ε_pos.and (rad.and (ins.and sep))).exists
  exact ⟨t,ht,⟨fun i => f i t,fun i => (hr i).le,hi,fun i j hij => hs i j hij⟩,fun _ => rfl⟩

theorem strengthened (O : P.RigidOptimal) (v : Valid P Q) :
    P.area + (∑ i, ((P.disc i).r - (Q i).r)^2) ≤ cost Q := by
  obtain ⟨t,ht,R,eq⟩ := preserve O v
  have bound : t*(P.area + (∑ i, ((P.disc i).r - (Q i).r)^2) - cost Q) ≤ R.area - P.area := by
    simp only [Packing.area,cost,← Finset.sum_add_distrib,← Finset.sum_sub_distrib,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    rw [eq]
    simp only [away]
    linarith only [sq_nonneg (t*((P.disc i).r-(Q i).r))]
  exact sub_nonpos.mp (nonpos_of_mul_nonpos_right
    (bound.trans (sub_nonpos.mpr (O.optimal R))) ht)

theorem upper (O : P.RigidOptimal) (v : Valid P Q) : P.area ≤ cost Q :=
  le_trans (le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => sq_nonneg _)) (strengthened O v)

end MelissenBridge.Reverse
