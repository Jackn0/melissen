import T.Tab10.Book
import T.Early

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10.Fast
open Malfatti MelissenBridge.Polygon
def z0 : Front := ⟨0,[],8589934592⟩
private theorem v0 : MelissenBridge.Early.test 10 book 0x0 16 4 z0 = true := by decide +kernel
def f0_0 : Front := ⟨0,[],8589934592⟩
private def tab0_0 : Lookup := (.leaf z0)
private theorem ok0_0 : allBelow 10 (fun u => find u tab0_0) 0 f0_0 = true := by decide +kernel
theorem joint0_0 {T : Triangle} {B : ℝ} (sol : book.done (Solved 10 T B)) : Safe 10 (Exclude.Reduced 10 T B) f0_0 := by
  have h : invariant (Safe 10 (Exclude.Reduced 10 T B)) tab0_0 := (MelissenBridge.Early.safe (by decide) sol v0)
  exact outer h ok0_0
end MelissenBridge.Graphs.C10.Fast
