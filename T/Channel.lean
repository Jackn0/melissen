import T.Tall
namespace MelissenBridge.Series
open Malfatti Triangle Six Model Ties Further

/-- Coordinates relative to a pair of successive discs, normalized by the
larger radius. The sloping bound is the line between the two centres. -/
structure Channel (t r z h : ℝ) : Prop where
  p : 0 < t
  l : t < 1
  lo : 0 ≤ z
  up : z ≤ 2*t
  low : r ≤ h
  high : 2*t*h ≤ 2*t-(1-t^2)*z
  A : (1+r)^2 ≤ z^2+(h-1)^2
  B : (t^2+r)^2 ≤ (2*t-z)^2+(h-t^2)^2

def Avoid (s r z h : ℝ) : Prop :=
  (s^2+r)^2 ≤ (2*s-z)^2+(h-s^2)^2

variable {t r z h a s : ℝ} {T : Triangle} {i : Fin 3} {b : Bool} {D : Disc}

lemma channel (p : 0 < a) (le : cut T i b D ≤ cut T i (!b) D)
    (hin : D.Inside T)
    (lo : foot (T.t i) a ≤ cut T i b D)
    (hi : cut T i b D ≤ foot (T.t i) (a*T.t i^2))
    (A : D.NoOverlap (T.cornerDisc i a))
    (B : D.NoOverlap (T.cornerDisc i (a*T.t i^2))) :
    Channel (T.t i) (D.r/a) ((cut T i b D - foot (T.t i) a)/a) (depth T i b D/a) := by
  have adv := Six.advance (T.pos i) (T.lt_one i) a
  have A' := sep_chain_wall b A
  have B' := sep_chain_wall b B
  rw [adv] at B' hi
  refine ⟨T.pos i,T.lt_one i,div_nonneg (sub_nonneg.mpr lo) p.le,?_,
    div_le_div_of_nonneg_right (radius_depth hin) p.le,?_,?_,?_⟩
  · rw [div_le_iff₀ p]
    linarith only [hi]
  · field_simp
    linarith only [depth_le le a]
  · field_simp
    linarith only [A']
  · field_simp
    linarith only [B']

lemma avoid (p : 0 < a) (no : D.NoOverlap (bead T i b a s)) :
    Avoid s (D.r/a) ((cut T i b D-foot (T.t i) a)/a) (depth T i b D/a) := by
  unfold Disc.NoOverlap at no
  rw [← cut_frame T i b,face,horizontal,rad] at no
  unfold Avoid depth
  field_simp
  linarith only [no]

lemma identify (p : 0 < a) (hr : D.r/a = s^2)
    (hz : (cut T i b D-foot (T.t i) a)/a = 2*s) (hh : depth T i b D/a = s^2) :
    D = bead T i b a s := by
  rw [div_eq_iff p.ne'] at hr hz hh
  apply coordinates (T:=T) (i:=i) (b:=b)
  · rw [rad,hr,mul_comm]
  · rw [horizontal]
    linarith only [hz]
  · rw [hh,depth,face]
    ring

theorem Channel.primary (q : Channel t r z h) (ge : w t ≤ r) :
    r = w t ∧ z = 2*gap t ∧ h = w t :=
  primary_eq q.p q.l q.lo q.up q.low q.high q.A q.B ge

lemma radius_bound (p : 0 < t) (l : t < 1) : t^2 ≤ 4*w t := by
  have m : t ≤ 2*gap t := by rw [gap];field_simp;nlinarith
  unfold w
  linarith only [pow_le_pow_left₀ p.le m 2]

lemma right_bound (p : 0 < t) (l : t < 1) :
    9 * (t^2 * w (1/(1+t))) ≤ 4*w t := by
  have h : 3*(t*gap (1/(1+t))) ≤ 2*gap t := by
    unfold gap
    field_simp
    nlinarith
  have pos := gap_pos (show 0 < 1/(1+t) by positivity)
  unfold w
  linarith only [pow_le_pow_left₀ (by positivity) h 2]

theorem Channel.reduce (q : Channel t r z h) (big : 4*w t < 9*r)
    (f : Avoid (gap t) r z h) : Channel (gap t) r z h := by
  obtain ⟨p,l,lo,up,low,high,A,B⟩ := q
  have C : (w t+r)^2 ≤ (2*gap t-z)^2+(h-w t)^2 := f
  have a := gap_pos p
  have b := gap_lt p
  have tang : (t^2+w t)^2 = (2*t-2*gap t)^2+(t^2-w t)^2 := by
    unfold w gap
    field_simp
    ring
  have br := (radius_bound p l).trans_lt big
  have cr := big
  have s := split_piece (pow_pos p 2) (wpos p) (show t^2 < 1 by nlinarith)
    (show w t < t^2 from pow_lt_pow_left₀ b a.le (by decide))
    (by positivity) (by linarith only [b]) (by ring) (by unfold w;ring)
    tang A B C (by linarith only [high]) br cr
  rcases s with ⟨le,ht⟩|⟨lg,hg⟩
  · exact ⟨a,b.trans l,lo,le,low,by unfold w at ht;linarith only [ht],A,C⟩
  have adv : 2*t-2*gap t = 2*t^2*(1/(1+t)) := by
    rw [gap]
    field_simp
    ring
  have co : w t = t^2*(1/(1+t))^2 := by
    rw [w,gap]
    field_simp
  let q := 1/(1+t)
  have high' : 2*q*h ≤ 2*q*t^2-(1-q^2)*(2*t-z) := by
    rw [adv,co] at hg
    apply le_of_mul_le_mul_left _ (pow_pos p 2)
    dsimp [q]
    linarith only [hg]
  have hC : (t^2*q^2+r)^2 ≤ (2*t^2*q-(2*t-z))^2 + (h-t^2*q^2)^2 := by
    unfold q
    rw [← adv,← co]
    linarith only [C]
  have v := between_gap (pow_pos p 2) (show 0 < q by unfold q;positivity)
    (sub_nonneg.mpr up) (by dsimp [q];rw [← adv];linarith only [lg]) low high' B hC
  have e := (mul_le_mul_of_nonneg_left v (by norm_num : (0:ℝ) ≤ 9)).trans (right_bound p l)
  exact (big.not_ge e).elim


theorem Channel.third (q : Channel t r z h) (big : 1 < 16*r)
    (f : Avoid (gap (gap t)) r z h) (q' : Channel (gap t) r z h) : False := by
  have p := q.p
  have k : gap (gap (gap t)) ≤ 1/4 := by
    unfold gap
    field_simp
    nlinarith [q.l]
  have w0 : child (gap t) < r := by
    have c := pow_le_pow_left₀ (gap_pos (gap_pos (gap_pos p))).le k 2
    unfold child w
    linarith only [c,big]
  obtain ⟨a,b,lo,hi,fl,up,A,B⟩ := q'
  exact w0.ne ((filled a b lo hi fl up A B f w0.le).1.symm)

end MelissenBridge.Series
