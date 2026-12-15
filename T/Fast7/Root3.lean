import T.Fast7.Check3_3
import T.Fast7.Check3_4
import T.Fast7.Check3_6
import T.Fast7.Check3_7
import T.Fast7.Check3_8
import T.Fast7.Check3_9
import T.Fast7.Check3_10

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7.Fast
open Malfatti MelissenBridge.Polygon
def tab3 : Lookup := (.pivot 0 (.pivot 498465410588389093322640448508919808 (.pivot 415387868575042485688211383338926080 b3_0 b3_1) (.pivot 6806000415080546418165478464759730798592 b3_2 (.pivot 43556433735613428190021999884404959215616 b3_3 b3_4))) (.pivot 713670125149496224810437152177400605529079808 (.pivot 0 b3_5 (.pivot 49001096990026647609162707815723557715968 b3_6 b3_7)) (.pivot 5709041132967220484898049651947738054894026752 b3_8 (.pivot 0 b3_9 b3_10))))
private theorem ok3 : allBelow 7 (fun x => find x tab3) 6 (Polygon.begin 3) = true := by decide +kernel
theorem enter3 {T : Triangle} {B : ℝ} (sol : book.done (Solved 7 T B)) : Safe 7 (Target 7 T B) (Polygon.begin 3) := by
  have h : invariant (Safe 7 (Target 7 T B)) tab3 := (meet 0 (meet 498465410588389093322640448508919808 (meet 415387868575042485688211383338926080 (pb3_0 sol) (pb3_1 sol)) (meet 6806000415080546418165478464759730798592 (pb3_2 sol) (meet 43556433735613428190021999884404959215616 (pb3_3 sol) (pb3_4 sol)))) (meet 713670125149496224810437152177400605529079808 (meet 0 (pb3_5 sol) (meet 49001096990026647609162707815723557715968 (pb3_6 sol) (pb3_7 sol))) (meet 5709041132967220484898049651947738054894026752 (pb3_8 sol) (meet 0 (pb3_9 sol) (pb3_10 sol)))))
  exact outer h ok3
end MelissenBridge.Graphs.C7.Fast
