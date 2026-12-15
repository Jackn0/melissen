import Six.Walk

/-! A greedy run through six discs in every triangle, and its closed area
formulas. Only the first four values are identified with Hervay's chain bound. -/
namespace MelissenBridge.Six
open Malfatti Triangle
noncomputable section

def gapR (T : Triangle) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty fun a => w (T.t a)

def five (T : Triangle) : ℝ :=
  max (greedyArea T 5) (greedyArea T 4 + gapR T ^ 2)

def six (T : Triangle) : ℝ :=
  max (greedyArea T 6) (five T + gapR T ^ 2)

variable {T : Triangle} {a i : Fin 3} {m : Counts} {s : List Disc}

lemma peak_val (peak : Peak T a) : gapR T = w (T.t a) := by
  apply le_antisymm
  · exact (Finset.sup'_le_iff _ _).mpr (fun j _ => peak j)
  · exact Finset.le_sup' (f := fun j => w (T.t j)) (Finset.mem_univ a)

lemma next_top (T : Triangle) (m : Counts) : ∃ i, Top T m i := by
  obtain ⟨i,_,h⟩ := Finset.exists_max_image Finset.univ (fun i => value T i (m i))
    Finset.univ_nonempty
  exact ⟨i,fun j => h j (Finset.mem_univ j)⟩

lemma head_step {k : ℕ} (run : Run T k m) (top : Top T m i) :
    greedyArea T (k+2) = greedyArea T (k+1) + (head T m i).r^2 := by
  rw [← (Run.pick run i top).exact_area,inc_area,run.exact_area,head_sq]

lemma next_head_le {j : Fin 3} (top : Top T m i) :
    (head T (inc m i) j).r ≤ (head T m i).r := by
  apply (sq_le_sq₀ head_pos.le head_pos.le).mp
  rw [head_sq,head_sq]
  exact (value_anti T j (Nat.le_add_right _ _)).trans (top j)

lemma gap_best (rep : Represents T m s) (peak : Peak T a) (top : Top T m i)
    (le : (head T m i).r ≤ w (T.t a)) (b : Bool) : Largest T s (extra T a b) := by
  refine ⟨(rep.free _).mpr (extra_fits T a b m), fun E f => ?_⟩
  simpa only [max_eq_right le,extra_r] using free_bound rep top peak f

lemma after_gap (rep : Represents T m s) (peak : Peak T a) (top : Top T m i)
    (le : (head T m i).r ≤ w (T.t a)) :
    Largest T (extra T a false :: s) (extra T a true) := by
  have h := gap_best rep peak top le true
  exact ⟨free_cons.mpr ⟨h.1,(extra_pair T a).symm⟩,
    fun E f => h.2 E (free_cons.mp f).1⟩

/-- The last two additions to the same four-disc prefix. -/
theorem last_two (run : Run T 3 m) (rep : Represents T m s) :
    ∃ A B : Disc, Largest T s A ∧ Largest T (A::s) B ∧
      area (A::s) = five T ∧ area (B::A::s) = six T := by
  obtain ⟨a,pk⟩ := peak_exists T
  obtain ⟨i,h⟩ := next_top T m
  obtain ⟨j,h'⟩ := next_top T (inc m i)
  have e5 : five T = greedyArea T 4 + max ((head T m i).r^2) (w (T.t a)^2) := by
    rw [five, peak_val pk,head_step run h]
    exact (add_max _ _ _).symm
  have e6 : six T = max (greedyArea T 4 + (head T m i).r^2 + (head T (inc m i) j).r^2)
      (five T + w (T.t a)^2) := by
    rw [six,peak_val pk,head_step (.pick run i h) h',head_step run h]
  have e4 : area s = greedyArea T 4 := rep.score.trans run.exact_area
  rcases le_total (w (T.t a)) (head T m i).r with ch | gp
  · have rep' := rep.take h pk ch
    have best : Largest T s (head T m i) := by
      refine ⟨(rep.free _).mpr (head_fits _ _ _), fun E f => ?_⟩
      simpa only [max_eq_left ch] using free_bound rep h pk f
    rw [max_eq_left (pow_le_pow_left₀ (wpos (T.pos a)).le ch 2)] at e5
    have eq : area (head T m i :: s) = five T := by rw [area_cons,e4,e5]
    rcases le_total (w (T.t a)) (head T (inc m i) j).r with ch' | gp'
    · refine ⟨_,head T (inc m i) j,best,⟨(rep'.free _).mpr (head_fits _ _ _),?_⟩,eq,?_⟩
      · intro E f
        simpa only [max_eq_left ch'] using free_bound rep' h' pk f
      · rw [area_cons,eq,e6,e5,max_eq_left
          (add_le_add_right (pow_le_pow_left₀ (wpos (T.pos a)).le ch' 2) _)]
    · refine ⟨_,_,best,gap_best rep' pk h' gp' false,eq,?_⟩
      rw [area_cons,eq,e6,e5,extra_r,max_eq_right
        (add_le_add_right (pow_le_pow_left₀ head_pos.le gp' 2) _)]
  · have l := pow_le_pow_left₀ head_pos.le gp 2
    have l' := pow_le_pow_left₀ head_pos.le ((next_head_le (j:=j) h).trans gp) 2
    rw [max_eq_right l] at e5
    refine ⟨_,_,gap_best rep pk h gp false,after_gap rep pk h gp,?_,?_⟩
    · rw [area_cons,extra_r,e4,e5]
    · rw [area_cons,area_cons,extra_r,extra_r,e4,e6,e5,max_eq_right (by linarith only [l,l'])]

theorem greedy_run (T : Triangle) :
    ∃ s : List Disc, ∃ A B : Disc, s.length = 4 ∧ Walk T (B::A::s) ∧
      area s = greedyArea T 4 ∧ area (A::s) = five T ∧ area (B::A::s) = six T := by
  obtain ⟨m,run⟩ := run_exists T 3
  obtain ⟨s,rep⟩ := run_rep run le_rfl
  obtain ⟨A,B,a,b,ea,eb⟩ := last_two run rep
  exact ⟨s,A,B,by rw [rep.length,run.inv.1],.step (.step rep.walk a) b,
    rep.score.trans run.exact_area,ea,eb⟩

theorem five_attained (T : Triangle) : ∃ P : Packing T 5, P.area = five T := by
  obtain ⟨s,A,B,len,run,_,e,_⟩ := greedy_run T
  cases run with
  | step prev _ =>
    obtain ⟨P,hP⟩ := prev.realised (show (A::s).length = 5 by simp [len])
    exact ⟨P,hP.trans e⟩

theorem six_attained (T : Triangle) : ∃ P : Packing T 6, P.area = six T := by
  obtain ⟨s,A,B,len,run,_,_,e⟩ := greedy_run T
  obtain ⟨P,hP⟩ := run.realised (show (B::A::s).length = 6 by simp [len])
  exact ⟨P,hP.trans e⟩

end
end MelissenBridge.Six
