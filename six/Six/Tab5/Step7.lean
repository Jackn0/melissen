import Six.Tab5.Data6
import Six.Tab5.Data7

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab5
variable {p : ℕ → Prop}
private theorem vb7_0 : Tree.all (Tree.check 5 tab6) b7_0 = true := by decide +kernel
theorem step7 (h : Tree.every (Safe 5 p) tab6) : Tree.every (Safe 5 p) tab7 :=
  (Tree.layer h vb7_0)
theorem root7 (h : Tree.every (Safe 5 p) tab7) : Safe 5 p (start 3) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab5
