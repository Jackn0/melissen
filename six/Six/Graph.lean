import Six.Frontier
import Six.Greedy

/-! A graph is specified by its wall--disc and disc--disc edges.
The permutation file names the image of each graph disc in a terminal mask.
All constraints can be checked on the graph without reasoning about a sweep. -/
namespace MelissenBridge.Graphs
open Malfatti Sweep Coding Reverse
abbrev Graph := List (ℕ × ℕ)
abbrev Perm := List ℕ
variable {n m : ℕ} {p : Perm} {G : Graph} {T : Triangle} {P : Packing T n}
    {D : List Disc} {B : ℝ}

def ball (D : List Disc) (a : ℕ) := D[a-3]?.getD ⟨0,0,0⟩

def contact (T : Triangle) (D : List Disc) (a b : ℕ) : Prop :=
  if a < 3 then Reach T (ball D b) (Fin.ofNat 3 a)
  else Cross (ball D a) (ball D b)

def fits (T : Triangle) (D : List Disc) (G : Graph) :=
  ∀ a b, (a,b) ∈ G → contact T D a b

def Solved (n : ℕ) (T : Triangle) (B : ℝ) (G : Graph) :=
  ∃ D : List Disc, D.length = n ∧ Six.area D ≤ B ∧ fits T D G

def image (p : Perm) (i : ℕ) :=
  if i < 3 then i else p[i-3]?.getD 0 + 3

def renamed (p : Perm) : Graph → ℕ
  | [] => 2 ^ ix 2 1
  | (a,b)::r => 2 ^ ix (image p a) (image p b) ||| renamed p r

def matchGraph (n m : ℕ) (p : Perm) (G : Graph) : Bool :=
  p.isPerm (List.range n) &&
  G.all (fun e => decide (e.1 < e.2 ∧ 3 ≤ e.2 ∧ e.2 < n+3)) &&
  (renamed p G == m)

def Target (n : ℕ) (T : Triangle) (B : ℝ) (m : ℕ) :=
  ∀ P : Packing T n, P.RigidOptimal → ∀ f : Naming n, records P f m → P.area ≤ B

lemma in_renamed (e : ℕ) (h : (renamed p G).testBit e = true) :
    ix 2 1 = e ∨ ∃ a b, (a,b) ∈ G ∧ ix (image p a) (image p b) = e := by
  induction G with
  | nil => exact .inl (by simpa [renamed,Nat.testBit_two_pow] using h)
  | cons ab r ih =>
    rcases ab with ⟨a,b⟩
    simp only [renamed,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq] at h
    rcases h with h|h
    · exact .inr ⟨a,b,.head _,h⟩
    rcases ih h with h|⟨i,j,mem,e⟩
    · exact .inl h
    · exact .inr ⟨i,j,.tail _ mem,e⟩

lemma naming (perm : p.Perm (List.range n)) :
    ∃ u : Naming n, ∀ a, 3 ≤ a → a < n+3 →
      ∃ i : Fin n, a = i.val+3 ∧ image p a = num u i := by
  have len : p.length = n := by simpa using perm.length_eq
  have nd : p.Nodup := perm.nodup_iff.mpr List.nodup_range
  let g : Fin n → Fin n := fun i =>
    ⟨p[i.val]'(by omega),List.mem_range.mp (perm.mem_iff.mp (List.getElem_mem _))⟩
  have inj : Function.Injective g := by
    intro i j eq
    exact Fin.ext (nd.getElem_inj_iff.mp (congrArg Fin.val eq))
  let u := Equiv.ofBijective g ((Fintype.bijective_iff_injective_and_card g).mpr ⟨inj,rfl⟩)
  refine ⟨u,fun a ha h => ⟨⟨a-3,by omega⟩,by simp; omega,?_⟩⟩
  simp only [image,ha.not_gt,↓reduceIte,List.getElem?_eq_getElem (show a-3 < p.length by omega)]
  rfl

lemma image_bounds (hn : n ≤ 13) (perm : p.Perm (List.range n)) {a : ℕ} (ha : a < n+3) :
    image p a < 16 := by
  by_cases sm : a < 3
  · simp [image,sm]; omega
  obtain ⟨u,h⟩ := naming perm
  obtain ⟨i,_,e⟩ := h a (by omega) ha
  exact e.le.trans_lt (bounded u hn _)

