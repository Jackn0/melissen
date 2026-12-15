import Six.Contacts
namespace MelissenBridge.Sweep
open Malfatti Triangle Variational
variable {T : Triangle} {n : ℕ} {A B C : Disc} {x y : ℝ} {P : Packing T n}

lemma wall_point {k : Fin 3} (h : TouchesSide T A k) :
    ∃ x, covers A x (A.y + A.r*(T.normal k).2) ∧
        (T.normal k).1*x + (T.normal k).2*(A.y + A.r*(T.normal k).2) = 1 := by
  have e := T.dot_normal_self k
  simp only [dot] at e
  refine ⟨A.x+A.r*(T.normal k).1, ?_,?_⟩
  · unfold covers
    apply le_of_eq
    linear_combination A.r^2*e
  · simp only [TouchesSide,dot,Disc.centre] at h
    linear_combination h + A.r*e

lemma wall_strict {k : Fin 3} (c : 0 < C.r) (inside : C.Inside T)
    (r : covers C x C.y) (ny : (T.normal k).2 ≠ 0) :
    (T.normal k).1*x + (T.normal k).2*C.y < 1 := by
  have t := T.dot_normal_self k
  have h := inside k
  simp only [dot,Disc.centre] at h t
  have e : (T.normal k).1^2 < 1 := by
    linarith only [t,sq_pos_of_ne_zero ny]
  have b : ((T.normal k).1*(x-C.x))^2 < C.r^2 := by
    rw [mul_pow]
    have d : (x-C.x)^2 ≤ C.r^2 := by simpa [covers] using r
    exact (mul_le_mul_of_nonneg_left d (sq_nonneg _)).trans_lt
      (by simpa using mul_lt_mul_of_pos_right e (sq_pos_of_pos c))
  have l : (T.normal k).1*(x-C.x) < C.r := by
    by_contra! u
    exact b.not_ge (pow_le_pow_left₀ c.le u _)
  linarith only [h,l]

noncomputable def lens (P : Packing T n) : Intervals n where
  lo i := (P.disc i).x - (P.disc i).r
  hi i := (P.disc i).x + (P.disc i).r
  y i := (P.disc i).y

lemma active {i : Fin n} (p : covers (P.disc i) x y) : (lens P).hit x i := by
  unfold covers at p
  have a := P.radius_nonneg i
  change (P.disc i).x - (P.disc i).r ≤ x ∧ x ≤ (P.disc i).x + (P.disc i).r
  constructor
  · by_contra! bad
    have lt : (P.disc i).r^2 < ((P.disc i).x-x)^2 :=
      pow_lt_pow_left₀ (by linarith) a (by decide)
    linarith only [lt,p,sq_nonneg (y-(P.disc i).y)]
  · by_contra! bad
    have lt : (P.disc i).r^2 < (x-(P.disc i).x)^2 :=
      pow_lt_pow_left₀ (by linarith) a (by decide)
    linarith only [lt,p,sq_nonneg (y-(P.disc i).y)]

lemma active' {i : Fin n} (p : (lens P).hit x i) : covers (P.disc i) x (P.disc i).y := by
  simp only [covers,sub_self,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,add_zero]
  simp only [Intervals.hit,lens] at p
  nlinarith only [mul_nonneg (sub_nonneg.mpr p.1) (sub_nonneg.mpr p.2)]

lemma up (P : Packing T n) (i : Fin n) : (lens P).hi i ≤ 1 := by
  simpa [lens,dot,Disc.centre] using P.inside i 0

variable {slots : List (Slot n)} (pos : ∀ i, 0 < (P.disc i).r)
    (vis : ∀ x ≤ 1, (lens P).visited x slots)
include pos vis

lemma visible_pair {i j : Fin n} (ne : i ≠ j) (ab : Touches (P.disc i) (P.disc j)) :
    pair i j ∈ slots := by
  obtain ⟨x,y,p,q⟩ := contact_point (pos i) (pos j) ab
  obtain ⟨r,ok,mem,sub⟩ := vis x ((active p).2.trans (up P i))
  apply sub
  apply pair_mem none ne ((mem i).mpr (active p)) ((mem j).mpr (active q)) ok
  intro k h lo hi
  by_contra! bad
  exact between (pos i) (pos j) (pos k) (P.noOverlap ne)
    (P.noOverlap bad.1.symm) (P.noOverlap bad.2.symm) p q (active' ((mem k).mp h)) lo hi

lemma visible_high {i : Fin n} (ab : TouchesSide T (P.disc i) 1) : wall i 1 ∈ slots := by
  obtain ⟨x,p,q⟩ := wall_point ab
  obtain ⟨r,ok,mem,sub⟩ := vis x ((active p).2.trans (up P i))
  apply sub
  apply right_mem none ((mem i).mpr (active p)) ok
  intro k h lo
  by_contra bad
  have ny : 0 < (T.normal 1).2 := by rw [normal_one]; exact sin4_pos (T.pos _) (T.lt_one _)
  have hit := active' ((mem k).mp h)
  have e := wall_strict (pos k) (P.inside k) hit ny.ne'
  have hy := lt_of_mul_lt_mul_left (show (T.normal 1).2 * (P.disc k).y <
      (T.normal 1).2 * ((P.disc i).y + (P.disc i).r * (T.normal 1).2) by linarith only [q,e]) ny.le
  rcases clear (pos i) (pos k) (P.noOverlap (Ne.symm bad)) p hit hy.ne with m|m
  · exact (lt_min_iff.mp m).1.not_ge lo
  · exact hy.not_ge (max_lt_iff.mp m).2.le

lemma visible_low {i : Fin n} (ab : TouchesSide T (P.disc i) 2) : wall i 2 ∈ slots := by
  obtain ⟨x,p,q⟩ := wall_point ab
  obtain ⟨r,ok,mem,sub⟩ := vis x ((active p).2.trans (up P i))
  apply sub
  apply left_mem ((mem i).mpr (active p)) ok
  intro k h lo
  by_contra bad
  have ny : (T.normal 2).2 < 0 := by
    rw [normal_two]
    exact neg_neg_of_pos (sin4_pos (T.pos _) (T.lt_one _))
  have hit := active' ((mem k).mp h)
  have e := wall_strict (pos k) (P.inside k) hit ny.ne
  have hy := lt_of_mul_lt_mul_left (show -(T.normal 2).2 *
      ((P.disc i).y + (P.disc i).r * (T.normal 2).2) < -(T.normal 2).2 * (P.disc k).y
        by linarith only [q,e]) (neg_nonneg.mpr ny.le)
  rcases clear (pos i) (pos k) (P.noOverlap (Ne.symm bad)) p hit hy.ne' with m|m
  · exact hy.not_ge (lt_min_iff.mp m).2.le
  · exact (max_lt_iff.mp m).1.not_ge lo

end MelissenBridge.Sweep
