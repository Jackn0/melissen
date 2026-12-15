import T.NineGlobal
import T.Universal
import T.Tab10.Sorted

namespace MelissenBridge.Further
open Graphs

theorem bound_ten : Series.Universal 10 := by
  intro U B sorted pay P opt
  exact C10.sorted_upper ninth sorted pay P opt

theorem tenth : Stage 10 :=
  Series.progress (n:=9) (by decide) ninth bound_ten

end MelissenBridge.Further

namespace IndexedPacking

theorem through_ten : Through 10 :=
  MelissenBridge.Further.through_succ (n:=9) through_nine MelissenBridge.Further.tenth

theorem certified_ten : AlwaysReachable ∧ AlwaysContinue ∧ Through 10 :=
  ⟨all_reachable,all_continue,through_ten⟩

end IndexedPacking
