import T.Fast7.Check7_0

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7.Fast
open Malfatti MelissenBridge.Polygon
def tab7 : Lookup := b7_0
private theorem ok7 : allBelow 7 (fun x => find x tab7) 2 (Polygon.begin 7) = true := by decide +kernel
theorem enter7 {T : Triangle} {B : ℝ} (sol : book.done (Solved 7 T B)) : Safe 7 (Target 7 T B) (Polygon.begin 7) := by
  have h : invariant (Safe 7 (Target 7 T B)) tab7 := (pb7_0 sol)
  exact outer h ok7
end MelissenBridge.Graphs.C7.Fast
