import Six.Tab5.Data7
import Six.Tab5.Data8

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab5
variable {p : ℕ → Prop}
private theorem vb8_0 : Tree.all (Tree.check 5 tab7) b8_0 = true := by decide +kernel
theorem step8 (h : Tree.every (Safe 5 p) tab7) : Tree.every (Safe 5 p) tab8 :=
  (Tree.layer h vb8_0)
theorem root8 (h : Tree.every (Safe 5 p) tab8) : Safe 5 p (start 2) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab5
