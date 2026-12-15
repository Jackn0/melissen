import T.Descartes
import T.Threshold10

namespace MelissenBridge.FourContact
open Malfatti Triangle Six Cells Model Series Further Variational

variable {T : Triangle} {n : ℕ} {P : Packing T n} {B : ℝ}

def Large (P : Packing T n) : Prop :=
  ∀ i, greedyArea T 3 < 125 * (P.disc i).r^2

/-- Any improvement on a paid ten-disc budget would have to beat this
strict threshold at every single disc. -/
theorem threshold (nine : Stage 9) (o : Sorted T) (h : Pays T 10 B) (Q : Packing T 10)
    (better : B < Q.area) : Large Q := by
  obtain ⟨s,len,w⟩ := Continuation.exists_length T 9
  have win : Wins T s := nine w len
  obtain ⟨a,nd,_,rfl⟩ := Series.listed w (by omega)
  obtain ⟨l,size,unique,good⟩ := ten_available o
  have fresh : ∃ x ∈ l, x ∉ a := by
    by_contra! e
    have p := unique.length_le_of_subset (show l ⊆ a from fun {x} => e x)
    rw [List.length_map] at len
    omega
  obtain ⟨x,hx,no⟩ := fresh
  have paid := h (x::a) (by rw [List.length_cons,← List.length_map (f:=disk T),len])
    (List.nodup_cons.mpr ⟨no,nd⟩)
  rw [Series.value,List.map_cons,area_cons] at paid
  intro i
  rw [Q.area_erase i] at better
  have e := win len (Q.erase i)
  linarith only [e,good x hx,paid,better]

theorem no_four_min (opt : P.RigidOptimal) (big : Large P) {i j k t : Fin n}
    (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k)
    (a : (P.disc t).r ≤ (P.disc i).r) (b : (P.disc t).r ≤ (P.disc j).r)
    (c : (P.disc t).r ≤ (P.disc k).r)
    (ab : Touches (P.disc i) (P.disc j)) (ac : Touches (P.disc i) (P.disc k))
    (ad : Touches (P.disc i) (P.disc t)) (bc : Touches (P.disc j) (P.disc k))
    (bd : Touches (P.disc j) (P.disc t)) (cd : Touches (P.disc k) (P.disc t)) :
    False :=
  (big t).not_ge ((four_small (opt.r_pos _) (opt.r_pos _) (opt.r_pos _) (opt.r_pos _)
    a b c ab ac ad bc bd cd).trans (three P ij ik jk))

theorem no_four (opt : P.RigidOptimal) (big : Large P) {i j k t : Fin n}
    (ij : i ≠ j) (ik : i ≠ k) (it : i ≠ t) (jk : j ≠ k) (jt : j ≠ t) (kt : k ≠ t)
    (ab : Touches (P.disc i) (P.disc j)) (ac : Touches (P.disc i) (P.disc k))
    (ad : Touches (P.disc i) (P.disc t)) (bc : Touches (P.disc j) (P.disc k))
    (bd : Touches (P.disc j) (P.disc t)) (cd : Touches (P.disc k) (P.disc t)) :
    False := by
  have minimal (a b c d : ℝ) :
      (d ≤ a ∧ d ≤ b ∧ d ≤ c) ∨ (c ≤ a ∧ c ≤ b ∧ c ≤ d) ∨
      (b ≤ a ∧ b ≤ c ∧ b ≤ d) ∨ (a ≤ b ∧ a ≤ c ∧ a ≤ d) := by
    rcases le_total a b with h|h <;> rcases le_total c d with g|g <;> grind
  rcases minimal (P.disc i).r (P.disc j).r (P.disc k).r (P.disc t).r with
    ⟨a,b,c⟩|⟨a,b,c⟩|⟨a,b,c⟩|⟨a,b,c⟩
  · exact no_four_min opt big ij ik jk a b c ab ac ad bc bd cd
  · exact no_four_min opt big ij it jt a b c ab ad ac bd bc (Rigid.touches_symm cd)
  · exact no_four_min opt big ik it kt a b c ac ad ab cd (Rigid.touches_symm bc) (Rigid.touches_symm bd)
  · exact no_four_min opt big jk jt kt a b c bc bd (Rigid.touches_symm ab) cd
      (Rigid.touches_symm ac) (Rigid.touches_symm ad)

end MelissenBridge.FourContact