lemma image_side {a k : ℕ} (ak : image p a = k) (hk : k < 3) : a = k := by
  unfold image at ak
  split at ak <;> omega

lemma postcompose (perm : p.Perm (List.range n)) (len : D.length = n) (f : Naming n) :
    ∃ Q : Fin n → Disc, cost Q = Six.area D ∧
      ∀ a, a < n+3 → ∀ i, image p a = num f i → ball D a = Q i := by
  obtain ⟨u,h⟩ := naming perm
  let g := f.trans u.symm
  let d : Fin n → Disc := fun i => D[i.val]'(by omega)
  refine ⟨d ∘ g,?_,?_⟩
  · have l : List.ofFn d = D := by
      apply List.ext_getElem (by simp [len])
      intro i hi hj
      rw [List.getElem_ofFn]
    have a := List.map_ofFn (f := d) (g := fun x : Disc => x.r^2)
    rw [l] at a
    rw [Six.area,a,List.sum_ofFn]
    exact Equiv.sum_comp g (fun i => (d i).r^2)
  · intro a ha i eq
    have ge : 3 ≤ a := by
      by_contra! bad
      have e := num_ge f i
      simp only [image,bad,↓reduceIte] at eq
      omega
    obtain ⟨j,aj,ej⟩ := h a ge ha
    have ji : u j = f i := Fin.ext (Nat.add_right_cancel (ej.symm.trans eq))
    have gj : g i = j := by simp [g,← ji]
    rw [Function.comp_apply,gj,aj]
    simp only [ball,Nat.add_sub_cancel,List.getElem?_eq_getElem (show j.val < D.length by omega)]
    rfl

theorem match_upper (hn : n ≤ 13) (ok : matchGraph n m p G = true)
    (sol : Solved n T B G) : Target n T B m := by
  obtain ⟨D,len,size,valid⟩ := sol
  intro P O f bits
  simp only [matchGraph,Bool.and_eq_true,List.isPerm_iff,List.all_eq_true,decide_eq_true_eq,
    beq_iff_eq] at ok
  obtain ⟨⟨perm,edge⟩,rfl⟩ := ok
  obtain ⟨Q,cost,assign⟩ := postcompose perm len f
  refine (upper O (Q:=Q) ?_).trans (cost.le.trans size)
  intro e h
  rcases e with _|⟨⟨i,k⟩|⟨i,j⟩⟩
  · trivial
  · rcases in_renamed _ (bits _ h) with eq|⟨a,b,ab,eq⟩
    · exact (sep1 f i k eq).elim
    obtain ⟨lt,ge,bn⟩ := edge _ ab
    change ix (image p a) (image p b) = ix (num f i) k.val at eq
    have dup := ix_inj (image_bounds hn perm (lt.trans bn))
      (image_bounds hn perm bn) (bounded f hn i) (by omega) eq
    rcases dup with bad|good
    · have l := image_side bad.2 k.isLt
      change 3 ≤ b at ge
      omega
    have ak : a = k.val := image_side good.1 k.isLt
    have v := valid _ _ ab
    rw [contact,ak,assign b bn i good.2] at v
    simpa [k.isLt,Test] using v
  · rcases in_renamed _ (bits _ h) with eq|⟨a,b,ab,eq⟩
    · exact (sep2 f i j eq).elim
    obtain ⟨lt,_,bn⟩ := edge _ ab
    change ix (image p a) (image p b) = ix (num f i) (num f j) at eq
    have dup := ix_inj (image_bounds hn perm (lt.trans bn)) (image_bounds hn perm bn)
        (bounded f hn i) (bounded f hn j) eq
    have al : ¬a < 3 := by
      intro l
      simp only [image,l,↓reduceIte] at dup
      have := num_ge f i
      have := num_ge f j
      omega
    have v : Cross (ball D a) (ball D b) := by simpa [contact,al] using valid _ _ ab
    rcases dup with h'|h'
    · rw [assign a (lt.trans bn) i h'.1,assign b bn j h'.2] at v
      exact v
    · rw [assign a (lt.trans bn) j h'.1,assign b bn i h'.2] at v
      exact v.symm

end MelissenBridge.Graphs
