import Six.Symbolic

/-! Real-variable semantics of the rectangular certificates. -/
namespace MelissenBridge.Cells
open Malfatti Reverse
noncomputable section

def UnitI (u : ℝ) := 0 ≤ u ∧ u ≤ 1
def mix (u a b : ℝ) := (1-u)*a + u*b
def blend (u : ℝ) (A B : Disc) : Disc :=
  ⟨mix u A.x B.x,mix u A.y B.y,mix u A.r B.r⟩
def interp (u v a b c d : ℝ) := mix v (mix u a b) (mix u c d)

variable {a b c d a' b' c' d' u v x y : ℝ} {A B C E : Disc}
    {T : Triangle} {k : Fin 3}

theorem split_exists (l : a ≤ x) (h : x ≤ b) : ∃ u, UnitI u ∧ x = mix u a b := by
  rcases lt_or_eq_of_le (l.trans h) with lt|eq
  · have pos := sub_pos.mpr lt
    refine ⟨(x-a)/(b-a),⟨div_nonneg (sub_nonneg.mpr l) pos.le,
      (div_le_one pos).mpr (by linarith)⟩,?_⟩
    unfold mix
    field_simp; ring
  · exact ⟨0,⟨le_rfl,zero_le_one⟩,by simp [mix]; linarith⟩

theorem mix_mono (hu : UnitI u) (l : a ≤ c) (r : b ≤ d) : mix u a b ≤ mix u c d :=
  add_le_add (mul_le_mul_of_nonneg_left l (sub_nonneg.mpr hu.2))
    (mul_le_mul_of_nonneg_left r hu.1)

theorem interp_mono (hu : UnitI u) (hv : UnitI v) (la : a ≤ a') (lb : b ≤ b')
    (lc : c ≤ c') (ld : d ≤ d') :
    interp u v a b c d ≤ interp u v a' b' c' d' :=
  mix_mono hv (mix_mono hu la lb) (mix_mono hu lc ld)

theorem sq_mix (hu : UnitI u) (a b : ℝ) : mix u a b ^ 2 ≤ mix u (a^2) (b^2) := by
  unfold mix
  linarith only [mul_nonneg (mul_nonneg hu.1 (sub_nonneg.mpr hu.2)) (sq_nonneg (a-b))]

theorem quad (hu : UnitI u) (hv : UnitI v) (a b c d : ℝ) :
    interp u v a b c d ^ 2 ≤ interp u v (a^2) (b^2) (c^2) (d^2) :=
  (sq_mix hv _ _).trans (mix_mono hv (sq_mix hu ..) (sq_mix hu ..))

theorem mix_reach (hu : UnitI u) (hA : Reach T A k) (hB : Reach T B k) :
    Reach T (blend u A B) k := by
  have h := mix_mono hu hA hB
  simp only [Reach,blend,mix,dot,Disc.centre] at h ⊢
  linarith only [h]

theorem disk_mix {X Y R Z W S : ℝ} (hu : UnitI u)
    (r : 0 ≤ R) (s : 0 ≤ S) (f : X^2+Y^2 ≤ R^2) (g : Z^2+W^2 ≤ S^2) :
    mix u X Z ^ 2 + mix u Y W ^ 2 ≤ mix u R S ^ 2 := by
  have cs : X*Z+Y*W ≤ R*S := by
    have h : (X*Z+Y*W)^2 ≤ (R*S)^2 := by
      rw [mul_pow]
      exact le_trans (show _ ≤ (X^2+Y^2)*(Z^2+W^2) by
        linarith only [sq_nonneg (X*W-Y*Z)])
        (mul_le_mul f g (by positivity) (by positivity))
    by_contra! h'
    exact h.not_gt (pow_lt_pow_left₀ h' (mul_nonneg r s) (by decide))
  unfold mix
  linarith only [mul_le_mul_of_nonneg_left f (sq_nonneg (1-u)),
    mul_le_mul_of_nonneg_left g (sq_nonneg u),
    mul_le_mul_of_nonneg_left cs (mul_nonneg (sub_nonneg.mpr hu.2) hu.1)]

theorem mix_cross (hu : UnitI u) (a : Cross A C) (b : Cross B E) :
    Cross (blend u A B) (blend u C E) := by
  have sub (x y x' y' : ℝ) : mix u x y - mix u x' y' = mix u (x-x') (y-y') := by
    unfold mix; ring
  have add (x y x' y' : ℝ) : mix u x y + mix u x' y' = mix u (x+x') (y+y') := by
    unfold mix; ring
  simp only [Cross,blend,sub,add]
  exact ⟨by simpa [mix] using mix_mono hu a.1 b.1,disk_mix hu a.1 b.1 a.2 b.2⟩

theorem swap (u v : ℝ) (A B C E : Disc) :
    blend v (blend u A B) (blend u C E) = blend u (blend v A C) (blend v B E) := by
  have m (a b c d : ℝ) : mix v (mix u a b) (mix u c d) = mix u (mix v a c) (mix v b d) := by
    unfold mix; ring
  simp only [blend,m]

end
end MelissenBridge.Cells
