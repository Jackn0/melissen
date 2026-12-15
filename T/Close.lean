import T.Rotate

namespace MelissenBridge.Polygon
variable {V E : Type} {f : V → V → E} {m : ℕ}
variable {a b i : V} {p q : List V} {u v : Multiset V} {s t : Multiset E}

lemma bend (R : RotateAt f m)
    (reg : Region f i b q v t) (lt : t.card < m)
    (nd : ({f i (headAt b q)}+t).Nodup) (a : V) :
    ∃ w, Region f a i (q++[b]) v w ∧
      {f i b}+w = {f a i}+({f i (headAt b q)}+t) := by
  cases q with
  | nil =>
    obtain ⟨rfl,rfl⟩ := no_inside reg
    exact ⟨_,ear f a b i,by change {f i b}+{f a i} = {f a i}+({f i b}+0);rw [add_zero,add_comm]⟩
  | cons j q =>
    obtain ⟨w,h,k⟩ := R reg lt nd
    have u := Region.split (a:=a) Region.empty h
    simp only [List.nil_append,zero_add] at u
    refine ⟨_,u,?_⟩
    rw [add_left_comm,k]
    rfl

lemma coverPivot (R : RotateAt f m) (L : Region f a i p u s) (H : Region f i b q v t)
    (pos : p++q ≠ []) (lt : t.card < m)
    (nd : ({f i (headAt b q)}+t).Nodup) :
    Region f a b (p++q) ({i}+(u+v))
      ({f (tailAt a p) i}+({f i (headAt b q)}+({f a b}+(s+t)))) := by
  obtain ⟨w,h,e⟩ := bend R H lt nd (tailAt a p)
  have j := splice_aux L (p:=p) (q:=[]) (by simp) (show Region _ _ (headAt i []) _ _ _ from h)
  rw [List.append_nil,← List.append_assoc] at j
  have d := Region.unveil pos j
  rw [show {f a b}+({f i b}+(s+w)) = {f a b}+(s+({f i b}+w)) by ac_rfl, e] at d
  convert d using 1;ac_rfl

lemma divide {x y : List V} {j : V} (eq : p++i::q = x++j::y) :
    (∃ z, x = p++i::z ∧ q = z++j::y) ∨ (x=p ∧ i=j ∧ y=q) ∨
    (∃ z, p = x++j::z ∧ y = z++i::q) := by
  rcases List.append_eq_append_iff.mp eq with ⟨z,h,k⟩|⟨z,h,k⟩
  · cases z with
    | nil =>
      simp only [List.nil_append,List.append_nil,List.cons.injEq] at h k
      exact .inr (.inl ⟨h,k.1,k.2.symm⟩)
    | cons l z =>
      obtain ⟨rfl,rfl⟩ := List.cons.inj k
      exact .inl ⟨z,h,rfl⟩
  · cases z with
    | nil =>
      simp only [List.nil_append,List.append_nil,List.cons.injEq] at h k
      exact .inr (.inl ⟨h.symm,k.1.symm,k.2⟩)
    | cons l z =>
      obtain ⟨rfl,rfl⟩ := List.cons.inj k
      exact .inr (.inr ⟨z,h,rfl⟩)

theorem close_more (R : RotateAt f m) (C : CloseAt f m) : CloseAt f (m+1) := by
  intro a b i p q u s reg lt nd fresh
  have pos : p++q ≠ [] := by
    intro e
    obtain ⟨rfl,rfl⟩ := List.append_eq_nil_iff.mp e
    exact fresh (rooted reg (by simp))
  generalize eq : p++i::q = path at reg
  cases reg with
  | empty => simp at eq
  | @split a j b x y k n g w L H =>
    simp only [Multiset.card_add,Multiset.card_singleton] at lt
    rcases divide eq with ⟨z,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨z,rfl,rfl⟩
    · rw [headCat] at nd fresh ⊢
      let e := f (tailAt a p) i
      let d := f i (headAt j z)
      have sub : ({e}+({d}+g)).Nodup := by
        change ({e}+({d}+({f a b}+(g+w)))).Nodup at nd
        rw [show {e}+({d}+({f a b}+(g+w))) = ({e}+({d}+g))+({f a b}+w) by ac_rfl] at nd
        exact ndDrop nd
      have r := C (p:=p) (q:=z) L (by omega) sub
        (fun h => fresh (Multiset.mem_add.mpr (.inr (Multiset.mem_add.mpr (.inl h)))))
      convert Region.split r H using 1
      · simp
      · ac_rfl
      · ac_rfl
    · have sub : ({f i (headAt b y)}+w).Nodup := by
        have h := (Multiset.nodup_add.mp nd).2.1
        rw [show {f i (headAt b y)}+({f a b}+(g+w)) =
              ({f i (headAt b y)}+w)+({f a b}+g) by ac_rfl] at h
        exact ndDrop h
      exact coverPivot R L H pos (by omega) sub
    · rw [tailCat] at nd fresh ⊢
      let e := f (tailAt j z) i
      let d := f i (headAt b q)
      have sub : ({e}+({d}+w)).Nodup := by
        change ({e}+({d}+({f a b}+(g+w)))).Nodup at nd
        rw [show {e}+({d}+({f a b}+(g+w))) = ({e}+({d}+w))+({f a b}+g) by ac_rfl] at nd
        exact ndDrop nd
      have r := C (p:=z) (q:=q) H (by omega) sub
        (fun h => fresh (Multiset.mem_add.mpr (.inr (Multiset.mem_add.mpr (.inr h)))))
      convert Region.split L r using 1
      · simp
      · ac_rfl
      · ac_rfl
  | @unveil a b j x k g ne h =>
    subst path
    simp only [Multiset.card_add,Multiset.card_singleton] at lt
    let e := f (tailAt a p) i
    let d := f i (headAt b q)
    have sub : ({e}+({d}+g)).Nodup := by
      change ({e}+({d}+({f a b}+({f j b}+g)))).Nodup at nd
      rw [show {e}+({d}+({f a b}+({f j b}+g))) = ({e}+({d}+g))+({f a b}+{f j b}) by ac_rfl] at nd
      exact ndDrop nd
    rw [List.append_assoc,List.cons_append] at h
    have r := C (p:=p) (q:=q++[b]) h (by omega) (by rw [headCat];exact sub)
      (by rw [headCat];exact fun he => fresh (Multiset.mem_add.mpr (.inr (Multiset.mem_add.mpr (.inr he)))))
    rw [headCat,← List.append_assoc] at r
    convert Region.unveil pos r using 1 <;> ac_rfl

theorem rules (sym : ∀ x y, f x y = f y x) (m : ℕ) : RotateAt f m ∧ CloseAt f m := by
  induction m with
  | zero => constructor <;> intro a b i p <;> intros <;> omega
  | succ m ih => exact ⟨rotate_more sym ih.1 ih.2,close_more ih.1 ih.2⟩

end MelissenBridge.Polygon
