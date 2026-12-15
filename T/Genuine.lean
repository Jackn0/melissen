import T.Front

namespace MelissenBridge.Polygon
open Malfatti Sweep Coding Site Variational
variable {n : ℕ} {f : Naming n}

def Genuine {T : Triangle} (P : Packing T n) (f : Naming n) (m : ℕ) :=
  ∀ z, m.testBit z = true → ∃ e ∈ edges P, tag f e = z

theorem certified_trace {T : Triangle} {P : Packing T n} (hn : n ≤ 13) (opt : P.RigidOptimal) :
    ∃ (k : ℕ) (f : Naming n) (w : List ℕ), k ≤ n ∧
      Read (row k) (List.range' (3+k) (n-k)) w ∧ w.Nodup ∧
      (∀ z ∈ w, (startMask k).testBit z = false) ∧
      records P f (startMask k ||| letters w) ∧ Genuine P f (startMask k ||| letters w) := by
  obtain ⟨s,l,w,nd,all,ndw,eq,h⟩ := rooted_order opt
  obtain ⟨f,hf⟩ := number_all nd all
  have len := congrArg List.length hf
  simp only [List.length_map,List.length_append,List.length_range'] at len
  rw [List.map_append] at hf
  conv_rhs at hf => rw [← len,← List.range'_append_1]
  have init := List.append_inj_left hf (by simp)
  have rem := List.append_inj_right hf (by simp)
  have dis : ((initial s ++ w).map (tag f)).Nodup :=
    ndw.map_on (fun _ hx _ hy e => unique f hn (P:=P) (by simpa [eq] using hx) (by simpa [eq] using hy) e)
  rw [List.map_append] at dis
  have a := List.nodup_append.mp dis
  have tape := read f h .done
  rw [List.append_nil,List.append_nil,List.append_nil,rem,List.map_map] at tape
  change Read (queue 2 (s.map (num f)) 1) _ _ at tape
  rw [init] at tape
  refine ⟨s.length,f,w.map (tag f),by omega,by rwa [show n-s.length = l.length by omega],
    a.2.1,?_,?_,?_⟩
  · intro z hz
    rw [startMask,start_eq f s init]
    change (mask f (initial s)).testBit z = false
    exact Bool.eq_false_iff.mpr fun ok => a.2.2 _ ((in_mask _ _ _).mp ok) _ hz rfl
  · rw [startMask,start_eq f s init,letters_map]
    change records P f (mask f (initial s) ||| mask f w)
    rw [← mask_append]
    intro x hx
    exact (in_mask _ _ _).mpr (List.mem_map_of_mem (by simpa [eq] using hx))

  · rw [startMask,start_eq f s init,letters_map]
    change Genuine P f (mask f (initial s) ||| mask f w)
    rw [← mask_append]
    intro z e
    obtain ⟨v,m,r⟩ := List.mem_map.mp ((in_mask _ _ _).mp e)
    exact ⟨v,by simpa [eq] using m,r⟩

lemma unitName (f : Naming n) (k : ℕ) (lo : 3 ≤ k) (hi : k < n+3) :
    ∃ i, num f i = k := by
  refine ⟨f.symm ⟨k-3,by omega⟩,?_⟩
  rw [num,Equiv.apply_symm_apply]
  exact Nat.sub_add_cancel lo

variable {T : Triangle} {P : Packing T n} {m : ℕ}

lemma Genuine.side (a : Genuine P f m) (hn : n ≤ 13) {i : Fin n} {w : Fin 3}
    (b : m.testBit (ix (num f i) w.val) = true) :
    TouchesSide T (P.disc i) w := by
  obtain ⟨e,h,eq⟩ := a _ b
  rcases e with _|⟨⟨j,k⟩|⟨j,l⟩⟩
  · exact (sep1 f _ _ eq).elim
  · change ix (num f j) k.val = ix (num f i) w.val at eq
    rcases ix_inj (bounded f hn j) (by omega) (bounded f hn i) (by omega) eq with u|u
    · rw [← num_inj f u.1,← Fin.ext u.2]
      exact mem_wall.mp h
    · have := num_ge f j;omega
  · exact (sep3 f hn _ _ _ _ eq.symm).elim

lemma Genuine.tangent (a : Genuine P f m) (hn : n ≤ 13) {i j : Fin n}
    (b : m.testBit (ix (num f i) (num f j)) = true) :
    Touches (P.disc i) (P.disc j) := by
  obtain ⟨e,h,eq⟩ := a _ b
  rcases e with _|⟨⟨j,k⟩|⟨x,y⟩⟩
  · exact (sep2 f _ _ eq).elim
  · exact (sep3 f hn _ _ _ _ eq).elim
  · change ix (num f x) (num f y) = ix (num f i) (num f j) at eq
    rcases ix_inj (bounded f hn x) (bounded f hn y) (bounded f hn i) (bounded f hn j) eq with u|u
    · rw [← num_inj f u.1,← num_inj f u.2]
      exact (mem_disc.mp h).2
    · rw [← num_inj f u.1,← num_inj f u.2]
      exact Rigid.touches_symm (mem_disc.mp h).2
end MelissenBridge.Polygon
