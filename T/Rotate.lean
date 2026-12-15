import T.Polygon

namespace MelissenBridge.Polygon
variable {V E : Type} {f : V → V → E} {m : ℕ}

def RotateAt (f : V → V → E) (m : ℕ) := ∀ {a b i p u s},
  Region f a b (i::p) u s → s.card < m → ({f a i}+s).Nodup →
    ∃ t, Region f i a (p++[b]) u t ∧ {f a b} + t = {f a i} + s

def CloseAt (f : V → V → E) (m : ℕ) := ∀ {a b i p q u s},
  Region f a b (p++i::q) u s → s.card < m →
  ({f (tailAt a p) i}+({f i (headAt b q)}+s)).Nodup →
  f (tailAt a p) (headAt b q) ∉ s →
    Region f a b (p++q) ({i}+u) ({f (tailAt a p) i}+({f i (headAt b q)}+s))

lemma finishAt {a b c : V} {p : List V} {u : Multiset V} {s : Multiset E}
    (h : Region f a b p u s) : Region f a c (p++[b]) u ({f a c}+s) := by
  simpa using (Region.split (b:=c) h Region.empty)

lemma appendAt {a b c : V} {p q : List V} {u v : Multiset V} {s t : Multiset E}
    (h : Region f a b (p++[c]) u s) (k : Region f c b q v t) :
    Region f a b (p++c::q) (u+v) (s+t) := by
  have x : Region f (tailAt a (p++[c])) (headAt b []) q v t := by
    rw [tailCat]
    exact k
  have w := splice_aux h (p:=p++[c]) (q:=[]) (by simp) x
  simpa using w

lemma ndDrop {x y : Multiset E} (d : (x+y).Nodup) : x.Nodup := (Multiset.nodup_add.mp d).1

lemma rotate_more (sym : ∀ x y, f x y = f y x) (R : RotateAt f m) (C : CloseAt f m) :
    RotateAt f (m+1) := by
  intro a b i p u s reg lt nd
  generalize eq : i::p = path at reg
  cases reg with
  | empty => contradiction
  | @split a j b x y k n g w L H =>
    simp only [Multiset.card_add,Multiset.card_singleton] at lt
    cases x with
    | nil =>
      obtain ⟨rfl,rfl⟩ := List.cons.inj eq
      obtain ⟨rfl,rfl⟩ := no_inside L
      refine ⟨_,by simpa only [zero_add] using finishAt (c:=a) H,?_⟩
      rw [zero_add,sym i a]; ac_rfl
    | cons h x =>
      obtain ⟨rfl,rfl⟩ := List.cons.inj eq
      have d : ({f a i}+g).Nodup := by
        rw [show {f a i}+({f a b}+(g+w)) = ({f a i}+g)+({f a b}+w) by ac_rfl] at nd
        exact ndDrop nd
      obtain ⟨t,l,z⟩ := R L (by omega) d
      have v := appendAt l (finishAt (c:=a) H)
      refine ⟨t+({f j a}+w),by simpa using v,?_⟩
      rw [sym j a]
      rw [show {f a b}+(t+({f a j}+w)) = ({f a j}+t)+({f a b}+w) by ac_rfl,z]
      ac_rfl
  | @unveil a b j x k g ne h =>
    subst path
    simp only [Multiset.card_add,Multiset.card_singleton] at lt
    have d : ({f a i}+g).Nodup := by
      rw [show {f a i}+({f a b}+({f j b}+g)) = ({f a i}+g)+({f a b}+{f j b}) by ac_rfl] at nd
      exact ndDrop nd
    obtain ⟨t,l,z⟩ := R h (by omega) d
    have c := congrArg Multiset.card z
    simp only [Multiset.card_add,Multiset.card_singleton] at c
    rw [show {f a i}+({f a b}+({f j b}+g)) = {f a b}+({f j b}+({f a i}+g)) by ac_rfl,← z,
      Multiset.singleton_add,Multiset.nodup_cons] at nd
    have dd : ({f (tailAt i (p++[b])) j} + ({f j (headAt a [])}+t)).Nodup := by
      rw [tailCat]
      change ({f b j}+({f j a}+t)).Nodup
      rw [sym b j,sym j a]
      exact nd.2
    have fresh : f (tailAt i (p++[b])) (headAt a []) ∉ t := by
      rw [tailCat]
      change f b a ∉ t
      rw [sym b a]
      exact fun he => nd.1 (Multiset.mem_add.mpr (.inr (Multiset.mem_add.mpr (.inr he))))
    have out := C (p:=p++[b]) (q:=[]) l (by omega) dd fresh
    rw [tailCat,List.append_nil] at out
    change Region f i a (p++[b]) ({j}+k) ({f b j}+({f j a}+t)) at out
    rw [sym b j,sym j a,z] at out
    exact ⟨_,out,by ac_rfl⟩

end MelissenBridge.Polygon
