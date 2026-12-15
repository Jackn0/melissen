import T.Fast7.Check6_0
import T.Fast7.Check6_1
import T.Fast7.Check6_2

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7.Fast
open Malfatti MelissenBridge.Polygon
def tab6 : Lookup := (.pivot 44646067724629799576463847046096973199310848 b6_0 (.pivot 0 b6_1 b6_2))
private theorem ok6 : allBelow 7 (fun x => find x tab6) 3 (Polygon.begin 6) = true := by decide +kernel
theorem enter6 {T : Triangle} {B : ℝ} (sol : book.done (Solved 7 T B)) : Safe 7 (Target 7 T B) (Polygon.begin 6) := by
  have h : invariant (Safe 7 (Target 7 T B)) tab6 := (meet 44646067724629799576463847046096973199310848 (pb6_0 sol) (meet 0 (pb6_1 sol) (pb6_2 sol)))
  exact outer h ok6
end MelissenBridge.Graphs.C7.Fast
