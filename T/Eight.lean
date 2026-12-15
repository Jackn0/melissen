import T.Seven
import T.Choice
import T.Tab8.Sorted

namespace MelissenBridge.Further
open Graphs

theorem bound_eight : Bound 8 := by
  intro U B sorted pay P opt
  exact C8.sorted_upper sorted pay P opt

theorem eighth : Stage 8 :=
  progress (n:=7) (by decide) (by decide) seventh bound_eight

end MelissenBridge.Further

namespace IndexedPacking

theorem through_eight : Through 8 :=
  MelissenBridge.Further.through_succ (n:=7) through_seven MelissenBridge.Further.eighth

theorem certified_eight : AlwaysReachable ∧ AlwaysContinue ∧ Through 8 :=
  ⟨all_reachable,all_continue,through_eight⟩

end IndexedPacking
