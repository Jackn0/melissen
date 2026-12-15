import T.Fast10.C9.Unit9_49139
import T.Fast10.C9.Unit9_49147
import T.Fast10.C9.Unit9_49157
import T.Fast10.C9.Unit9_49195
import T.Fast10.C9.Unit9_49231
import T.Fast10.C9.Unit9_49263
import T.Fast10.C9.Unit9_49271
import T.Fast10.C9.Unit9_49287
import T.Fast10.C9.Unit9_49304
import T.Fast10.C9.Unit9_49333
import T.Fast10.C9.Unit9_49373
import T.Fast10.C9.Unit9_49402
import T.Fast10.C9.Unit9_49419
import T.Fast10.C9.Unit9_49428

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10.Fast
open Malfatti MelissenBridge.Polygon
private def table9 : Lookup := (.leaf f9_0)
private theorem test9 : allBelow 10 (fun u => find u table9) 0 (Polygon.begin 9) = true := by decide +kernel
theorem enter9 {T : Triangle} {B : ℝ} (sol : book.done (Solved 10 T B)) : Safe 10 (Exclude.Reduced 10 T B) (Polygon.begin 9) := by
  have h : invariant (Safe 10 (Exclude.Reduced 10 T B)) table9 := (joint9_0 sol)
  exact outer h test9
end MelissenBridge.Graphs.C10.Fast
