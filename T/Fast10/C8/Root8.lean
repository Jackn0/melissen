import T.Fast10.C8.Unit8_48143
import T.Fast10.C8.Unit8_48157
import T.Fast10.C8.Unit8_48164
import T.Fast10.C8.Unit8_48230
import T.Fast10.C8.Unit8_48304
import T.Fast10.C8.Unit8_48346
import T.Fast10.C8.Unit8_48387
import T.Fast10.C8.Unit8_48408
import T.Fast10.C8.Unit8_48411
import T.Fast10.C8.Unit8_48414
import T.Fast10.C8.Unit8_48425
import T.Fast10.C8.Unit8_48458
import T.Fast10.C8.Unit8_48490
import T.Fast10.C8.Unit8_48514
import T.Fast10.C8.Unit8_48527
import T.Fast10.C8.Unit8_48555
import T.Fast10.C8.Unit8_48565
import T.Fast10.C8.Unit8_48581
import T.Fast10.C8.Unit8_48587
import T.Fast10.C8.Unit8_48594
import T.Fast10.C8.Unit8_48601
import T.Fast10.C8.Unit8_48647
import T.Fast10.C8.Unit8_48677
import T.Fast10.C8.Unit8_48711
import T.Fast10.C8.Unit8_48738
import T.Fast10.C8.Unit8_48759
import T.Fast10.C8.Unit8_48784
import T.Fast10.C8.Unit8_48805
import T.Fast10.C8.Unit8_48822
import T.Fast10.C8.Unit8_48841
import T.Fast10.C8.Unit8_48850
import T.Fast10.C8.Unit8_48859
import T.Fast10.C8.Unit8_48874
import T.Fast10.C8.Unit8_48888
import T.Fast10.C8.Unit8_48915
import T.Fast10.C8.Unit8_48942
import T.Fast10.C8.Unit8_48967
import T.Fast10.C8.Unit8_48990
import T.Fast10.C8.Unit8_49001
import T.Fast10.C8.Unit8_49028
import T.Fast10.C8.Unit8_49035
import T.Fast10.C8.Unit8_49049
import T.Fast10.C8.Unit8_49091
import T.Fast10.C8.Unit8_49105
import T.Fast10.C8.Unit8_49123
import T.Fast10.C8.Unit8_49132

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10.Fast
open Malfatti MelissenBridge.Polygon
private def table8 : Lookup := (.leaf f8_0)
private theorem test8 : allBelow 10 (fun u => find u table8) 0 (Polygon.begin 8) = true := by decide +kernel
theorem enter8 {T : Triangle} {B : ℝ} (sol : book.done (Solved 10 T B)) : Safe 10 (Exclude.Reduced 10 T B) (Polygon.begin 8) := by
  have h : invariant (Safe 10 (Exclude.Reduced 10 T B)) table8 := (joint8_0 sol)
  exact outer h test8
end MelissenBridge.Graphs.C10.Fast
