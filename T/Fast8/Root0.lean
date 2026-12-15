import T.Fast8.Check0_0

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8.Fast
open Malfatti MelissenBridge.Polygon
def tab0 : Lookup := b0_0
private theorem ok0 : allBelow 8 (fun x => find x tab0) 0 (Polygon.begin 0) = true := by decide +kernel
theorem enter0 {T : Triangle} {B : ℝ} (sol : book.done (Solved 8 T B)) : Safe 8 (Target 8 T B) (Polygon.begin 0) := by
  have h : invariant (Safe 8 (Target 8 T B)) tab0 := (pb0_0 sol)
  exact outer h ok0
end MelissenBridge.Graphs.C8.Fast
