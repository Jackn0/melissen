import T.Fast9.Unit8_45832
import T.Fast9.Unit8_45862
import T.Fast9.Unit8_45953
import T.Fast9.Unit8_46013
import T.Fast9.Unit8_46050
import T.Fast9.Unit8_46077
import T.Fast9.Unit8_46101
import T.Fast9.Unit8_46170
import T.Fast9.Unit8_46212
import T.Fast9.Unit8_46260
import T.Fast9.Unit8_46301
import T.Fast9.Unit8_46393
import T.Fast9.Unit8_46476
import T.Fast9.Unit8_46522
import T.Fast9.Unit8_46554
import T.Fast9.Unit8_46568

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
private def table8 : Lookup := (.leaf f8_0)
private theorem test8 : allBelow 9 (fun u => find u table8) 0 (Polygon.begin 8) = true := by decide +kernel
theorem enter8 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) (Polygon.begin 8) := by
  have h : invariant (Safe 9 (Target 9 T B)) table8 := (joint8_0 sol)
  exact outer h test8
end MelissenBridge.Graphs.C9.Fast
