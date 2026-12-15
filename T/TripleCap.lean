import T.Ledger
namespace MelissenBridge.FourContact
open Malfatti Triangle Six Cells Model Series

variable {T : Triangle} {n : ℕ}

noncomputable def cap (x y : ℝ) := 1+x^4+max (x^8) (y^4)

lemma cap_mono {x y u v : ℝ} (px : 0 ≤ x) (py : 0 ≤ y) (a : x ≤ u) (b : y ≤ v) :
    cap x y ≤ cap u v :=
  add_le_add (add_le_add le_rfl (pow_le_pow_left₀ px a _))
    (max_le_max (pow_le_pow_left₀ px a _) (pow_le_pow_left₀ py b _))

lemma cap_three (o : Sorted T) : greedyArea T 3 ≤ cap (T.t 2) (T.t 1) := by
  rw [greedyArea]
  apply Finset.sup'_le
  intro m _
  have h := m.2
  rw [Fin.sum_univ_three] at h
  change m.count 0 + m.count 1 + m.count 2 = 2 at h
  have cases : (m.count 0 = 2 ∧ m.count 1 = 0 ∧ m.count 2 = 0) ∨
      (m.count 0 = 0 ∧ m.count 1 = 2 ∧ m.count 2 = 0) ∨
      (m.count 0 = 0 ∧ m.count 1 = 0 ∧ m.count 2 = 2) ∨
      (m.count 0 = 1 ∧ m.count 1 = 1 ∧ m.count 2 = 0) ∨
      (m.count 0 = 1 ∧ m.count 1 = 0 ∧ m.count 2 = 1) ∨
      (m.count 0 = 0 ∧ m.count 1 = 1 ∧ m.count 2 = 1) := by omega
  have a := pow_le_pow_left₀ (T.pos 0).le o.1 4
  have b := pow_le_pow_left₀ (T.pos 1).le o.2 4
  have c := pow_le_pow_left₀ (T.pos 0).le (o.1.trans o.2) 8
  have d := pow_le_pow_left₀ (T.pos 1).le o.2 8
  have j := le_max_left ((T.t 2)^8) ((T.t 1)^4)
  have k := le_max_right ((T.t 2)^8) ((T.t 1)^4)
  change 1 + ∑ i, score T i (m.count i) ≤ _
  unfold cap
  rw [Fin.sum_univ_three]
  rcases cases with ⟨e,f,g⟩|⟨e,f,g⟩|⟨e,f,g⟩|⟨e,f,g⟩|⟨e,f,g⟩|⟨e,f,g⟩ <;>
    simp [e,f,g,show (2:ℕ) = 1+1 from rfl,stepScore,value,show ∀ i, score T i 0 = 0 from by simp [score]] <;> linarith only [a,b,c,d,j,k]

lemma three (P : Packing T n) {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    (P.disc i).r^2 + (P.disc j).r^2 + (P.disc k).r^2 ≤ greedyArea T 3 := by
  let f : Fin 3 → Fin n := ![i,j,k]
  have hf : Function.Injective f := by
    intro a b;fin_cases a <;> fin_cases b <;> simp [f,ij,ik,jk,Ne.symm ij,Ne.symm ik,Ne.symm jk]
  let Q : Packing T 3 := ⟨fun a => P.disc (f a),fun _ => P.radius_nonneg _,fun _ => P.inside _,
    fun _ _ h => P.noOverlap (hf.ne h)⟩
  have a := melissen_three T Q
  simpa [Packing.area,Fin.sum_univ_three,Q,f,add_assoc] using a

end MelissenBridge.FourContact
