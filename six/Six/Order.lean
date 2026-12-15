import Six.Coding

namespace MelissenBridge.Coding
open Sweep Malfatti
variable {n : ℕ} {T : Triangle} {P : Packing T n}

/-- Recording the list of future births in their order of occurrence. -/
inductive Script : Row n → List (Slot n) → Row n → Prop
  | finish : Script [] [] []
  | add {p q l : Row n} {i : Fin n} {w : List (Slot n)}
      (next : Script (p ++ i::q) w l) :
      Script (p ++ q) (enter p q i ++ w) (i::l)
  | drop {p q l : Row n} {i : Fin n} {w : List (Slot n)}
      (next : Script (p ++ q) w l) :
      Script (p ++ i::q) (leave p q ++ w) l

theorem script {s : Row n} {u : Finset (Fin n)} {w : List (Slot n)} (h : Trace u s w) :
    ∃ l : Row n, Script s w l ∧ l.Nodup ∧ u = l.toFinset := by
  induction h with
  | finish => exact ⟨[],.finish,by simp⟩
  | add fresh _ ih =>
    obtain ⟨l,r,nd,rfl⟩ := ih
    exact ⟨_,.add r,by simpa using And.intro fresh nd,by simp⟩
  | drop _ ih =>
    obtain ⟨l,r,nd,eq⟩ := ih
    exact ⟨_,.drop r,nd,eq⟩

lemma number_all {l : Row n} (h : l.Nodup) (mem : ∀ i, i ∈ l) :
    ∃ f : Naming n, l.map (num f) = List.range' 3 n := by
  have len : l.length = n := by
    have e : l.toFinset = Finset.univ := by ext i; simp [mem]
    rw [← List.toFinset_card_of_nodup h, e, Finset.card_univ, Fintype.card_fin]
  let g : Fin n → Fin n := fun i => ⟨l.idxOf i, (List.idxOf_lt_length_iff.mpr (mem i)).trans_eq len⟩
  have inj : Function.Injective g := fun i _ e => (List.idxOf_inj (mem i)).mp (congrArg Fin.val e)
  let f := Equiv.ofBijective g ((Fintype.bijective_iff_injective_and_card g).mpr ⟨inj,rfl⟩)
  refine ⟨f, List.ext_getElem (by simp [len]) ?_⟩
  intro i hi h'
  rw [List.getElem_range',List.getElem_map]
  have bounds : i < l.length := by simpa using hi
  change l.idxOf l[i] + 3 = 3 + 1*i
  rw [h.idxOf_getElem]; omega

theorem recorded (O : P.RigidOptimal) :
    ∃ (s l : Row n) (w : List (Slot n)) (f : Naming n),
      Script s w l ∧ (initial s ++ w).Nodup ∧ edges P = (initial s ++ w).toFinset ∧
      s.map (num f) = List.range' 3 s.length ∧
      l.map (num f) = List.range' (3+s.length) l.length ∧ s.length + l.length = n := by
  obtain ⟨s,w,nds,t,ndw,eq⟩ := exact_trace O
  obtain ⟨l,sc,ndl,mem⟩ := script t
  have e : ∀ i, i ∈ l ↔ i ∉ s := by
    intro i
    rw [← List.mem_toFinset,← mem]
    simp
  have nd : (s++l).Nodup := by
    exact nds.append ndl (List.disjoint_left.mpr fun {i} hi hl => (e i).mp hl hi)
  obtain ⟨f,h⟩ := number_all nd fun i => by simp only [List.mem_append,e]; tauto
  have len := congrArg List.length h
  simp only [List.length_map,List.length_append,List.length_range'] at len
  rw [List.map_append] at h
  conv_rhs at h => rw [← len,← List.range'_append_1]
  have a := List.append_inj_left h (by simp)
  exact ⟨s,l,w,f,sc,ndw,eq,a,List.append_inj_right h (by simp),len⟩

end MelissenBridge.Coding
