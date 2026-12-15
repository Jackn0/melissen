import T.Tab9.Book
import T.Tour

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
def z0 : Front := ⟨0,[],8589934592⟩
private theorem v0 : MelissenBridge.Tour.run 9 book 0x0 18 z0 = true := by decide +kernel
def f0_0 : Front := ⟨0,[],8589934592⟩
private def tab0_0 : Lookup := (.leaf z0)
private theorem ok0_0 : allBelow 9 (fun u => find u tab0_0) 0 f0_0 = true := by decide +kernel
theorem joint0_0 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) f0_0 := by
  have h : invariant (Safe 9 (Target 9 T B)) tab0_0 := (MelissenBridge.Tour.done (by decide) sol v0)
  exact outer h ok0_0
end MelissenBridge.Graphs.C9.Fast
