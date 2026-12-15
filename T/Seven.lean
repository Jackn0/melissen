import T.Endpoint
import T.Tab7.Sorted

namespace MelissenBridge.Further
open Graphs

theorem bound_seven : Bound 7 := by
  intro U B sorted pay P opt
  exact C7.sorted_upper sorted pay P opt

theorem seventh : Stage 7 := by
  intro T s w e n len
  exact seven_if bound_seven w e len

end MelissenBridge.Further

namespace IndexedPacking

theorem through_seven : Through 7 :=
  MelissenBridge.Further.harness MelissenBridge.Further.bound_seven

theorem certified_seven : AlwaysReachable ∧ AlwaysContinue ∧ Through 7 :=
  ⟨all_reachable,all_continue,through_seven⟩

end IndexedPacking
