import T.Eight
import T.Choice
import T.Tab9.Sorted

namespace MelissenBridge.Further
open Graphs

theorem bound_nine : Bound 9 := by
  intro U B sorted pay P opt
  exact C9.sorted_upper sorted pay P opt

theorem ninth : Stage 9 :=
  progress (n:=8) (by decide) (by decide) eighth bound_nine

end MelissenBridge.Further

namespace IndexedPacking

theorem through_nine : Through 9 :=
  MelissenBridge.Further.through_succ (n:=8) through_eight MelissenBridge.Further.ninth

theorem certified_nine : AlwaysReachable ∧ AlwaysContinue ∧ Through 9 :=
  ⟨all_reachable,all_continue,through_nine⟩

end IndexedPacking
