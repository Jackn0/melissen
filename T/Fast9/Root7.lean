import T.Fast9.Unit7_43689
import T.Fast9.Unit7_43751
import T.Fast9.Unit7_43801
import T.Fast9.Unit7_43832
import T.Fast9.Unit7_43874
import T.Fast9.Unit7_43977
import T.Fast9.Unit7_44060
import T.Fast9.Unit7_44090
import T.Fast9.Unit7_44154
import T.Fast9.Unit7_44186
import T.Fast9.Unit7_44210
import T.Fast9.Unit7_44302
import T.Fast9.Unit7_44350
import T.Fast9.Unit7_44395
import T.Fast9.Unit7_44468
import T.Fast9.Unit7_44517
import T.Fast9.Unit7_44582
import T.Fast9.Unit7_44630
import T.Fast9.Unit7_44663
import T.Fast9.Unit7_44715
import T.Fast9.Unit7_44759
import T.Fast9.Unit7_44800
import T.Fast9.Unit7_44852
import T.Fast9.Unit7_44938
import T.Fast9.Unit7_45065
import T.Fast9.Unit7_45203
import T.Fast9.Unit7_45326
import T.Fast9.Unit7_45423
import T.Fast9.Unit7_45516
import T.Fast9.Unit7_45565
import T.Fast9.Unit7_45604
import T.Fast9.Unit7_45650
import T.Fast9.Unit7_45710
import T.Fast9.Unit7_45749
import T.Fast9.Unit7_45794
import T.Fast9.Unit7_45807

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
private def table7 : Lookup := (.pivot 0 (.pivot 0 (.pivot 0 (.leaf f7_1) (.leaf f7_2)) (.pivot 0 (.leaf f7_3) (.leaf f7_4))) (.pivot 0 (.pivot 0 (.leaf f7_5) (.leaf f7_6)) (.pivot 2928779211564988102512443881912039499231192416256 (.leaf f7_7) (.leaf f7_0))))
private theorem test7 : allBelow 9 (fun u => find u table7) 1 (Polygon.begin 7) = true := by decide +kernel
theorem enter7 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) (Polygon.begin 7) := by
  have h : invariant (Safe 9 (Target 9 T B)) table7 := (meet 0 (meet 0 (meet 0 (joint7_1 sol) (joint7_2 sol)) (meet 0 (joint7_3 sol) (joint7_4 sol))) (meet 0 (meet 0 (joint7_5 sol) (joint7_6 sol)) (meet 2928779211564988102512443881912039499231192416256 (joint7_7 sol) (joint7_0 sol))))
  exact outer h test7
end MelissenBridge.Graphs.C9.Fast
