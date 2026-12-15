import Six.Catalog
namespace MelissenBridge.Model
open Malfatti Triangle Six Reverse

noncomputable section
variable (T : Triangle) (i : Fin 3)

def shrink (D : Disc) : Disc :=
  ⟨(T.chainDisc i 1).x + T.t i ^ 2 * D.x,
   (T.chainDisc i 1).y + T.t i ^ 2 * D.y,
   T.t i ^ 2 * D.r⟩

def scale : ℕ → Disc → Disc
  | 0, D => D
  | j+1, D => shrink T i (scale j D)

lemma scale_succ (j : ℕ) (D : Disc) :
    scale T i (j+1) D = scale T i j (shrink T i D) := by
  induction j with
  | zero => rfl
  | succ j ih => exact congrArg (shrink T i) ih

@[simp] lemma scale_r (j : ℕ) (D : Disc) :
    (scale T i j D).r = (T.t i ^ 2)^j * D.r := by
  induction j with
  | zero => simp [scale]
  | succ j ih => simp [scale,shrink,ih,pow_succ]; ring

lemma scale_cross (j : ℕ) {D E : Disc} (h : Cross D E) :
    Cross (scale T i j D) (scale T i j E) := by
  induction j with
  | zero => exact h
  | succ j ih =>
    obtain ⟨u,l⟩ := ih
    simp only [scale,shrink,Cross]
    constructor
    · rw [← mul_add]
      exact mul_nonneg (sq_nonneg _) u
    · linarith only [mul_le_mul_of_nonneg_left l (sq_nonneg (T.t i^2))]

lemma scale_reach (j : ℕ) {D : Disc} (b : Bool) (h : Reach T D (side i b)) :
    Reach T (scale T i j D) (side i b) := by
  induction j with
  | zero => exact h
  | succ j ih =>
    have e : dot (T.normal (side i b)) (T.chainDisc i 1).centre = 1-T.t i^2 := by
      rw [chainDisc,side_touch]
    rw [scale]
    simp only [Reach,shrink,Disc.centre,dot] at e ih ⊢
    linarith only [e,mul_le_mul_of_nonneg_left ih (sq_nonneg (T.t i))]

def node (j : ℕ) := scale T i j incircle
def pad (j : ℕ) (b : Bool) := scale T i j (extra T i b)

lemma center_wall (k : Fin 3) : Reach T incircle k := by simp [Reach,incircle,dot,Disc.centre]
lemma node_wall (j : ℕ) (b : Bool) : Reach T (node T i j) (side i b) :=
  scale_reach T i j b (center_wall T _)

lemma pad_wall (j : ℕ) (b : Bool) : Reach T (pad T i j b) (side i b) :=
  scale_reach T i j b (by rw [Reach,extra_touch,extra_r]; linarith)

lemma first_node : shrink T i incircle = T.chainDisc i 1 := by
  simp [shrink,incircle,chainDisc,cornerDisc]

lemma neighbors (j : ℕ) : Cross (node T i j) (node T i (j+1)) := by
  unfold node
  rw [scale_succ,first_node]
  apply scale_cross
  constructor
  · simp [incircle,chainDisc_r]; positivity
  · rw [← cut_frame T i false,head_cut,chainDisc,side_touch]
    simp [cut,incircle,dot,cross,Disc.centre,cornerDisc_r]
    exact le_of_eq (by ring)

lemma pad_parent (j : ℕ) (b : Bool) : Cross (pad T i j b) (node T i j) := by
  apply scale_cross
  constructor
  · exact add_nonneg (wpos (T.pos i)).le (by simp [incircle])
  · rw [← cut_frame T i b, extra_touch, extra_cut, ite_eq_left rfl, extra_r]
    have a : cut T i b incircle = 0 := by cases b <;> simp [cut,cross,incircle,Disc.centre]
    have e : dot (T.normal (side i b)) incircle.centre = 0 := by simp [incircle, Disc.centre, dot]
    rw [a,e]
    simp only [incircle,w]
    exact le_of_eq (by ring)

lemma pad_child (j : ℕ) (b : Bool) : Cross (pad T i j b) (node T i (j+1)) := by
  unfold node
  rw [scale_succ,first_node]
  apply scale_cross
  constructor
  · apply add_nonneg (wpos (T.pos i)).le
    rw [chainDisc_r]; exact pow_nonneg (T.pos i).le _
  · rw [← cut_frame T i b,extra_touch,extra_cut,ite_eq_left rfl,head_cut,extra_r,chainDisc,
        side_touch,cornerDisc_r]
    have p := T.pos i
    norm_num [w,gap]
    exact le_of_eq (by field_simp; ring)

lemma pad_same (j : ℕ) (b : Bool) : Cross (pad T i j b) (pad T i j b) := by
  apply scale_cross
  exact ⟨add_nonneg (wpos (T.pos i)).le (wpos (T.pos i)).le,
    by simp; positivity⟩

end
end MelissenBridge.Model
