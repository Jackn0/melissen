import T.Fast7.Check0_0

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7.Fast
open Malfatti MelissenBridge.Polygon
def tab0 : Lookup := b0_0
private theorem ok0 : allBelow 7 (fun x => find x tab0) 0 (Polygon.begin 0) = true := by decide +kernel
theorem enter0 {T : Triangle} {B : ℝ} (sol : book.done (Solved 7 T B)) : Safe 7 (Target 7 T B) (Polygon.begin 0) := by
  have h : invariant (Safe 7 (Target 7 T B)) tab0 := (pb0_0 sol)
  exact outer h ok0
end MelissenBridge.Graphs.C7.Fast
