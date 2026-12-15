import T.Fast8.Check7_1
import T.Fast8.Check7_3
import T.Fast8.Check7_5
import T.Fast8.Check7_7
import T.Fast8.Check7_9
import T.Fast8.Check7_10

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8.Fast
open Malfatti MelissenBridge.Polygon
def tab7 : Lookup := (.pivot 0 (.pivot 5865139883976388597654866462399428915447726080 (.pivot 5775936903306881229679052342558754781182033920 b7_0 b7_1) (.pivot 0 b7_2 (.pivot 8774785762249750012198371205941184129567312314368 b7_3 b7_4))) (.pivot 0 (.pivot 32158811958183046466586140536311486868644681482240 b7_5 (.pivot 0 b7_6 b7_7)) (.pivot 374150462705278970629093597528174195131630275788800 b7_8 (.pivot 0 b7_9 b7_10))))
private theorem ok7 : allBelow 8 (fun x => find x tab7) 4 (Polygon.begin 7) = true := by decide +kernel
theorem enter7 {T : Triangle} {B : ℝ} (sol : book.done (Solved 8 T B)) : Safe 8 (Target 8 T B) (Polygon.begin 7) := by
  have h : invariant (Safe 8 (Target 8 T B)) tab7 := (meet 0 (meet 5865139883976388597654866462399428915447726080 (meet 5775936903306881229679052342558754781182033920 (pb7_0 sol) (pb7_1 sol)) (meet 0 (pb7_2 sol) (meet 8774785762249750012198371205941184129567312314368 (pb7_3 sol) (pb7_4 sol)))) (meet 0 (meet 32158811958183046466586140536311486868644681482240 (pb7_5 sol) (meet 0 (pb7_6 sol) (pb7_7 sol))) (meet 374150462705278970629093597528174195131630275788800 (pb7_8 sol) (meet 0 (pb7_9 sol) (pb7_10 sol)))))
  exact outer h ok7
end MelissenBridge.Graphs.C8.Fast
