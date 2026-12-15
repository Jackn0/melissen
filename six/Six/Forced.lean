import Six.Equality

namespace MelissenBridge.Ties
open Malfatti Triangle Six Model

variable {T : Triangle} {m : Counts} {D E : Disc} {i : Fin 3} {b : Bool} {s : List Disc}

lemma beats_gap (T : Triangle) (m : Counts) (h : (∑ i, m i) ≤ 2) :
    ∃ i, gapR T < (head T m i).r := by
  obtain ⟨a,pk⟩ := peak_exists T
  obtain ⟨i,lt⟩ := gap_lt_some_head T m h a
  refine ⟨i,?_⟩
  rw [peak_val pk,w,head,chainDisc_r,Nat.mul_comm,pow_mul]
  exact pow_lt_pow_left₀ lt (gap_pos (T.pos a)).le (by decide)

lemma head_choice (rep : Represents T m s) (h : Largest T s D)
    (big : gapR T < D.r) :
    ∃ i, Top T m i ∧ D = head T m i ∧ Represents T (inc m i) (D::s) := by
  have fit := (rep.free _).mp h.1
  obtain ⟨i,b,hb,lb⟩ := choose_side T D
  have se : ∀ j ≤ m i, D.NoOverlap (T.chainDisc i j) := by
    intro j hj
    cases j with
    | zero =>
      rw [chainDisc,Nat.mul_zero,pow_zero,cornerDisc_one]
      exact fit.2.2 none
    | succ j => exact fit.2.2 (some ⟨i,⟨j,hj⟩⟩)
  have ge (j : Fin 3) : (head T m j).r ≤ D.r :=
    h.2 _ ((rep.free _).mpr (head_fits T m j))
  rcases chain_cover lb hb fit.2.1 se with sm|lo
  · exact (big.not_ge (sm.trans (gap_upper T i))).elim
  have eq := head_exact fit lb lo (se (m i) le_rfl) (ge i)
  subst D
  have top : Top T m i := by
    intro j
    rw [← head_sq,← head_sq]
    exact pow_le_pow_left₀ head_pos.le (ge j) 2
  obtain ⟨a,pk⟩ := peak_exists T
  exact ⟨i,top,rfl,rep.take top pk ((gap_upper T a).trans big.le)⟩

theorem early_walk {k : ℕ} (w : Walk T s) (len : s.length = k+1) (size : k ≤ 3) :
    ∃ m, Run T k m ∧ Represents T m s := by
  induction k generalizing s with
  | zero =>
    cases w with
    | start => contradiction
    | @step t D _ h =>
      have e : t = [] := List.eq_nil_of_length_eq_zero (by simpa using len)
      subst t
      rw [first_forced h]
      exact ⟨_,.start,first_rep T⟩
  | succ k ih =>
    cases w with
    | start => simp at len
    | @step t D wr best =>
      obtain ⟨m,run,rep⟩ := ih wr (by simpa using len) (by omega)
      obtain ⟨j,lt⟩ := beats_gap T m (by rw [run.inv.1]; omega)
      obtain ⟨i,top,_,next⟩ := head_choice rep best
        (lt.trans_le (best.2 _ ((rep.free _).mpr (head_fits _ _ _))))
      exact ⟨_,.pick run i top,next⟩

/-- The two equal candidate gaps have centres at least four of their
radii apart. Thus one additional disc of at most that radius cannot
obstruct both, even if it is completely unrelated to the construction. -/
theorem wide (T : Triangle) (i : Fin 3) :
    (4*w (T.t i))^2 ≤ ((extra T i false).x-(extra T i true).x)^2 +
      ((extra T i false).y-(extra T i true).y)^2 := by
  have p := T.pos i
  have bound : 4*w (T.t i) ≤ coeff (T.t i) * (4*T.t i/(1+T.t i^2)) := by
    unfold coeff w gap
    field_simp
    linarith only [p]
  have norm : ((T.normal (i+1)).1 - (T.normal (i+2)).1)^2 +
      ((T.normal (i+1)).2 - (T.normal (i+2)).2)^2 = (4*T.t i/(1+T.t i^2))^2 := by
    have a := T.dot_normal_self (i+1)
    have b := T.dot_normal_self (i+2)
    have c := T.dot_normal_corner i
    have d : 2-2*cos4 (T.t i) = (4*T.t i/(1+T.t i^2))^2 := by
      unfold cos4; field_simp; ring
    unfold dot at a b c
    linear_combination a + b - 2*c + d
  apply le_trans (pow_le_pow_left₀ (by linarith [wpos p]) bound 2)
  rw [mul_pow,← norm]
  simp [extra,side]
  exact le_of_eq (by ring)

lemma spare (T : Triangle) (i : Fin 3) (low : 0 ≤ D.r) (small : D.r ≤ w (T.t i)) :
    ∃ b, (extra T i b).NoOverlap D := by
  by_contra! h
  have f := h false
  have g := h true
  simp only [Disc.NoOverlap,extra_r,not_le] at f g
  have l := wpos (T.pos i)
  have upper := pow_le_pow_left₀ (add_nonneg l.le low)
    (add_le_add_right small (w (T.t i))) 2
  linarith only [wide T i,f,g,upper,
    sq_nonneg ((extra T i false).x + (extra T i true).x - 2*D.x),
    sq_nonneg ((extra T i false).y + (extra T i true).y - 2*D.y)]

end MelissenBridge.Ties
